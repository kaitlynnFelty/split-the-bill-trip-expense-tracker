require "test_helper"

class TripTest < ActiveSupport::TestCase
  setup do
    @trip = Trip.create!(
      name: "Vegas Trip",
      start_date: Date.today,
      end_date: Date.today + 3.days,
      participants: "Alice,Bob,Charlie"
    )
  end

  test "participants_list parses comma-separated string" do
    assert_equal ["Alice", "Bob", "Charlie"], @trip.participants_list
  end

  test "spent_by_person calculates who paid what" do
    @trip.expenses.create!(
      payer: "Alice",
      amount: 300,
      description: "Hotel",
      participants: ["Alice", "Bob", "Charlie"]
    )
    @trip.expenses.create!(
      payer: "Bob",
      amount: 60,
      description: "Gas",
      participants: ["Alice", "Bob", "Charlie"]
    )

    spent = @trip.spent_by_person
    assert_equal 300, spent["Alice"]
    assert_equal 60, spent["Bob"]
    assert_equal 0, spent["Charlie"]
  end

  test "owed_by_person calculates fair share" do
    @trip.expenses.create!(
      payer: "Alice",
      amount: 300,
      description: "Hotel",
      participants: ["Alice", "Bob", "Charlie"]
    )
    @trip.expenses.create!(
      payer: "Bob",
      amount: 60,
      description: "Gas",
      participants: ["Alice", "Bob", "Charlie"]
    )

    owed = @trip.owed_by_person
    # Total 360, split 3 ways = 120 each
    assert_equal 120, owed["Alice"]
    assert_equal 120, owed["Bob"]
    assert_equal 120, owed["Charlie"]
  end

  test "net_balance calculates who owes what" do
    @trip.expenses.create!(
      payer: "Alice",
      amount: 300,
      description: "Hotel",
      participants: ["Alice", "Bob", "Charlie"]
    )
    @trip.expenses.create!(
      payer: "Bob",
      amount: 60,
      description: "Gas",
      participants: ["Alice", "Bob", "Charlie"]
    )

    balance = @trip.net_balance
    # Alice paid 300, owes 120 = +180 (owed money)
    assert_equal 180, balance["Alice"]
    # Bob paid 60, owes 120 = -60 (owes money)
    assert_equal -60, balance["Bob"]
    # Charlie paid 0, owes 120 = -120 (owes money)
    assert_equal -120, balance["Charlie"]
  end

  test "settlement_transactions generates valid settlements" do
    @trip.expenses.create!(
      payer: "Alice",
      amount: 300,
      description: "Hotel",
      participants: ["Alice", "Bob", "Charlie"]
    )
    @trip.expenses.create!(
      payer: "Bob",
      amount: 60,
      description: "Gas",
      participants: ["Alice", "Bob", "Charlie"]
    )

    transactions = @trip.settlement_transactions
    assert transactions.any?

    # Verify each transaction has required fields
    transactions.each do |t|
      assert t[:from].present?
      assert t[:to].present?
      assert t[:amount] > 0
    end

    # Verify settlements sum correctly
    # Bob owes 60, Charlie owes 120 = 180 total to Alice
    total = transactions.sum { |t| t[:amount] }
    assert_equal 180, total
  end
end
