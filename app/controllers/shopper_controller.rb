class ShopperController < ApplicationController
  include CurrentCart
  before_action :set_cart

  def index
    if params[:q].present?
      @allproducts = Product.where("name LIKE ?", "%#{params[:q]}%")
    else
      @allproducts = Product.all
    end
  end
end