module CurrentCart
    private
  
    def set_cart
        if current_user
            @cart = current_user.cart
  
            if @cart.nil?
            @cart = Cart.create(user: current_user)
            end
        else
            @cart = nil
        end
    end
end