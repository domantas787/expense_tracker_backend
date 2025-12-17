class Expense < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true

  validates :amount_cents, presence: true, numericality: { greater_than: 0 }
  validates :currency, presence: true
  validates :spent_on, presence: true

  scope :recent, -> { order(spent_on: :desc) }
end
