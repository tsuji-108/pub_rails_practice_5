require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @todo = todos(:one)
    @user = users(:one)
    payload = @user.to_token_payload
    payload[:exp] = 1.hour.from_now.to_i
    token = JWT.encode(payload, Rails.application.secret_key_base, "HS256")
    @auth_headers = {
      "Authorization" => ActionController::HttpAuthentication::Token.encode_credentials(token)
    }
  end

  test "should get index" do
    get api_todos_url, headers: @auth_headers, as: :json
    assert_response :success
  end

  test "should create todo" do
    assert_difference("Todo.count") do
      post api_todos_url, params: { todo: { completed: @todo.completed, title: @todo.title } }, headers: @auth_headers, as: :json
    end

    assert_response :created
    assert_equal @user.id, Todo.order(:id).last.user_id
  end

  test "should show todo" do
    get api_todo_url(@todo), headers: @auth_headers, as: :json
    assert_response :success
  end

  test "should update todo" do
    patch api_todo_url(@todo), params: { todo: { completed: @todo.completed, title: @todo.title } }, headers: @auth_headers, as: :json
    assert_response :success
  end

  test "should destroy todo" do
    assert_difference("Todo.count", -1) do
      delete api_todo_url(@todo), headers: @auth_headers, as: :json
    end

    assert_response :no_content
  end
end
