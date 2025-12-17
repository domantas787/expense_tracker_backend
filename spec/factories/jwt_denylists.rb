FactoryBot.define do
  factory :jwt_denylist do
    jti { "MyString" }
    exp { "2025-12-17 21:07:00" }
  end
end
