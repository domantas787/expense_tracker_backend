require "rails_helper"

RSpec.describe JwtDenylist, type: :model do
  it "can store a revoked token jti" do
    j = JwtDenylist.create!(jti: "test-jti", exp: 1.day.from_now)
    expect(j.jti).to eq("test-jti")
  end
end
