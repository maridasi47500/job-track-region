require "test_helper"

class ModifiedDataControllerTest < ActionDispatch::IntegrationTest
  setup do
    @modified_datum = modified_data(:one)
  end

  test "should get index" do
    get modified_data_url
    assert_response :success
  end

  test "should get new" do
    get new_modified_datum_url
    assert_response :success
  end

  test "should create modified_datum" do
    assert_difference("ModifiedDatum.count") do
      post modified_data_url, params: { modified_datum: { data_type_id: @modified_datum.data_type_id, expires_at: @modified_datum.expires_at, profile: @modified_datum.profile, user_id: @modified_datum.user_id, valeur: @modified_datum.valeur } }
    end

    assert_redirected_to modified_datum_url(ModifiedDatum.last)
  end

  test "should show modified_datum" do
    get modified_datum_url(@modified_datum)
    assert_response :success
  end

  test "should get edit" do
    get edit_modified_datum_url(@modified_datum)
    assert_response :success
  end

  test "should update modified_datum" do
    patch modified_datum_url(@modified_datum), params: { modified_datum: { data_type_id: @modified_datum.data_type_id, expires_at: @modified_datum.expires_at, profile: @modified_datum.profile, user_id: @modified_datum.user_id, valeur: @modified_datum.valeur } }
    assert_redirected_to modified_datum_url(@modified_datum)
  end

  test "should destroy modified_datum" do
    assert_difference("ModifiedDatum.count", -1) do
      delete modified_datum_url(@modified_datum)
    end

    assert_redirected_to modified_data_url
  end
end
