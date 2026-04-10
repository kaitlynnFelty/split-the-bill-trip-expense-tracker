class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.string :description
      t.decimal :amount
      t.string :paid_by
      t.text :shared_with
      t.references :trip, null: false, foreign_key: true

      t.timestamps
    end
  end
end
