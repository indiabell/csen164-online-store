class CartitemsController < ApplicationController
  before_action :require_login
  before_action :set_cartitem, only: %i[destroy]

  def create
    product = Product.find(params[:product_id])
    @cartitem = @cart.add_cartitem(product.id)

    if @cartitem.save
      redirect_back fallback_location: root_path, notice: "Item added to cart."
    else
      redirect_back fallback_location: root_path, alert: @cartitem.errors.full_messages.join(", ")
    end
  end

  def destroy
    @cartitem.destroy
    redirect_back fallback_location: root_path, notice: "Item removed."
  end

  private

  def set_cartitem
    @cartitem = @cart.cartitems.find(params[:id])
  end
end