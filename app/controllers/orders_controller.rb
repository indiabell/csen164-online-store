class OrdersController < ApplicationController
  before_action :require_login
  before_action :cart_must_not_be_empty, only: [:new, :create]
  before_action :set_order, only: %i[ show edit update destroy ]

  def index
    if admin?
      @orders = Order.all
    else
      @orders = current_user.orders
    end
  end

  def show
  end

  def new
    @order = Order.new
  end

  def create
    @order = current_user.orders.build(order_params)
  
    if @order.save
      @order.add_cartitems_from_cart(@cart)
      redirect_to @order, notice: "Order was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @order.update(order_params)
      redirect_to @order, notice: "Order was successfully updated."
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @order.destroy
    redirect_to orders_path, notice: "Order was successfully deleted."
  end

  private

  def set_order
    if admin?
      @order = Order.find(params.expect(:id))
    else
      @order = current_user.orders.find(params.expect(:id))
    end
  end

  def order_params
    params.expect(order: [:name, :address, :email, :paytype])
  end

  def cart_must_not_be_empty
    if @cart.cartitems.empty?
      redirect_to root_path, alert: "Your cart is empty."
    end
  end
end