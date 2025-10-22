# frozen_string_literal: true

class AuthenticationController < ApplicationController

  def login
    email = params.require(:email)
    password = params.require(:password)
    user = User.find_by!(email: email)

    if user.authenticate(password)
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token: token, user: UserSerializer.new(user) }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end
