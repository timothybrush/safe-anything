var html = await http.GetStringAsync(Request.Form["u"]);
var page = await client.GetAsync(request.Form.Get("u"));
var q = await http.GetStringAsync(Request.Query["u"]);
var ok = await http.GetStringAsync("https://example.com");
