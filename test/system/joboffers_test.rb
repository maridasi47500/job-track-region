require "application_system_test_case"

class JoboffersTest < ApplicationSystemTestCase
  setup do
    @joboffer = joboffers(:one)
  end

  test "visiting the index" do
    visit joboffers_url
    assert_selector "h1", text: "Joboffers"
  end

  test "should create joboffer" do
    visit joboffers_url
    click_on "New joboffer"

    fill_in "Company", with: @joboffer.company_id
    fill_in "Contract type", with: @joboffer.contract_type
    fill_in "Description", with: @joboffer.description
    fill_in "Keywords", with: @joboffer.keywords
    fill_in "Metier", with: @joboffer.metier_id
    fill_in "Periode", with: @joboffer.periode_id
    fill_in "Salary max", with: @joboffer.salary_max
    fill_in "Salary min", with: @joboffer.salary_min
    fill_in "Sector", with: @joboffer.sector_id
    fill_in "Source url", with: @joboffer.source_url
    fill_in "Title", with: @joboffer.title
    fill_in "Ville", with: @joboffer.ville_id
    click_on "Create Joboffer"

    assert_text "Joboffer was successfully created"
    click_on "Back"
  end

  test "should update Joboffer" do
    visit joboffer_url(@joboffer)
    click_on "Edit this joboffer", match: :first

    fill_in "Company", with: @joboffer.company_id
    fill_in "Contract type", with: @joboffer.contract_type
    fill_in "Description", with: @joboffer.description
    fill_in "Keywords", with: @joboffer.keywords
    fill_in "Metier", with: @joboffer.metier_id
    fill_in "Periode", with: @joboffer.periode_id
    fill_in "Salary max", with: @joboffer.salary_max
    fill_in "Salary min", with: @joboffer.salary_min
    fill_in "Sector", with: @joboffer.sector_id
    fill_in "Source url", with: @joboffer.source_url
    fill_in "Title", with: @joboffer.title
    fill_in "Ville", with: @joboffer.ville_id
    click_on "Update Joboffer"

    assert_text "Joboffer was successfully updated"
    click_on "Back"
  end

  test "should destroy Joboffer" do
    visit joboffer_url(@joboffer)
    click_on "Destroy this joboffer", match: :first

    assert_text "Joboffer was successfully destroyed"
  end
end
