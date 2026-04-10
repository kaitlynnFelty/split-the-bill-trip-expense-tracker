# Debt Settlement Features

## Overview

This Ruby on Rails application now includes comprehensive expense tracking and debt settlement features for group trips. Users can:

1. **Record Expenses** - Add expenses paid by individual trip participants
2. **Track Spending** - View how much each person has paid
3. **Calculate Fair Share** - Automatically compute what each person owes based on their participation in expenses
4. **Settle Debts** - Get an optimal strategy for settling all debts with minimal transactions

## Features

### 1. Expense Management

#### Add Expenses
- Navigate to a trip detail page
- Click "Add Expense" 
- Enter:
  - **Payer**: Who paid for the expense (must be one of the trip participants)
  - **Amount**: The total expense amount
  - **Description**: What the expense was for (e.g., "Hotel", "Dinner")
  - **Participants**: Select which trip members participated in this expense

#### Edit/Delete Expenses
- Click "Edit" next to any expense to modify it
- Click "Delete" to remove an expense

### 2. Expense Summary

The trip detail page displays three key sections:

#### Money Spent
Shows how much each person has paid out of pocket:
```
Alice: $300.00
Bob:   $60.00
Charlie: $0.00
```

#### Money Owed (Fair Share)
Shows each person's fair share of all expenses:
```
Alice: $120.00  (split equally: $360 / 3)
Bob:   $120.00
Charlie: $120.00
```

#### Net Balance
Shows the bottom line for each person:
- **Positive value** = They are owed money (shown in green)
- **Negative value** = They owe money (shown in red)
- **Zero** = Settled (shown in gray)

Example:
```
Alice:   owed $180.00  (paid $300, owes $120)
Bob:     owes $60.00   (paid $60, owes $120)
Charlie: owes $120.00  (paid $0, owes $120)
```

### 3. Settlement Transactions

The app generates an optimal list of transactions to settle all debts:

```
1. Bob pays $60.00 to Alice
2. Charlie pays $120.00 to Alice
```

This algorithm ensures:
- **Minimal transactions**: Uses an efficient matching algorithm to reduce the number of payments needed
- **Complete settlement**: All debts are fully resolved
- **Clear instructions**: Simple payment instructions anyone can follow

## Data Models

### Trip Model
```ruby
class Trip < ApplicationRecord
  has_many :expenses, dependent: :destroy
  
  # Methods:
  # - participants_list: Parse comma-separated participants into an array
  # - spent_by_person: Hash of {person => total_amount_spent}
  # - owed_by_person: Hash of {person => their_fair_share}
  # - net_balance: Hash of {person => balance}
  # - settlement_transactions: Array of {from:, to:, amount:} hashes
end
```

### Expense Model
```ruby
class Expense < ApplicationRecord
  belongs_to :trip
  
  # Attributes:
  # - payer: Who paid (string)
  # - amount: Total expense amount (decimal)
  # - description: What it was for (string)
  # - participants: JSON array of who participated
  
  # Methods:
  # - participants_list: Parse participants into an array
end
```

## Database Schema

### trips table
- id (primary key)
- name (string)
- start_date (date)
- end_date (date)
- participants (text - comma-separated or JSON array)
- timestamps

### expenses table
- id (primary key)
- trip_id (foreign key)
- payer (string)
- amount (decimal)
- description (string)
- participants (text - JSON array)
- timestamps

## Usage Examples

### Example 1: Simple Three-Person Trip

**Scenario**: Alice, Bob, and Charlie go on a $360 trip.
- Alice pays $300 for the hotel
- Bob pays $60 for gas
- Charlie pays nothing

**Results**:
- Alice is owed $180
- Bob owes $60
- Charlie owes $120

**Settlement**:
1. Bob pays Alice $60
2. Charlie pays Alice $120

### Example 2: Uneven Participation

**Scenario**: Two people spend money, but only one participated in an expense.
- Alice pays $100 for a meal for 2 people (Alice & Bob)
- Bob pays $50 for a solo activity (just Bob)

**Fair Share Calculation**:
- Meal: $100 ÷ 2 = $50 each
- Activity: $50 ÷ 1 = $50 (only Bob's share)
- Alice owes: $50
- Bob owes: $50 + $50 = $100

## API Methods

### Trip#spent_by_person
Returns a hash of how much each person spent:
```ruby
trip.spent_by_person
# => {"Alice" => 300.0, "Bob" => 60.0, "Charlie" => 0.0}
```

### Trip#owed_by_person
Returns a hash of each person's fair share:
```ruby
trip.owed_by_person
# => {"Alice" => 120.0, "Bob" => 120.0, "Charlie" => 120.0}
```

### Trip#net_balance
Returns a hash of balances (positive = owed to them, negative = they owe):
```ruby
trip.net_balance
# => {"Alice" => 180.0, "Bob" => -60.0, "Charlie" => -120.0}
```

### Trip#settlement_transactions
Returns an array of optimal payment transactions:
```ruby
trip.settlement_transactions
# => [
#      {from: "Bob", to: "Alice", amount: 60.0},
#      {from: "Charlie", to: "Alice", amount: 120.0}
#    ]
```

## Testing

Run the test suite to verify the settlement logic:

```bash
rails test test/models/trip_test.rb
```

Tests include:
- Parsing comma-separated participants
- Calculating spending per person
- Computing fair shares
- Calculating net balances
- Generating settlement transactions

## UI Features

### Visual Indicators
- **Green rows** (balance-positive): Person is owed money
- **Red rows** (balance-negative): Person owes money
- **Gray rows** (balance-zero): Settled

### Interactive Elements
- Add/Edit/Delete expense buttons on each trip
- Clear transaction list with arrow-like formatting
- Responsive tables for expense and settlement data

## Future Enhancements

Possible improvements:
1. Multiple currencies support
2. Expense categories and filtering
3. CSV export of settlement instructions
4. Email notifications for payment reminders
5. Mobile app for easy expense logging
6. Photos/receipts attachment to expenses
7. Repeated/recurring trip expenses
8. Tip calculation and splitting
9. Tax/gratuity distribution
10. Real-time balance updates with WebSockets
