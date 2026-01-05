module Api
  class UsersController < ApplicationController
    # POST /api/signup
    def create
      @user = User.new(user_params)

      if @user.save
        token = generate_token(@user)
        render json: {
          user: { id: @user.id, email: @user.email },
          token: token
        }, status: :created
      else
        render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.require(:user).permit(:email, :password, :password_confirmation)
    end

    def generate_token(user)
      payload = user.to_token_payload
      payload[:exp] = 1.hour.from_now.to_i
      JWT.encode(payload, Rails.application.secret_key_base, "HS256")
    end
  end
end
