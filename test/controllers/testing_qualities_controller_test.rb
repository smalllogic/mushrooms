require "test_helper"

class TestingQualitiesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get testing_qualities_index_url
    assert_response :success
  end

  test "should get show" do
    get testing_qualities_show_url
    assert_response :success
  end
end
