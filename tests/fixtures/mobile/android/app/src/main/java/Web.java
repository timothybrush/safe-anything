webView.getSettings().setJavaScriptEnabled(true);
webView.addJavascriptInterface(new Bridge(), "bridge");
settings.setAllowUniversalAccessFromFileURLs(true);
SharedPreferences p = getSharedPreferences("auth", MODE_WORLD_READABLE);
file.setReadable(true, false);
file.setReadable(true, true);
settings.setMixedContentMode(WebSettings.MIXED_CONTENT_ALWAYS_ALLOW);
settings.mixedContentMode = MIXED_CONTENT_ALWAYS_ALLOW;
settings.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
