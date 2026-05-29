require "test_helper"

class Admin::CharityEducationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_charity_educations_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_charity_educations_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_charity_educations_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_charity_educations_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_charity_educations_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_charity_educations_destroy_url
    assert_response :success
  end
end
