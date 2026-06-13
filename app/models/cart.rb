class Cart < ApplicationRecord
    belongs_to :user
    has_many :cartitems, dependent: :destroy
  
    def add_cartitem(product_id)
      current_item = cartitems.find_by(product_id: product_id)
  
      if current_item
        current_item.quantity = current_item.quantity.to_i + 1
      else
        current_item = cartitems.build(product_id: product_id, quantity: 1)
      end
  
      current_item
    end
  
    def total_price
      cartitems.to_a.sum { |item| item.item_total_price }
    end
end