require "application_system_test_case"

class DataTypesTest < ApplicationSystemTestCase
  setup do
    @data_type = data_types(:one)
  end

  test "visiting the index" do
    visit data_types_url
    assert_selector "h1", text: "Data types"
  end

  test "should create data type" do
    visit data_types_url
    click_on "New data type"

    fill_in "Name", with: @data_type.name
    click_on "Create Data type"

    assert_text "Data type was successfully created"
    click_on "Back"
  end

  test "should update Data type" do
    visit data_type_url(@data_type)
    click_on "Edit this data type", match: :first

    fill_in "Name", with: @data_type.name
    click_on "Update Data type"

    assert_text "Data type was successfully updated"
    click_on "Back"
  end

  test "should destroy Data type" do
    visit data_type_url(@data_type)
    click_on "Destroy this data type", match: :first

    assert_text "Data type was successfully destroyed"
  end
end
