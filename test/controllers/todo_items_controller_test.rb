require "test_helper"

class TodoItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(username: "itemtest", email: "itemtest@example.com", password: "password123", password_confirmation: "password123")
    post "/auth/login", params: { email: @user.email, password: "password123" }, as: :json
    @token = JSON.parse(@response.body)["token"]
    post "/todos", params: { title: "Test Todo", description: "For item test" }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    @todo_id = JSON.parse(@response.body)["id"]
  end

  test "should create and show todo item" do
    assert_difference('TodoItem.count', 1) do
      post "/todos/#{@todo_id}/items", params: { content: "Test item", done: false }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    end
    assert_response :created
    item_id = JSON.parse(@response.body)["id"]

    get "/todos/#{@todo_id}/items/#{item_id}", headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Test item", body["content"]
    assert_equal false, body["done"]
  end

  test "should update and delete todo item" do
    post "/todos/#{@todo_id}/items", params: { content: "To update", done: false }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    item_id = JSON.parse(@response.body)["id"]

    put "/todos/#{@todo_id}/items/#{item_id}", params: { content: "Updated item", done: true }, headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Updated item", body["content"]
    assert_equal true, body["done"]

    assert_difference('TodoItem.count', -1) do
      delete "/todos/#{@todo_id}/items/#{item_id}", headers: { 'Authorization' => "Bearer #{@token}" }, as: :json
    end
    assert_response :success
    body = JSON.parse(@response.body)
    assert_equal "Todo item deleted", body["message"]
  end
end
