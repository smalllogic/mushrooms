require "test_helper"

class Admin::TestingQualitiesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_testing_qualities_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_testing_qualities_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_testing_qualities_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_testing_qualities_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_testing_qualities_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_testing_qualities_destroy_url
    assert_response :success
  end
end
