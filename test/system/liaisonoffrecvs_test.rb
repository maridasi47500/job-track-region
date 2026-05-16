require "application_system_test_case"

class LiaisonoffrecvsTest < ApplicationSystemTestCase
  setup do
    @liaisonoffrecv = liaisonoffrecvs(:one)
  end

  test "visiting the index" do
    visit liaisonoffrecvs_url
    assert_selector "h1", text: "Liaisonoffrecvs"
  end

  test "should create liaisonoffrecv" do
    visit liaisonoffrecvs_url
    click_on "New liaisonoffrecv"

    fill_in "Applied at", with: @liaisonoffrecv.applied_at
    fill_in "Joboffer", with: @liaisonoffrecv.joboffer_id
    check "Requires calendar change" if @liaisonoffrecv.requires_calendar_change
    fill_in "Resume", with: @liaisonoffrecv.resume_id
    fill_in "Status", with: @liaisonoffrecv.status
    click_on "Create Liaisonoffrecv"

    assert_text "Liaisonoffrecv was successfully created"
    click_on "Back"
  end

  test "should update Liaisonoffrecv" do
    visit liaisonoffrecv_url(@liaisonoffrecv)
    click_on "Edit this liaisonoffrecv", match: :first

    fill_in "Applied at", with: @liaisonoffrecv.applied_at.to_s
    fill_in "Joboffer", with: @liaisonoffrecv.joboffer_id
    check "Requires calendar change" if @liaisonoffrecv.requires_calendar_change
    fill_in "Resume", with: @liaisonoffrecv.resume_id
    fill_in "Status", with: @liaisonoffrecv.status
    click_on "Update Liaisonoffrecv"

    assert_text "Liaisonoffrecv was successfully updated"
    click_on "Back"
  end

  test "should destroy Liaisonoffrecv" do
    visit liaisonoffrecv_url(@liaisonoffrecv)
    click_on "Destroy this liaisonoffrecv", match: :first

    assert_text "Liaisonoffrecv was successfully destroyed"
  end
end
