json.extract! beer_log, :id, :drunk_at, :name, :amount, :place, :rating, :comment, :companion, :created_at, :updated_at
json.url beer_log_url(beer_log, format: :json)
