class RegistrationsController < ApplicationController
  skip_before_action :require_authentication, only: %i[new create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      reset_session
      session[:user_id] = @user.id
      redirect_to check_ins_path, notice: "Your private space is ready."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    user = current_user
    reset_session
    user.destroy!
    redirect_to root_path, notice: "Your account and saved check-ins have been deleted."
  end

  private

  def user_params
    params.require(:user).permit(:email_address, :password, :password_confirmation)
  end
end
