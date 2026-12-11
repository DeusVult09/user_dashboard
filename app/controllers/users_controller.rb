class UsersController < ApplicationController
  before_action :set_user, only: %i[destroy]
  skip_before_action :require_login, only: %i[new create]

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

  def destroy
    
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :job_position)
  end
end
