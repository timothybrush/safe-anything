void fetch(HttpServletRequest request) {
  new URL(request.getParameter("u")).openStream();
  new java.net.URL(request.getParameter("u")).openConnection();
  new URL("https://example.com").openStream();
}
void proxy(HttpServletRequest req) {
  URL url = new URL(req.getParameter("u"));
  url.openConnection();
}
boolean sameHost(HttpServletRequest request) {
  return HOST.equals(new URL(request.getParameter("next")).getHost());
}
