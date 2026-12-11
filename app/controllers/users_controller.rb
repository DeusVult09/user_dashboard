class UsersController < ApplicationController
  before_action :set_user, only: %i[destroy]
  skip_before_action :require_login, only: %i[new create]
  before_action :user_check, only: %i[update destroy]
  before_action :status_check, only: %i[update destroy]

  def index
    @users = User.all
    @users, @pagy = pagy(User.latest, limit: 15)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.last_login_at = Time.current

    if @user.save
      redirect_to new_session_path, notice: "User successfully registered!"
    else
      render :new, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotUnique
    @user.errors.add(:email, "has already been registered")
    render :new, status: :unprocessable_entity
  end

  def bulk_update
    selected_users.update_all(status: params[:status])

    redirect_to users_path, notice: "Users updated!"
  end

  def bulk_destroy
    selected_users.destroy_all

    redirect_to users_path, notice: "Users were deleted"
  end

  private

  def status_check
    redirect_to users_path, alert: "Invalid status" unless ["active", "blocked"].include?(params[:status])
  end

  def user_check
    redirect_to users_path, alert: "No users selected" if params[:user_ids].blank?
  end

  def selected_users 
    User.where(params[:user_ids]) 
  end

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :job_position)
  end
end
