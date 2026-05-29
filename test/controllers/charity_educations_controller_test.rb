require "test_helper"

class CharityEducationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get charity_educations_index_url
    assert_response :success
  end

  test "should get show" do
    get charity_educations_show_url
    assert_response :success
  end
end
