class UsersController < ApplicationController
  before_action :require_login, only: [:show]
  before_action :require_admin, only: [:index]

  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.admin = false

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Account created successfully."
    else
      render :new, status: :unprocessable_content
    end
  end

  def show
    if current_user.id != params[:id].to_i && !admin?
      redirect_to root_path, alert: "You can only view your own account."
    else
      @user = User.find(params[:id])
    end
  end

  private

  def user_params
    params.expect(user: [:name, :email, :password, :password_confirmation])
  end
end