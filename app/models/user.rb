# User model with secure password
class User < ApplicationRecord
  # Adds password and password_confirmation
  has_secure_password

  # Validates username presence and uniqueness
  validates :username, presence: true, uniqueness: true

  # Validates password length
  validates :password, length: { minimum: 6 }, allow_nil: true
end
