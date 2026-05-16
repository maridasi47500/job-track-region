require "application_system_test_case"

class LiaisonregionsvillesTest < ApplicationSystemTestCase
  setup do
    @liaisonregionsville = liaisonregionsvilles(:one)
  end

  test "visiting the index" do
    visit liaisonregionsvilles_url
    assert_selector "h1", text: "Liaisonregionsvilles"
  end

  test "should create liaisonregionsville" do
    visit liaisonregionsvilles_url
    click_on "New liaisonregionsville"

    fill_in "Region", with: @liaisonregionsville.region_id
    fill_in "Ville", with: @liaisonregionsville.ville_id
    click_on "Create Liaisonregionsville"

    assert_text "Liaisonregionsville was successfully created"
    click_on "Back"
  end

  test "should update Liaisonregionsville" do
    visit liaisonregionsville_url(@liaisonregionsville)
    click_on "Edit this liaisonregionsville", match: :first

    fill_in "Region", with: @liaisonregionsville.region_id
    fill_in "Ville", with: @liaisonregionsville.ville_id
    click_on "Update Liaisonregionsville"

    assert_text "Liaisonregionsville was successfully updated"
    click_on "Back"
  end

  test "should destroy Liaisonregionsville" do
    visit liaisonregionsville_url(@liaisonregionsville)
    click_on "Destroy this liaisonregionsville", match: :first

    assert_text "Liaisonregionsville was successfully destroyed"
  end
end
