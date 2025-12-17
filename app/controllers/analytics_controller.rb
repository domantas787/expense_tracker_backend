class AnalyticsController < ApplicationController
  before_action :authenticate_user!

  def summary
    expenses = current_user.expenses

    total_cents = expenses.sum(:amount_cents)

    start_of_month = Date.current.beginning_of_month
    month_cents = expenses.where("spent_on >= ?", start_of_month).sum(:amount_cents)

    by_category = expenses
      .left_joins(:category)
      .group("categories.name")
      .sum(:amount_cents)
      .map do |name, cents|
        { category: (name || "Uncategorised"), amount_cents: cents }
      end
      .sort_by { |row| -row[:amount_cents] }

    render json: {
      total_cents: total_cents,
      month_cents: month_cents,
      by_category: by_category
    }
  end
end
