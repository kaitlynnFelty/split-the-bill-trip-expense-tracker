class Trip < ApplicationRecord
  has_many :expenses, dependent: :destroy

  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  
  # Parse participants from comma-separated string or array
  def participants_list
    if participants.is_a?(Array)
      participants
    elsif participants.is_a?(String)
      participants.split(',').map(&:strip).reject(&:blank?)
    else
      []
    end
  end
  
  # Calculate total amount spent by each person
  def spent_by_person
    result = {}
    expenses.each do |expense|
      result[expense.paid_by] = (result[expense.paid_by] || 0) + expense.amount.to_f
    end
    result
  end
  
  # Calculate how much each person owes (their share of all expenses)
  def owed_by_person
    result = {}
    participants_list.each { |person| result[person] = 0 }
    
    expenses.each do |expense|
      shared_list = expense.shared_participants_list
      # Split expense equally among participants
      per_person = shared_list.any? ? expense.amount.to_f / shared_list.count : 0
      shared_list.each do |participant|
        result[participant] = (result[participant] || 0) + per_person
      end
    end
    
    result
  end
  
  # Calculate net balance for each person (positive = they're owed money, negative = they owe money)
  def net_balance
    spent = spent_by_person
    owed = owed_by_person
    
    result = {}
    participants_list.each do |person|
      result[person] = (spent[person] || 0) - (owed[person] || 0)
    end
    
    result
  end
  
  # Generate settlement transactions
  def settlement_transactions
    balances = net_balance.dup
    transactions = []
    
    # Separate debtors (negative balance) and creditors (positive balance)
    debtors = balances.select { |_, balance| balance < -0.01 }
    creditors = balances.select { |_, balance| balance > 0.01 }
    
    # Convert to absolute values for easier calculation
    debtors_data = debtors.map { |person, balance| { person: person, amount: -balance } }
    creditors_data = creditors.map { |person, balance| { person: person, amount: balance } }
    
    # Match debtors with creditors
    while debtors_data.any? && creditors_data.any?
      debtor = debtors_data[0]
      creditor = creditors_data[0]
      
      amount = [debtor[:amount], creditor[:amount]].min
      
      transactions << {
        from: debtor[:person],
        to: creditor[:person],
        amount: amount.round(2)
      }
      
      debtor[:amount] -= amount
      creditor[:amount] -= amount
      
      debtors_data.shift if debtor[:amount] <= 0.01
      creditors_data.shift if creditor[:amount] <= 0.01
    end
    
    transactions
  end
end
