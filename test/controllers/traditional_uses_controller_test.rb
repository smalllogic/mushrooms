require "test_helper"

class TraditionalUsesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get traditional_uses_index_url
    assert_response :success
  end

  test "should get show" do
    get traditional_uses_show_url
    assert_response :success
  end
end
