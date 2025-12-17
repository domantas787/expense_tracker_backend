class CreateExpenses < ActiveRecord::Migration[8.0]
  def change
    create_table :expenses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.integer :amount_cents
      t.string :currency
      t.date :spent_on
      t.string :description

      t.timestamps
    end
  end
end
