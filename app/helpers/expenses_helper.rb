module ExpensesHelper
  def format_currency(amount)
    number_to_currency(amount, precision: 2)
  end

  def calculate_split(expense)
    return 0 if expense.shared_participants.empty?
    expense.amount / expense.shared_participants.size
  end

  def participant_summary(trip)
    return {} unless trip.expenses.any?
    
    summary = {}
    trip.expenses.each do |expense|
      per_person = calculate_split(expense)
      expense.shared_participants.each do |participant|
        summary[participant] ||= 0
        summary[participant] += per_person
      end
    end
    summary
  end
end
