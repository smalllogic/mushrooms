require "test_helper"

class Admin::TraditionalUsesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_traditional_uses_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_traditional_uses_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_traditional_uses_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_traditional_uses_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_traditional_uses_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_traditional_uses_destroy_url
    assert_response :success
  end
end
