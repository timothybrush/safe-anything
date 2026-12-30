await http.GetStringAsync(Request.Query["u"]);
await http.GetAsync(Request.QueryString["u"]);
await http.GetStringAsync("https://example.com");
await _httpClientFactory.CreateClient("proxy").GetAsync(Request.Query["u"]);
await cache.GetStringAsync(Request.Query["key"]);
await orders.DeleteAsync(Request.Query["id"]);
await _client.GetAsync(request.Query, cancellationToken);
