class Order < ApplicationRecord
    belongs_to :user
    has_many :cartitems, dependent: :destroy
  
    validates :name, :address, :email, :paytype, presence: true
  
    def add_cartitems_from_cart(cart)
      cart.cartitems.each do |item|
        item.update!(cart_id: nil, order_id: id)
      end
    end
  
    def total_price
      cartitems.to_a.sum { |item| item.item_total_price }
    end
end