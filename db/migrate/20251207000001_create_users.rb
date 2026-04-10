# Migration to create users table
class CreateUsers < ActiveRecord::Migration[8.1]
  # Creates users table with auth fields
  def change
    create_table :users do |t|
      t.string :username, null: false
      t.string :password_digest, null: false

      t.timestamps
    end
    # Ensures usernames are unique
    add_index :users, :username, unique: true
  end
end
