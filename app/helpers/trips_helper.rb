module TripsHelper
  def format_currency(amount)
    number_to_currency(amount, unit: '$')
  end
  
  def balance_class(balance)
    if balance > 0.01
      'balance-positive'
    elsif balance < -0.01
      'balance-negative'
    else
      'balance-zero'
    end
  end
  
  def balance_text(balance)
    if balance > 0.01
      "owed #{format_currency(balance)}"
    elsif balance < -0.01
      "owes #{format_currency(-balance)}"
    else
      'settled'
    end
  end
end
