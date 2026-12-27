import flask_cors
from flask import Flask
from flask_cors import cross_origin

app = Flask(__name__)


@app.get("/account")
@cross_origin(origins="*")
def account():
    return {"account": "example"}


@app.get("/orders")
@flask_cors.cross_origin(methods=["GET"], origins=[r"*"])
def orders():
    return {"orders": []}


# Safe: one fixed origin.
@app.get("/profile")
@cross_origin(origins="https://app.example.com")  # was @cross_origin(origins="*")
def profile():
    return {"profile": "example"}


# Safe: the wildcards are commented out.
@app.get("/settings")
@flask_cors.cross_origin(
    # origins="*",
    origins=[
        "https://app.example.com",
        # "https://old.example.com", "*",
    ],
)
def settings():
    return {"settings": {}}


# Safe: the parenthesis in the comment does not close the tuple.
@app.get("/teams")
@cross_origin(
    methods=(  # GET) origins="*",
        "GET",
    ),
    origins="https://app.example.com",
)
def teams():
    return {"teams": []}


@app.get("/reports")
@cross_origin(
    # Shared with partners.
    methods=("GET", 'HEAD'),  # read (only)
    allow_headers='X-Report',
    max_age=(  # one hour
        3600
    ),
    origins=  # see below
    [
        # The partner site comes first.
        ("https://partner.example.com"),
        *{  # two mirrors
            "https://a.example.com",
            'https://b.example.com',
        },
        origin_for(  # staging (temporary)
            'staging'
        ),
        "https://www.example.com",
        'https://app.example.com',
        # Then everyone else.
        "*"  # For now.
    ],
)
def reports():
    return {"reports": []}


# Safe: the conditions take the wildcard out.
@app.get("/invoices")
@cross_origin(
    origins=[o for o in ORIGINS if o not in {"null", "*", ""} and o != "*"],
)
def invoices():
    return {"invoices": []}


# Safe: the wildcard is text in a call's argument or in a comment, then the start of a longer origin.
@app.get("/labels")
@cross_origin(
    origins=[
        origin_for(') , "*", x'),
        origin_for(  # old) , "*",
            "new"
        ),
        "*" + DOMAIN,
    ]
)
def labels():
    return {"labels": []}


# Safe: one domain, not every origin.
@app.get("/exports")
@cross_origin(origins="*" + DOMAIN)
def exports():
    return {"exports": []}


@app.get("/status")
@cross_origin(origins=["*" if app.debug else "https://app.example.com"])
def status():
    return {"status": "ok"}


@app.get("/health")
@cross_origin(origins=["https://app.example.com" if app.debug else "*"])
def health():
    return {"health": "ok"}


@app.get("/version")
@cross_origin(origins=u"*" if app.debug else "https://app.example.com")
def version():
    return {"version": "1"}


@app.get("/support")
@cross_origin(origins=[app.config.get("ORIGIN") or "*"])
def support():
    return {"support": "example"}


# Safe: a function of the project's own with the same name, not the decorator in use.
def cross_origin(origins="*"):
    return origins
