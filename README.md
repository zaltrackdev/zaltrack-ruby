# ZalTrack Ruby SDK

The official Ruby SDK for the [ZalTrack](https://www.zaltrack.dev) Zalando price tracking API.

Track Zalando prices and products with a scheduled watchlist, price history and alerts.

The SDK exposes **9 methods**, one per documented endpoint, plus `clear_target_price` and a generic `request`. It only uses the Ruby standard library.

## Requirements

- Ruby 3.1 or newer

## Installation

```sh
gem install zaltrack
```

Or in your `Gemfile`:

```ruby
gem "zaltrack"
```

## Get your API key

[Sign up for ZalTrack](https://www.zaltrack.dev/signup) or sign in, then copy your API key from the [dashboard](https://www.zaltrack.dev/app). The client reads `ENV["ZALTRACK_API_KEY"]` when no key is passed.

## Quick start

```ruby
require "zaltrack"

client = ZalTrack::Client.new(api_key: ENV.fetch("ZALTRACK_API_KEY"))
response = client.search_zalando(query: "nike trainers")
puts response.data
```

Keyword arguments use the parameter names of the [API reference](https://www.zaltrack.dev/docs). Unknown names raise `ZalTrack::SerializationError`; use `request` for undocumented parameters.

## HTTP methods

Each method uses the HTTP verb of its endpoint. `GET` and `DELETE` send parameters in the query string; `POST` and `PATCH` send them as a JSON body, except `wait` on `/products/{id}/check`, which stays in the query string. `nil` values are never sent, so `update_product(target_price: nil)` leaves the target price as it is; `client.clear_target_price(id: product_id)` removes it (it sends `PATCH /products/{id}` with `{"target_price": null}`).

`nil` values are omitted, `false` and `0` are sent, and arrays repeat the parameter name.

## Any endpoint

```ruby
response = client.request("GET", "/account")
```

## Errors

```ruby
begin
  client.search_zalando(query: "nike trainers")
rescue ZalTrack::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end
```

| Error | When |
| --- | --- |
| `ZalTrack::ConfigurationError` | Missing API key, invalid options or unsupported method. |
| `ZalTrack::SerializationError` | A required parameter is missing, unknown or can't be sent. |
| `ZalTrack::TransportError` | Network failure or timeout. |
| `ZalTrack::APIError` | Non-2xx status (`status`, `error_code`, `error_message`, `response_body`, `raw_response`). `error_code` is the API's `error.code`, such as `"insufficient_credits"` or `"product_limit"`, or `nil` when the body has none. |
| `ZalTrack::ResponseDecodingError` | A success response could not be decoded. |

All of them inherit from `ZalTrack::Error`.

## Retries

Requests are retried up to 3 times after a network error, a `408`, `500`, `502`, `503` or `504`. Other statuses, such as `400`, `401`, `402`, `404` or `429`, and client-side timeouts are not retried: the API's rate limits last until the hour (or the day) is over, and on the free plan every retry would count as a request. The delay starts at 1 second and grows 1.5× per retry (capped at 30 seconds); a `Retry-After` header wins.

```ruby
client = ZalTrack::Client.new(max_retries: 5, retry_delay: 0.5)
client.search_zalando(query: "nike trainers", request_options: { max_retries: 0 }) # one request without retries
```

## Batch requests

`batch` runs the block for every item on 10 threads (`concurrency:`) and returns one `BatchResult` per item, in input order. A failing item never stops the others.

```ruby
inputs = ["nike trainers", "rain jacket", "leather boots"]
results = client.batch(inputs, concurrency: 5) { |value| client.search_zalando(query: value) }
results.each do |result|
  if result.ok?
    puts result.value.data
  else
    warn "#{inputs[result.index]}: #{result.error.message}"
  end
end
```

| Constant | Default | Description |
| --- | --- | --- |
| `ZalTrack::Client::DEFAULT_CONCURRENCY` | `10` | Tasks run at the same time by batch |
| `ZalTrack::Client::DEFAULT_TIMEOUT` | `120` | Request timeout (seconds) |
| `ZalTrack::Client::MAX_RETRIES` | `3` | Retry attempts after a network error, a 408/5xx |
| `ZalTrack::Client::RETRY_BACKOFF_FACTOR` | `1.5` | Exponential backoff multiplier |
| `ZalTrack::Client::DEFAULT_RETRY_DELAY` | `1.0` | Delay before the first retry (seconds) |

## Timeouts and custom transports

```ruby
client = ZalTrack::Client.new(timeout: 60) # seconds, default 120
client.search_zalando(query: "nike trainers", request_options: { timeout: 30 })
```

A transport is any object with `call(method:, url:, headers:, body:, timeout:)` returning `[status, headers, body]`; the default is `ZalTrack::NetHTTPTransport`.

## Endpoints

9 methods, generated from the [OpenAPI document](https://www.zaltrack.dev/openapi.json).

| Method | HTTP | Description |
| --- | --- | --- |
| `check_product` | POST `/products/{id}/check` | Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged. A paused product has to be… |
| `clear_target_price` | PATCH `/products/{id}` | Removes the target price: sends `{"target_price": null}`, which `update_product` cannot since `nil` values are omitted. |
| `delete_product` | DELETE `/products/{id}` | Removes the product and its price history. |
| `get_account` | GET `/account` | Your plan, the credits left (monthly allowance and packs), how many products you track and the credits they use per month, the credits each… |
| `get_article_history` | GET `/history` | Every price ZalTrack read for an article reference on a marketplace over the period, whoever tracks it, oldest first, with the lowest, high… |
| `get_product` | GET `/products/{id}` | The product's latest state and every price read of the period, oldest first. The history covers every read of this article reference on thi… |
| `list_products` | GET `/products` | Your watchlist, newest first, with each product's latest state and its recent prices (trend). Filter with article_id (and marketplace) to k… |
| `search_zalando` | GET `/search` | Zalando search results (sponsored included), to find the article reference of a product. Free, limited to 30 searches per hour. |
| `track_product` | POST `/products` | Adds an article reference or a Zalando link to your watchlist. A reference alone works only for an article ZalTrack already knows (a search… |
| `update_product` | PATCH `/products/{id}` | Target price, drop alerts, check interval, or pause. Send only what changes. On the free plan, alerts (price drop, back in stock, target pr… |

## All ZalTrack SDKs

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@zaltrack/sdk`](https://www.npmjs.com/package/@zaltrack/sdk) | `npm install @zaltrack/sdk` |
| Python | [`zaltrack`](https://pypi.org/project/zaltrack/) | `pip install zaltrack` |
| Go | [`zaltrack-go`](https://pkg.go.dev/github.com/zaltrackdev/zaltrack-go) | `go get github.com/zaltrackdev/zaltrack-go` |
| .NET | [`ZalTrack`](https://www.nuget.org/packages/ZalTrack) | `dotnet add package ZalTrack` |
| Ruby | [`zaltrack`](https://rubygems.org/gems/zaltrack) | `gem install zaltrack` |
| PHP | [`zaltrack/sdk`](https://packagist.org/packages/zaltrack/sdk) | `composer require zaltrack/sdk` |
| Java | [`zaltrack-java`](https://github.com/zaltrackdev/zaltrack-java) | build from source, see its README |
| CLI | [`@zaltrack/cli`](https://www.npmjs.com/package/@zaltrack/cli) | `npm install -g @zaltrack/cli` |
| MCP server | [`@zaltrack/mcp`](https://www.npmjs.com/package/@zaltrack/mcp) | `npx -y @zaltrack/mcp` |

## Trademarks

ZALANDO® is a registered trademark of Zalando SE. ZalTrack is not affiliated with, endorsed or sponsored by Zalando.

## License

MIT — see [LICENSE](LICENSE).
