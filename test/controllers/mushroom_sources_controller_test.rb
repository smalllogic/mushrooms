require "test_helper"

class MushroomSourcesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get mushroom_sources_index_url
    assert_response :success
  end

  test "should get show" do
    get mushroom_sources_show_url
    assert_response :success
  end
end
