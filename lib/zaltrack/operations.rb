# frozen_string_literal: true

# Generated from the ZalTrack OpenAPI document. Do not edit by hand.

module ZalTrack
  # One method per documented endpoint. Mixed into {Client}.
  module Operations
    # Check the price now. Asks for a check right away (1 credit), at most once per 5 minutes; earlier calls return the product unchanged. A paused product has to be resumed first. The check runs in the background; with wait=true the answer waits for it. Read last_e…
    #
    # +POST /products/{id}/check+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param wait [Boolean] Answer once the check is done (up to 45 seconds)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def check_product(request_options: nil, **params)
      call_operation("check_product", params, request_options)
    end

    # Stop tracking a product. Removes the product and its price history.
    #
    # +DELETE /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def delete_product(request_options: nil, **params)
      call_operation("delete_product", params, request_options)
    end

    # Plan and remaining credits. Your plan, the credits left (monthly allowance and packs), how many products you track and the credits they use per month, the credits each alert email costs, the days of history you can read and, on the free plan, the API and MCP requests…
    #
    # +GET /account+
    #
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_account(request_options: nil, **params)
      call_operation("get_account", params, request_options)
    end

    # Price history of any article reference. Every price ZalTrack read for an article reference on a marketplace over the period, whoever tracks it, oldest first, with the lowest, highest and average of those prices. A price the store gave in another currency than the marketplace's i…
    #
    # +GET /history+
    #
    # @param article_id [String] (required) Zalando article reference (NI112N022-A11)
    # @param marketplace [String] Zalando store, e.g. de for zalando.de
    # @param days [Integer] History period in days. The free plan reads the last 30: history_days says which period was returned.
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_article_history(request_options: nil, **params)
      call_operation("get_article_history", params, request_options)
    end

    # Get a product and its price history. The product's latest state and every price read of the period, oldest first. The history covers every read of this article reference on this marketplace, including those made before you added it, so a product added today can come with mont…
    #
    # +GET /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param days [Integer] History period in days. The free plan reads the last 30: history_days says which period was returned.
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_product(request_options: nil, **params)
      call_operation("get_product", params, request_options)
    end

    # List tracked products. Your watchlist, newest first, with each product's latest state and its recent prices (trend). Filter with article_id (and marketplace) to know if a product is tracked, or with filter to get the same lists as the app's tabs.
    #
    # +GET /products+
    #
    # @param article_id [String] Only this article reference
    # @param marketplace [String] Only this Zalando store
    # @param filter [String] Only the products of one of the app's watchlist filters. all: Every tracked product (default). drops: Cheaper now than when the product was added. target: At or below its target price. out_of_stock:…
    # @param page [Integer] Page number
    # @param limit [Integer] Products per page
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def list_products(request_options: nil, **params)
      call_operation("list_products", params, request_options)
    end

    # Search Zalando. Zalando search results (sponsored included), to find the article reference of a product. Free, limited to 30 searches per hour.
    #
    # +GET /search+
    #
    # @param query [String] (required) Keywords
    # @param marketplace [String] Zalando store, e.g. de for zalando.de
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def search_zalando(request_options: nil, **params)
      call_operation("search_zalando", params, request_options)
    end

    # Track a product. Adds an article reference or a Zalando link to your watchlist. A reference alone works only for an article ZalTrack already knows (a search result, or one added by its link before): otherwise send its link. The first check runs in the back…
    #
    # +POST /products+
    #
    # @param product [String] (required) article reference (NI112N022-A11) or Zalando product link. A reference alone works only for an article ZalTrack already knows (a search result, or one added by its link before): otherwise send its li…
    # @param marketplace [String] Zalando store, e.g. de for zalando.de. A product link sets it on its own.
    # @param target_price [Numeric] Email the owner when the price goes at or below this amount (on the free plan, for the first 5 products with an alert). null removes it.
    # @param interval_minutes [Integer] Minutes between two checks (1440 = daily). Checks faster than daily need a plan or a credit pack: every 60 minutes with a pack or Starter, 30 with Pro, 5 with Business.
    # @param wait [Boolean] Answer once the first check is done (up to 45 seconds)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def track_product(request_options: nil, **params)
      call_operation("track_product", params, request_options)
    end

    # Change alerts and checks. Target price, drop alerts, check interval, or pause. Send only what changes. On the free plan, alerts (price drop, back in stock, target price) email for the first 5 products added among the active ones with an alert set; the others stay t…
    #
    # +PATCH /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param target_price [Numeric] Email the owner when the price goes at or below this amount (on the free plan, for the first 5 products with an alert). null removes it.
    # @param interval_minutes [Integer] Minutes between two checks (1440 = daily). Checks faster than daily need a plan or a credit pack: every 60 minutes with a pack or Starter, 30 with Pro, 5 with Business.
    # @param alert_on_drop [Boolean] Email when the price drops or the product is back in stock (on the free plan, for the first 5 products with an alert)
    # @param paused [Boolean] Stop checking (and charging) for now; false resumes, unless our team paused it (paused_by_team)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def update_product(request_options: nil, **params)
      call_operation("update_product", params, request_options)
    end

    # Remove the target price. Sends exactly {"target_price": null}: update_product cannot, since nil values are omitted.
    #
    # +PATCH /products/{id}+
    #
    # @param id [String] (required) product_id returned when the product was added
    # @param request_options [Hash, nil] +:timeout+ (seconds), +:headers+, +:max_retries+
    # @return [JsonResponse] the same response as update_product
    def clear_target_price(id:, request_options: nil)
      call_operation("update_product", { "id" => id, "target_price" => Serialization::JSON_NULL }, request_options)
    end
  end
end
