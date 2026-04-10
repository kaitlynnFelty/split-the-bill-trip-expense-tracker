# Authentication view helpers
module AuthenticationHelper
  # Returns login button HTML
  def login_button
    link_to 'Login', login_path, class: 'btn btn-primary'
  end

  # Returns logout button HTML
  def logout_button
    button_to 'Sign Out', logout_path, method: :delete, class: 'btn btn-secondary'
  end

  # Returns auth status text
  def auth_status_text
    logged_in? ? "Signed in as #{current_user.username}" : 'Not signed in'
  end
end
