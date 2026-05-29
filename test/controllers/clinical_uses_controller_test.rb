require "test_helper"

class ClinicalUsesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get clinical_uses_index_url
    assert_response :success
  end

  test "should get show" do
    get clinical_uses_show_url
    assert_response :success
  end
end
