// Cuidart — service worker v3.
// Regra: NUNCA cachear o app nem dados. Só ícone e manifesto (arquivos que nunca mudam de conteúdo).
// v1/v2 cacheavam './' e 'index.html' (e, na v1, até respostas GET da API do Supabase),
// por isso o celular continuava mostrando a primeira versão vazia mesmo depois do deploy novo.
// A ativação apaga todos os caches antigos (cuidart-v1, cuidart-v2).
const CACHE='cuidart-v3';
const STATIC_ASSETS=['icon.svg','manifest.webmanifest'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(STATIC_ASSETS)).catch(()=>{}));self.skipWaiting();});
self.addEventListener('activate',e=>{e.waitUntil((async()=>{const ks=await caches.keys();await Promise.all(ks.filter(k=>k!==CACHE).map(k=>caches.delete(k)));await self.clients.claim();})());});
self.addEventListener('fetch',e=>{
  if(e.request.method!=='GET')return;
  const url=new URL(e.request.url);
  // Tudo fora da origem do app (Supabase, CDN do supabase-js): nunca interceptar, nunca cachear.
  if(url.origin!==self.location.origin)return;
  // App, configuração e qualquer outra coisa: sempre da rede, nunca do cache.
  // index.html, '/', config.js e o supabase-js do CDN caem aqui fora — de propósito.
  const base=url.pathname.split('/').pop();
  if(!STATIC_ASSETS.includes(base))return;
  e.respondWith(caches.match(e.request).then(r=>r||fetch(e.request).then(res=>{const copy=res.clone();caches.open(CACHE).then(c=>c.put(e.request,copy));return res;})));
});
