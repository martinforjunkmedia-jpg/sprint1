json.extract! product, :id, :name, :description, :price, :image_url, :admin_id, :created_at, :updated_at
json.url product_url(product, format: :json)
