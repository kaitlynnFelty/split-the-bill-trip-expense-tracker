# Handles user registration
class UsersController < ApplicationController
  include JwtAuth

  # Shows signup form
  def new
    @user = User.new
  end

  # Creates new user account
  def create
    @user = User.new(user_params)

    if save_and_login
      redirect_after_signup
    else
      render_signup_errors
    end
  end

  private

  # Permitted user parameters
  def user_params
    params.require(:user).permit(:username, :password, :password_confirmation)
  end

  # Saves user and logs them in
  def save_and_login
    return false unless @user.save

    token = encode_token(@user.id)
    cookies[:auth_token] = token
    true
  end

  # Redirects after successful signup
  def redirect_after_signup
    redirect_to root_path, notice: 'Account created'
  end

  # Renders signup form with errors
  def render_signup_errors
    render :new, status: :unprocessable_entity
  end
end
