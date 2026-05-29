require "test_helper"

class ProcessingIndustriesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get processing_industries_index_url
    assert_response :success
  end

  test "should get show" do
    get processing_industries_show_url
    assert_response :success
  end
end
