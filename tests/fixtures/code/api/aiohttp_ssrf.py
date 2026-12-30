await session.get(request.args['url'])
await session.post(request.form['url'])
await session.get('https://example.com')
async with session.get(request.args['url']) as resp:
    body = await resp.text()
item = session.get(request.args['item'])
cart = request.session.get(request.POST['cart'], {})
