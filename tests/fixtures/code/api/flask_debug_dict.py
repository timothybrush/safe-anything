app.config.update({"DEBUG": True})
app.config.update({'DEBUG': True})
app.config.update({"DEBUG": False})
app.config.update({
    "SECRET_KEY": os.environ.get("SECRET_KEY"),
    "DEBUG": True,
})
app.config.update({
    # "DEBUG": True,
    "TESTING": False,
})
app.config.update({"DEBUG": True if local else False})
app.config.update({"TOOLBAR": {"DEBUG": True}, "DEBUG": False})
