class ExpensesController < ApplicationController
  before_action :authenticate_user!

  def index
    render json: current_user.expenses.includes(:category).order(spent_on: :desc)
  end

  def show
    render json: current_user.expenses.find(params[:id])
  end

  def create
    expense = current_user.expenses.new(expense_params)
    if expense.save
      render json: expense, status: :created
    else
      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    expense = current_user.expenses.find(params[:id])
    if expense.update(expense_params)
      render json: expense
    else
      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    expense = current_user.expenses.find(params[:id])
    expense.destroy!
    head :no_content
  end

  private

  def expense_params
  params.require(:expense).permit(:amount_cents, :currency, :spent_on, :description, :category_id)
  end

end
