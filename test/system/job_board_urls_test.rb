require "application_system_test_case"

class JobBoardUrlsTest < ApplicationSystemTestCase
  setup do
    @job_board_url = job_board_urls(:one)
  end

  test "visiting the index" do
    visit job_board_urls_url
    assert_selector "h1", text: "Job board urls"
  end

  test "should create job board url" do
    visit job_board_urls_url
    click_on "New job board url"

    fill_in "Link", with: @job_board_url.link
    fill_in "Region", with: @job_board_url.region_id
    click_on "Create Job board url"

    assert_text "Job board url was successfully created"
    click_on "Back"
  end

  test "should update Job board url" do
    visit job_board_url_url(@job_board_url)
    click_on "Edit this job board url", match: :first

    fill_in "Link", with: @job_board_url.link
    fill_in "Region", with: @job_board_url.region_id
    click_on "Update Job board url"

    assert_text "Job board url was successfully updated"
    click_on "Back"
  end

  test "should destroy Job board url" do
    visit job_board_url_url(@job_board_url)
    click_on "Destroy this job board url", match: :first

    assert_text "Job board url was successfully destroyed"
  end
end
