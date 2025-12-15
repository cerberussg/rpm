class Admin::UsersController < ApplicationController
  before_action :require_admin
  before_action :set_user, only: [:destroy]
  before_action :prevent_self_deletion, only: [:destroy]

  def index
    @users = User.includes(:sessions).all.order(created_at: :desc)
  end

  def destroy
    @user.destroy
    redirect_to admin_users_path, notice: "User deleted successfully."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def prevent_self_deletion
    if @user == Current.user
      redirect_to admin_users_path, alert: "You cannot delete yourself."
    end
  end

  def require_admin
    unless Current.user&.admin?
      redirect_to root_path, alert: "Access denied. Admin only."
    end
  end
end
