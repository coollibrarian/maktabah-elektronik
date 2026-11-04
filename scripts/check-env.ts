console.log('ENV keys:', Object.keys(process.env).filter(k => k.includes('SUPABASE') || k.includes('VITE')));
