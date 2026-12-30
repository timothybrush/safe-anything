Response.Redirect(Request.QueryString["next"]);
return Redirect(Request.Query["next"]);
return Results.Redirect(request.Query["next"]);
Response.Redirect("/home");
return Redirect("/home");
return LocalRedirect(Request.Query["next"]);
return RedirectPermanent(Request.QueryString["url"]);
