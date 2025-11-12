class Expense < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true

  monetize :amount_cents, with_model_currency: :currency, numericality: { greater_than_or_equal_to: 0 }

  validates :currency, presence: true, length: { is: 3 }
  validates :spent_on, presence: true

  scope :recent, -> { order(spent_on: :desc) }
end
