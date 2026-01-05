require "test_helper"

class Api::SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "should signin" do
    post api_signin_url, params: { email: @user.email, password: "password" }, as: :json
    assert_response :success
  end
end
