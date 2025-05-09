class Category < ApplicationRecord
  belongs_to :parent
  belongs_to :store
end
