export default defineEventHandler((event) => {
  const url = getRequestURL(event)

  // Jangan ganggu dev server / preview lokal.
  if (import.meta.dev || url.hostname === 'localhost' || url.hostname === '127.0.0.1') {
    return
  }

  if (url.protocol !== 'http:') return

  return sendRedirect(
    event,
    `https://${url.host}${url.pathname}${url.search}`,
    301,
  )
})
