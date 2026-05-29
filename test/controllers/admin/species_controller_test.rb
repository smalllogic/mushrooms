require "test_helper"

class Admin::SpeciesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_species_index_url
    assert_response :success
  end

  test "should get new" do
    get admin_species_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_species_create_url
    assert_response :success
  end

  test "should get edit" do
    get admin_species_edit_url
    assert_response :success
  end

  test "should get update" do
    get admin_species_update_url
    assert_response :success
  end

  test "should get destroy" do
    get admin_species_destroy_url
    assert_response :success
  end
end
