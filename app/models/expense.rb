class Expense < ApplicationRecord
  belongs_to :trip

  validates :description, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :paid_by, presence: true
  validates :shared_with, presence: true

  def shared_participants_list
    if shared_with.is_a?(Array)
      shared_with
    elsif shared_with.is_a?(String)
      # Handle both JSON string and comma-separated strings
      if shared_with.start_with?('[')
        JSON.parse(shared_with)
      else
        shared_with.split(',').map(&:strip).reject(&:blank?)
      end
    else
      []
    end
  end
end
