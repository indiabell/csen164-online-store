class FavoritesController < ApplicationController
  before_action :require_login

  def index
    @favorites = current_user.favorites.includes(:product)
  end

  def create
    product = Product.find(params[:product_id])
    current_user.favorites.create(product: product)

    redirect_to product, notice: "Product added to favorites."
  end

  def destroy
    favorite = current_user.favorites.find(params[:id])
    favorite.destroy

    redirect_to favorites_path, notice: "Product removed from favorites."
  end
end