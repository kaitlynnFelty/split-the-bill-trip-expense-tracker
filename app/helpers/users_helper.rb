# User view helpers
module UsersHelper
  # Returns user display name
  def user_display_name(user)
    user&.username || 'Guest'
  end

  # Returns user greeting
  def user_greeting(user)
    "Welcome, #{user_display_name(user)}!"
  end
end
