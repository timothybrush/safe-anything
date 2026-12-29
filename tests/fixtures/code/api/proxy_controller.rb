class ProxyController < ApplicationController
  def fetch
    URI.open(params[:url])
    Net::HTTP.get(URI(params[:url]))
    Net::HTTP.get_response(URI.parse(params.fetch(:url)))
    Net::HTTP.post_form URI(params[:hook]), "state" => "done"
    Net::HTTP.post(URI(params[:hook]), "{}")
    HTTParty.get(params[:url])
    HTTParty.post params[:hook], body: "{}"
    Faraday.put(params[:url], "{}")
    Faraday.head(params[:url])
    RestClient.patch(params[:url], {})
    RestClient.delete(params[:url])
  end

  def fixed
    URI.open("https://api.example.com/status")
    Net::HTTP.get(URI("https://api.example.com/status"))
    Net::HTTP.post_form(URI(HOOK_URL), "name" => params[:name])
    HTTParty.get("https://api.example.com/items", query: { id: params[:id] })
    Faraday.post(HOOK_URL, params[:body])
    # HTTParty.get(params[:url])
  end

  def parsed
    @host = URI.parse(params[:url]).host
    @client = Faraday.getparams[:url]
    @page = HTTParty.get
    params[:url]
    @page = HTTParty.get
    (params[:url])
    @page = HTTParty.get params
    [:url]
  end

  def on_the_next_line
    HTTParty.get(
      params[:url],
      timeout: 5
    )
  end
end
