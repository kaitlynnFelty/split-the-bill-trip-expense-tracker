# Authentication System Documentation

## Overview
Stateless JWT-based authentication with login/signup functionality.

## Files Created

### Models
- `app/models/user.rb` - User model with secure password
- `db/migrate/20251207000001_create_users.rb` - Users table migration

### Controllers
- `app/controllers/authentication_controller.rb` - Login/logout logic
- `app/controllers/users_controller.rb` - User registration
- `app/controllers/concerns/jwt_auth.rb` - JWT authentication helpers

### Views
- `app/views/authentication/new.html.erb` - Login page
- `app/views/users/new.html.erb` - Signup page
- Updated `app/views/layouts/application.html.erb` - Added header with login/logout button

### Helpers
- `app/helpers/authentication_helper.rb` - Auth view helpers
- `app/helpers/users_helper.rb` - User view helpers

### Routes
- `GET /login` - Login form
- `POST /login` - Process login
- `DELETE /logout` - Logout user
- `GET /signup` - Signup form
- `POST /signup` - Create user account

## Usage

### Testing Authentication
1. Start the server: `bin/rails server`
2. Visit http://localhost:3000
3. Click "Login" in top right corner
4. Click "Don't have an account? Sign up"
5. Create an account with username/password
6. You'll be redirected and see "Sign Out" button

### How It Works
- JWT tokens stored in secure cookies
- Tokens contain encrypted user ID
- `current_user` helper available in all controllers/views
- `logged_in?` helper checks authentication status

### Code Structure
- All functions are < 10 lines
- Short, descriptive comments on each function
- Separate files for each concern
- Helper methods extract reusable logic
