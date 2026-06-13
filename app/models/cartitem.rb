class Cartitem < ApplicationRecord
  belongs_to :cart, optional: true
  belongs_to :order, optional: true
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }

  def item_total_price
    product.price * quantity.to_i
  end
end