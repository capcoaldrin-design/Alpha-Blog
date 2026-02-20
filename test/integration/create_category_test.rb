require "test_helper"

class CreateCategoryTest < ActionDispatch::IntegrationTest
  setup do
    @admin = User.create(username: "John", email: "john@gmail.com", password: "pass1", admin: true)
    sign_in_as(@admin)
  end
  test "get new category form and create category" do
    get "/categories/new"
    assert_response :success
    assert_difference "Category.count", 1 do
      post categories_path, params: { category: { name: "Sports" } }
      assert_response :redirect
    end
    follow_redirect!
    assert_response :success
    # it check if the "sports" match to the assert difference in the html body
    assert_match "Sports", response.body
  end

  test "get new category form and reject invalid category submission" do
    get "/categories/new"
    assert_response :success
    assert_no_difference "Category.count" do
      post categories_path, params: { category: { name: " " } }
    end
    assert_match "errors", response.body
    # allows to check for the existence of specific elements in the page
    assert_select "div.alert"
    assert_select "h4.alert-heading"
  end
end
