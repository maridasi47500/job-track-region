require "application_system_test_case"

class EntreprisesTest < ApplicationSystemTestCase
  setup do
    @entreprise = entreprises(:one)
  end

  test "visiting the index" do
    visit entreprises_url
    assert_selector "h1", text: "Entreprises"
  end

  test "should create entreprise" do
    visit entreprises_url
    click_on "New entreprise"

    fill_in "Name", with: @entreprise.name
    fill_in "Sector", with: @entreprise.sector_id
    fill_in "Ville", with: @entreprise.ville_id
    fill_in "Website", with: @entreprise.website
    click_on "Create Entreprise"

    assert_text "Entreprise was successfully created"
    click_on "Back"
  end

  test "should update Entreprise" do
    visit entreprise_url(@entreprise)
    click_on "Edit this entreprise", match: :first

    fill_in "Name", with: @entreprise.name
    fill_in "Sector", with: @entreprise.sector_id
    fill_in "Ville", with: @entreprise.ville_id
    fill_in "Website", with: @entreprise.website
    click_on "Update Entreprise"

    assert_text "Entreprise was successfully updated"
    click_on "Back"
  end

  test "should destroy Entreprise" do
    visit entreprise_url(@entreprise)
    click_on "Destroy this entreprise", match: :first

    assert_text "Entreprise was successfully destroyed"
  end
end
