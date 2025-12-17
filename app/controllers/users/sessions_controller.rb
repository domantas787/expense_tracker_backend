class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  # Successful login
  def respond_with(resource, _opts = {})
    render json: {
      message: "Logged in successfully",
      user: resource
    }, status: :ok
  end

  # Successful logout
  def respond_to_on_destroy
    if request.headers['Authorization'].present?
      render json: { message: "Logged out successfully" }, status: :ok
    else
      render json: { message: "No active session" }, status: :unauthorized
    end
  end
end
