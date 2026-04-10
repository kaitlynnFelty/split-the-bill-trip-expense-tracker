# JWT authentication helpers
module JwtAuth
  extend ActiveSupport::Concern

  # Secret key for JWT encoding
  SECRET_KEY = Rails.application.credentials.secret_key_base

  # Encodes user id into JWT token
  def encode_token(user_id)
    JWT.encode({ user_id: user_id }, SECRET_KEY)
  end

  # Decodes JWT token to get payload
  def decode_token(token)
    JWT.decode(token, SECRET_KEY)[0]
  rescue StandardError
    nil
  end

  # Gets token from Authorization header
  def auth_header_token
    request.headers['Authorization']&.split(' ')&.last
  end

  # Gets token from cookie
  def cookie_token
    cookies[:auth_token]
  end

  # Finds current user from token
  def current_user
    token = cookie_token || auth_header_token
    return nil unless token

    payload = decode_token(token)
    User.find_by(id: payload['user_id']) if payload
  end

  # Checks if user is logged in
  def logged_in?
    !!current_user
  end

  # Requires user to be logged in
  def require_login
    render json: { error: 'Unauthorized' }, status: :unauthorized unless logged_in?
  end
end
