class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: JwtDenylist

  has_many :expenses, dependent: :destroy
  has_many :categories, dependent: :destroy

  after_create :seed_default_categories

  private

  def seed_default_categories
    %w[Food Transport Bills Entertainment Other].each do |n|
      categories.create!(name: n)
    end
  end
end

