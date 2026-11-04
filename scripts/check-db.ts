import { getSupabaseClient, supabaseConfigStatus, supabaseUrl } from '../src/lib/supabase';

async function run() {
  console.log('Supabase config status:', supabaseConfigStatus);
  console.log('Supabase URL:', supabaseUrl);
  
  const client = getSupabaseClient();
  if (!client) {
    console.error('Supabase client is null!');
    process.exit(1);
  }

  const { data: sources, error: srcErr } = await client.from('ddc_sources').select('*');
  console.log('DDC Sources:', sources, srcErr);

  const { data: mainClasses, error: mcErr } = await client.from('ddc_main_classes').select('*');
  console.log('DDC Main Classes:', mainClasses, mcErr);

  const { data: references, error: refErr } = await client.from('ddc_references').select('id, ddc_code, canonical_heading_id, notation_level, parent_id');
  console.log('DDC References count:', references?.length, refErr);
  if (references) {
    console.log('Existing references:', references);
  }

  const { data: docs, error: docErr } = await client.from('ddc_documents').select('*');
  console.log('DDC Documents:', docs, docErr);
}

run();
