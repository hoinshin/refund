require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get info" do
    get pages_info_url
    assert_response :success
  end

  test "should get product" do
    get pages_product_url
    assert_response :success
  end

  test "should get action" do
    get pages_action_url
    assert_response :success
  end

  test "should get together" do
    get pages_together_url
    assert_response :success
  end

  test "should get blog" do
    get pages_blog_url
    assert_response :success
  end
end
