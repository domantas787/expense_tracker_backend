module AuthHelper
  def auth_headers_for(user, password: "password123")
    user.update!(password: password, password_confirmation: password)

    post "/users/sign_in", params: { user: { email: user.email, password: password } }, as: :json
    token = response.headers["Authorization"]
    { "Authorization" => token }
  end
end
