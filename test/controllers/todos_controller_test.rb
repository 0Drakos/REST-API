require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(username: "apitest", email: "apitest@example.com", password: "password123", password_confirmation: "password123")
    post "/auth/login", params: { email: @user.email, password: "password123" }, as: :json
    @token = JSON.parse(@response.body)["token"]
  end

  test "should create and show todo" do
    assert_difference('Todo.count', 1) do
      post "/todos", params: { title: "Test Todo", description: "API test todo" }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    end
    assert_response :created
    todo_id = JSON.parse(@response.body)["id"]

    get "/todos/#{todo_id}", headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Test Todo", body["title"]
    assert_equal "API test todo", body["description"]
  end

  test "should update and delete todo" do
    post "/todos", params: { title: "To update", description: "desc" }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    todo_id = JSON.parse(@response.body)["id"]

    put "/todos/#{todo_id}", params: { title: "Updated title" }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Updated title", body["title"]

    assert_difference('Todo.count', -1) do
      delete "/todos/#{todo_id}", headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    end
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Todo deleted", body["message"]
  end
end
