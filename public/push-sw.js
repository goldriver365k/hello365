/* HelloCard365 Web Push handlers — imported by the generated service worker. */
self.addEventListener('push', (event) => {
  let data = {};
  try { data = event.data ? event.data.json() : {}; } catch (e) { data = { title: 'HelloCard365', body: event.data && event.data.text() }; }
  const title = data.title || 'HelloCard365';
  event.waitUntil(self.registration.showNotification(title, {
    body: data.body || '',
    image: data.image,
    icon: '/icons/icon-192.png',
    badge: '/icons/favicon-32.png',
    data: { url: data.url || '/' },
  }));
});
self.addEventListener('notificationclick', (event) => {
  event.notification.close();
  const url = (event.notification.data && event.notification.data.url) || '/';
  event.waitUntil(self.clients.matchAll({ type: 'window', includeUncontrolled: true }).then((list) => {
    for (const c of list) { if ('focus' in c && c.url === url) return c.focus(); }
    return self.clients.openWindow(url);
  }));
});
