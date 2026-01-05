require "test_helper"

class Api::UsersControllerTest < ActionDispatch::IntegrationTest
  test "should signup" do
    assert_difference("User.count") do
      post api_signup_url,
           params: { user: { email: "new@example.com", password: "password", password_confirmation: "password" } },
           as: :json
    end

    assert_response :created
  end
end
