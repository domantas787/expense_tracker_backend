require "rails_helper"

RSpec.describe User, type: :model do
  it "is invalid without an email" do
    u = User.new(password: "password123", password_confirmation: "password123")
    expect(u.valid?).to be(false)
  end
end
