class CategoriesController < ApplicationController
  before_action :authenticate_user!

  def index
    render json: current_user.categories.order(:name)
  end

  def create
    cat = current_user.categories.new(category_params)
    if cat.save
      render json: cat, status: :created
    else
      render json: { errors: cat.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    cat = current_user.categories.find(params[:id])
    if cat.update(category_params)
      render json: cat
    else
      render json: { errors: cat.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    cat = current_user.categories.find(params[:id])
    cat.destroy!
    head :no_content
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end
end
