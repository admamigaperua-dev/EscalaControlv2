const CACHE='escalaflow-v2';
const CORE=['./','./index.html','./manifest.webmanifest','./config.js'];
self.addEventListener('install',event=>event.waitUntil(caches.open(CACHE).then(c=>c.addAll(CORE)).then(()=>self.skipWaiting())));
self.addEventListener('activate',event=>event.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(k=>k!==CACHE).map(k=>caches.delete(k)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',event=>{
  const u=new URL(event.request.url);
  if(event.request.method!=='GET' || u.hostname.includes('supabase.co')) return;
  event.respondWith(caches.match(event.request).then(hit=>hit||fetch(event.request).then(res=>{
    if(res.ok && (u.origin===location.origin || u.hostname.includes('jsdelivr.net') || u.hostname.includes('cdnjs.cloudflare.com'))){
      const copy=res.clone(); caches.open(CACHE).then(c=>c.put(event.request,copy));
    }
    return res;
  })));
});
