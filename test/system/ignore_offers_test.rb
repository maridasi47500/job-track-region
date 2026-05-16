require "application_system_test_case"

class IgnoreOffersTest < ApplicationSystemTestCase
  setup do
    @ignore_offer = ignore_offers(:one)
  end

  test "visiting the index" do
    visit ignore_offers_url
    assert_selector "h1", text: "Ignore offers"
  end

  test "should create ignore offer" do
    visit ignore_offers_url
    click_on "New ignore offer"

    fill_in "End date", with: @ignore_offer.end_date
    check "Ignore" if @ignore_offer.ignore
    fill_in "Reason", with: @ignore_offer.reason
    fill_in "Region", with: @ignore_offer.region_id
    fill_in "Start date", with: @ignore_offer.start_date
    fill_in "User", with: @ignore_offer.user_id
    click_on "Create Ignore offer"

    assert_text "Ignore offer was successfully created"
    click_on "Back"
  end

  test "should update Ignore offer" do
    visit ignore_offer_url(@ignore_offer)
    click_on "Edit this ignore offer", match: :first

    fill_in "End date", with: @ignore_offer.end_date
    check "Ignore" if @ignore_offer.ignore
    fill_in "Reason", with: @ignore_offer.reason
    fill_in "Region", with: @ignore_offer.region_id
    fill_in "Start date", with: @ignore_offer.start_date
    fill_in "User", with: @ignore_offer.user_id
    click_on "Update Ignore offer"

    assert_text "Ignore offer was successfully updated"
    click_on "Back"
  end

  test "should destroy Ignore offer" do
    visit ignore_offer_url(@ignore_offer)
    click_on "Destroy this ignore offer", match: :first

    assert_text "Ignore offer was successfully destroyed"
  end
end
