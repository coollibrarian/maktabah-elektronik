use base64::{engine::general_purpose::STANDARD as BASE64, Engine as _};
use rand::RngCore;
use std::fs;
use std::path::{Path, PathBuf};
use tauri::{AppHandle, Emitter, Manager};
use tauri_plugin_deep_link::DeepLinkExt;

/// Sanitasi ID (userId / bookId) untuk mencegah path traversal di sistem berkas lokal.
fn sanitize_segment(raw: &str) -> Result<String, String> {
    let cleaned: String = raw
        .trim()
        .chars()
        .filter(|c| c.is_ascii_alphanumeric() || *c == '-' || *c == '_')
        .collect();

    if cleaned.is_empty() || cleaned.len() > 128 {
        return Err("Identifier tidak valid untuk penyimpanan brankas lokal.".to_string());
    }
    Ok(cleaned)
}

fn vault_root_dir(app: &AppHandle) -> Result<PathBuf, String> {
    let base = app
        .path()
        .app_local_data_dir()
        .map_err(|e| format!("Gagal menemukan direktori AppLocalData: {e}"))?;
    Ok(base.join("maktabah_vault"))
}

fn user_books_dir(app: &AppHandle, user_id: &str) -> Result<PathBuf, String> {
    let safe_user = sanitize_segment(user_id)?;
    Ok(vault_root_dir(app)?.join("books").join(safe_user))
}

fn user_key_path(app: &AppHandle, user_id: &str) -> Result<PathBuf, String> {
    let safe_user = sanitize_segment(user_id)?;
    Ok(vault_root_dir(app)?
        .join("keys")
        .join(format!("{safe_user}.key")))
}

fn set_owner_only_permissions(_path: &Path) {
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        let _ = fs::set_permissions(_path, fs::Permissions::from_mode(0o600));
    }
}

#[tauri::command]
fn vault_get_or_create_key(app: AppHandle, user_id: String) -> Result<String, String> {
    let key_file = user_key_path(&app, &user_id)?;
    if let Some(parent) = key_file.parent() {
        fs::create_dir_all(parent).map_err(|e| format!("Gagal menyiapkan direktori kunci: {e}"))?;
    }

    if key_file.exists() {
        let existing = fs::read_to_string(&key_file)
            .map_err(|e| format!("Gagal membaca kunci brankas lokal: {e}"))?;
        let trimmed = existing.trim().to_string();
        if let Ok(decoded) = BASE64.decode(&trimmed) {
            if decoded.len() == 32 {
                return Ok(trimmed);
            }
        }
    }

    let mut raw_key = [0u8; 32];
    rand::thread_rng().fill_bytes(&mut raw_key);
    let encoded = BASE64.encode(raw_key);
    fs::write(&key_file, &encoded).map_err(|e| format!("Gagal menyimpan kunci brankas: {e}"))?;
    set_owner_only_permissions(&key_file);
    Ok(encoded)
}

#[tauri::command]
fn vault_delete_key(app: AppHandle, user_id: String) -> Result<(), String> {
    let key_file = user_key_path(&app, &user_id)?;
    if key_file.exists() {
        // Timpa nol sebelum hapus untuk membantu pemusnahan kunci lokal
        let _ = fs::write(&key_file, vec![0u8; 64]);
        let _ = fs::remove_file(&key_file);
    }
    Ok(())
}

#[tauri::command]
fn vault_write_encrypted_book(
    app: AppHandle,
    user_id: String,
    book_id: String,
    payload_base64: String,
) -> Result<(), String> {
    let dir = user_books_dir(&app, &user_id)?;
    fs::create_dir_all(&dir).map_err(|e| format!("Gagal membuat direktori brankas: {e}"))?;

    let safe_book = sanitize_segment(&book_id)?;
    let target = dir.join(format!("{safe_book}.mkb"));
    let temp = dir.join(format!("{safe_book}.mkb.tmp"));

    let bytes = BASE64
        .decode(payload_base64.trim())
        .map_err(|e| format!("Payload brankas base64 tidak valid: {e}"))?;

    fs::write(&temp, &bytes).map_err(|e| format!("Gagal menulis berkas terenkripsi: {e}"))?;
    set_owner_only_permissions(&temp);
    fs::rename(&temp, &target).map_err(|e| format!("Gagal menyelesaikan penyimpanan brankas: {e}"))?;
    Ok(())
}

#[tauri::command]
fn vault_read_encrypted_book(
    app: AppHandle,
    user_id: String,
    book_id: String,
) -> Result<Option<String>, String> {
    let dir = user_books_dir(&app, &user_id)?;
    let safe_book = sanitize_segment(&book_id)?;
    let target = dir.join(format!("{safe_book}.mkb"));
    if !target.exists() {
        return Ok(None);
    }

    let bytes = fs::read(&target).map_err(|e| format!("Gagal membaca berkas brankas: {e}"))?;
    Ok(Some(BASE64.encode(bytes)))
}

#[tauri::command]
fn vault_delete_encrypted_book(
    app: AppHandle,
    user_id: String,
    book_id: String,
) -> Result<(), String> {
    let dir = user_books_dir(&app, &user_id)?;
    let safe_book = sanitize_segment(&book_id)?;
    let target = dir.join(format!("{safe_book}.mkb"));
    if target.exists() {
        let _ = fs::remove_file(&target);
    }
    Ok(())
}

#[tauri::command]
fn vault_clear_user_vault(app: AppHandle, user_id: String) -> Result<(), String> {
    let dir = user_books_dir(&app, &user_id)?;
    if dir.exists() {
        let _ = fs::remove_dir_all(&dir);
    }
    let _ = vault_delete_key(app, user_id);
    Ok(())
}

#[tauri::command]
fn vault_clear_all_vaults(app: AppHandle) -> Result<(), String> {
    let root = vault_root_dir(&app)?;
    if root.exists() {
        let _ = fs::remove_dir_all(&root);
    }
    Ok(())
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .plugin(tauri_plugin_opener::init())
        .plugin(tauri_plugin_deep_link::init())
        .setup(|app| {
            let handle = app.handle().clone();
            app.deep_link().on_open_url(move |event| {
                for url in event.urls() {
                    let url_str = url.to_string();
                    if url_str.starts_with("maktabah://") {
                        let _ = handle.emit("deep-link-oauth", url_str);
                        #[cfg(desktop)]
                        if let Some(window) = handle.get_webview_window("main") {
                            let _ = window.set_focus();
                        }
                    }
                }
            });
            Ok(())
        })
        .invoke_handler(tauri::generate_handler![
            vault_get_or_create_key,
            vault_delete_key,
            vault_write_encrypted_book,
            vault_read_encrypted_book,
            vault_delete_encrypted_book,
            vault_clear_user_vault,
            vault_clear_all_vaults
        ])
        .run(tauri::generate_context!())
        .expect("Gagal menjalankan aplikasi Maktabah Elektronik");
}
