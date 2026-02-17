require "test_helper"

class AuthControllerTest < ActionDispatch::IntegrationTest
  test "should signup user" do
    assert_difference('User.count', 1) do
      post "/signup", params: {
        username: "testuser",
        email: "test@example.com",
        password: "password123",
        password_confirmation: "password123"
      }, as: :json
    end
    assert_response :created
    body = JSON.parse(@response.body)
    assert_equal "User created successfully", body["message"]
  end


  test "should login user and return token" do
    User.create!(
      username: "test2",
      email: "test2@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
    post "/auth/login", params: {
      email: "test2@example.com",
      password: "password123"
    }, as: :json
    assert_response :success
    body = JSON.parse(@response.body)
    assert body["token"].present?, "Token should be present in response"
  end
end
