require "rails_helper"

RSpec.describe "Expenses API", type: :request do
  it "rejects unauthenticated requests" do
    get "/expenses", as: :json
    expect([401, 403]).to include(response.status)
  end
end
