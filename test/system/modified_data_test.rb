require "application_system_test_case"

class ModifiedDataTest < ApplicationSystemTestCase
  setup do
    @modified_datum = modified_data(:one)
  end

  test "visiting the index" do
    visit modified_data_url
    assert_selector "h1", text: "Modified data"
  end

  test "should create modified datum" do
    visit modified_data_url
    click_on "New modified datum"

    fill_in "Data type", with: @modified_datum.data_type_id
    fill_in "Expires at", with: @modified_datum.expires_at
    fill_in "Profile", with: @modified_datum.profile
    fill_in "User", with: @modified_datum.user_id
    fill_in "Valeur", with: @modified_datum.valeur
    click_on "Create Modified datum"

    assert_text "Modified datum was successfully created"
    click_on "Back"
  end

  test "should update Modified datum" do
    visit modified_datum_url(@modified_datum)
    click_on "Edit this modified datum", match: :first

    fill_in "Data type", with: @modified_datum.data_type_id
    fill_in "Expires at", with: @modified_datum.expires_at.to_s
    fill_in "Profile", with: @modified_datum.profile
    fill_in "User", with: @modified_datum.user_id
    fill_in "Valeur", with: @modified_datum.valeur
    click_on "Update Modified datum"

    assert_text "Modified datum was successfully updated"
    click_on "Back"
  end

  test "should destroy Modified datum" do
    visit modified_datum_url(@modified_datum)
    click_on "Destroy this modified datum", match: :first

    assert_text "Modified datum was successfully destroyed"
  end
end
