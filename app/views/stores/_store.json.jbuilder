json.extract! store, :id, :name, :subdomain, :custom_domain, :timezone, :currency, :active, :user_id, :created_at, :updated_at
json.url store_url(store, format: :json)
