require "test_helper"

class Api::ProtectedResourceControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get api_protected_resource_create_url
    assert_response :success
  end
end
