export type UserRole = 'member' | 'librarian';

export type BookStatus = 'draft' | 'published' | 'archived';

export type DdcStatus = 'unverified' | 'verified' | 'rejected';

export interface Profile {
  id: string;
  email: string | null;
  display_name: string | null;
  avatar_path: string | null;
  role: UserRole;
  last_seen_at?: string | null;
  created_at: string;
  updated_at: string;
}

export interface Category {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  ddc_class_code: string | null;
  parent_id: string | null;
  created_at: string;
  updated_at: string;
}

export type BookLanguageCode = 'id' | 'en' | 'ar';

export interface Book {
  id: string;
  title: string;
  subtitle?: string | null;
  original_title?: string | null;
  author: string;
  translator?: string | null;
  publisher: string | null;
  publication_year: number | null;
  isbn: string | null;
  description?: string | null;
  language: BookLanguageCode | string | null;
  page_count: number | null;
  category_id: string | null;
  cover_path: string | null;
  pdf_path: string | null;
  ddc_reference_id?: string | null;
  ddc_number: string | null;
  ddc_subject_label: string | null;
  ddc_status: DdcStatus;
  ddc_source_name: string | null;
  ddc_verified_by: string | null;
  ddc_verified_at: string | null;
  status: BookStatus;
  created_by: string | null;
  updated_by: string | null;
  created_at: string;
  updated_at: string;
  deleted_at: string | null;
  // Relasi opsional saat di-join
  category?: Category;
  ddc_reference?: DdcReference;
}

export type DdcAuthorityScope = 'international_standard' | 'national_adaptation' | 'local_library';
export type DdcReferenceStatus = 'verified' | 'pending_human_verification' | 'deprecated';
export type DdcRecordType = 'single_notation' | 'number_range' | 'table_notation' | 'special_expansion' | 'centered_entry';
export type DdcContentReviewStatus = 'pending' | 'reviewed' | 'verified' | 'flagged';

export interface DdcContentBlock {
  type: 'scope_note' | 'instruction' | 'example' | 'hierarchy_note' | 'general_text' | 'class_elsewhere' | 'group_header' | 'note' | (string & {});
  content?: string;
  text?: string;
  pdf_page?: number;
  word_page?: number;
  sub_heading?: string;
}

export interface DdcSourceOccurrence {
  pdf_page?: number;
  page?: number;
  word_page?: number;
  file?: string;
  pdf_file?: string;
  raw_title?: string;
  context?: string;
  marker_type?: string;
  [key: string]: any;
}

export interface DdcSource {
  id: string;
  source_code: string;
  source_name: string;
  document_title: string;
  edition_or_version: string;
  authority_scope: DdcAuthorityScope;
  document_url: string | null;
  location_info: string | null;
  access_date: string;
  is_verified: boolean;
  created_at: string;
  updated_at: string;
}

export interface DdcDocument {
  id: string;
  document_code: string;
  document_title: string;
  original_filename: string;
  document_version: string;
  document_location: string | null;
  access_date: string;
  is_verified: boolean;
  is_active: boolean;
  notes: string | null;
  created_at: string;
  updated_at: string;
}

export interface DdcReference {
  id: string;
  source_id: string | null;
  authority_scope: DdcAuthorityScope;
  edition_version: string;
  ddc_code: string;
  canonical_heading_id: string;
  canonical_heading_en: string | null;
  notation_level: number;
  parent_id: string | null;
  reference_status: DdcReferenceStatus;
  is_active: boolean;
  notes: string | null;
  verified_by: string | null;
  verified_at: string | null;
  created_at: string;
  updated_at: string;

  // Kolom Additive Ekstensi Komprehensif (Migration 14)
  document_source_id?: string | null;
  bibliographic_authority?: 'oclc_international' | 'perpusnas_ri' | 'kemenag_depdikbud' | 'local_institution' | 'unassigned';
  raw_heading_pdf?: string | null;
  content_blocks?: DdcContentBlock[];
  source_pdf_page?: number | null;
  source_word_page?: number | null;
  source_occurrences?: DdcSourceOccurrence[];
  segment_identifier?: string | null;
  source_schema?: 'oclc_ddc23_summary' | 'perpusnas_islam_2024' | 'kemenag_depdikbud_islam_2x' | 'local_classification' | 'compilation_fragment' | 'unspecified';
  record_type?: DdcRecordType;
  content_review_status?: DdcContentReviewStatus;
  is_classifiable?: boolean;

  // Relasi opsional saat di-join
  source?: DdcSource | null;
  document?: DdcDocument | null;
  document_source?: DdcDocument | DdcSource | null;
  parent?: DdcReference | null;
  children?: DdcReference[];
}

export interface DdcUnreconciledBlock {
  id: string;
  document_id: string;
  compilation_source_code?: string;
  source_id?: string | null;
  pdf_page: number;
  word_page?: number | null;
  block_type: 'unassigned_text' | 'header_block' | 'scope_note_orphan' | 'table_fragment' | 'editorial_note' | 'instructional_text';
  raw_text: string;
  normalized_snippet?: string | null;
  suggested_ddc_code?: string | null;
  candidate_reference_id?: string | null;
  reconciliation_status: 'pending_review' | 'reconciled' | 'ignored' | 'discarded';
  reconciled_by?: string | null;
  reconciled_at?: string | null;
  notes?: string | null;
  metadata?: Record<string, unknown>;
  created_at: string;
  updated_at: string;
  candidate_reference?: DdcReference;
  source?: DdcSource | null;
  document?: DdcDocument | null;
}

export interface DdcMainClass {
  class_number: string;
  class_range: string;
  title_id: string;
  title_en: string;
  reference_id: string;
  description: string | null;
  display_order: number;
  created_at: string;
  updated_at: string;
  reference?: DdcReference;
}

export interface DdcSummaryLabel {
  id: string;
  reference_id: string;
  summary_tier: 1 | 2 | 3;
  heading_id: string;
  heading_en: string;
  created_at: string;
}

export interface MyLibraryItem {
  user_id: string;
  book_id: string;
  added_at: string;
  book?: Book;
}

export interface FavouriteItem {
  user_id: string;
  book_id: string;
  added_at: string;
  book?: Book;
}

export interface BookBookmark {
  id: string;
  user_id: string;
  book_id: string;
  page_number: number;
  label: string;
  created_at: string;
  updated_at: string;
}

export interface BookActivity {
  id: number;
  book_id: string | null;
  actor_id: string | null;
  action: string;
  changed_fields: Record<string, unknown> | null;
  summary: string | null;
  created_at: string;
  book?: {
    id: string;
    title: string;
    author: string;
    cover_path: string | null;
    status: BookStatus;
  } | null;
  actor?: {
    id: string;
    display_name: string | null;
    email: string | null;
  } | null;
}

export interface DdcChangeHistory {
  id: number;
  book_id: string;
  actor_id: string | null;
  actor_name: string | null;
  action: string;
  previous_number: string | null;
  new_number: string | null;
  previous_status: string | null;
  new_status: string | null;
  previous_verified_by: string | null;
  previous_verified_at: string | null;
  notes: string | null;
  created_at: string;
}
