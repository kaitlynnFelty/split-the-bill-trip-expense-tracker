class ConvertParticipantsToJson < ActiveRecord::Migration[8.1]
  def change
    # This migration just ensures participants are JSON arrays in code
    # Actual conversion happens in the Trip model's participants_list method
  end
end
