const fs=require('fs');
const url=process.env.NEXT_PUBLIC_SUPABASE_URL||'https://zoppjzsangsgmmjzyipd.supabase.co';
const key=process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY||'';
fs.writeFileSync('config.js',`window.CUIDART_CONFIG = { url: ${JSON.stringify(url)}, anonKey: ${JSON.stringify(key)} };\n`);
console.log('config.js written, anon key present:', Boolean(key));
