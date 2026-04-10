# Handles login and logout
class AuthenticationController < ApplicationController
  include JwtAuth

  # Shows login form
  def new
  end

  # Logs user in with credentials
  def create
    user = find_user
    return invalid_credentials unless user

    log_user_in(user)
  end

  # Logs user out
  def destroy
    clear_auth_cookie
    redirect_to root_path, notice: 'Logged out'
  end

  private

  # Finds user by username
  def find_user
    User.find_by(username: params[:username])
        &.authenticate(params[:password])
  end

  # Sets auth cookie and redirects
  def log_user_in(user)
    token = encode_token(user.id)
    cookies[:auth_token] = token
    redirect_to root_path, notice: 'Logged in'
  end

  # Clears authentication cookie
  def clear_auth_cookie
    cookies.delete(:auth_token)
  end

  # Handles invalid login
  def invalid_credentials
    flash.now[:alert] = 'Invalid credentials'
    render :new, status: :unprocessable_entity
  end
end
