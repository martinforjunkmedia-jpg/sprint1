class Product < ApplicationRecord
  belongs_to :admin

  belongs_to :admin
  has_many :cart_items
  has_many :users, through: :cart_items
end
