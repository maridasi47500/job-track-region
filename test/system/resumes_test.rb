require "application_system_test_case"

class ResumesTest < ApplicationSystemTestCase
  setup do
    @resume = resumes(:one)
  end

  test "visiting the index" do
    visit resumes_url
    assert_selector "h1", text: "Resumes"
  end

  test "should create resume" do
    visit resumes_url
    click_on "New resume"

    fill_in "Content", with: @resume.content
    fill_in "Keywords", with: @resume.keywords
    fill_in "Region", with: @resume.region_id
    fill_in "Target job name", with: @resume.target_job_name
    fill_in "Target salary", with: @resume.target_salary
    fill_in "Title", with: @resume.title
    fill_in "User", with: @resume.user_id
    click_on "Create Resume"

    assert_text "Resume was successfully created"
    click_on "Back"
  end

  test "should update Resume" do
    visit resume_url(@resume)
    click_on "Edit this resume", match: :first

    fill_in "Content", with: @resume.content
    fill_in "Keywords", with: @resume.keywords
    fill_in "Region", with: @resume.region_id
    fill_in "Target job name", with: @resume.target_job_name
    fill_in "Target salary", with: @resume.target_salary
    fill_in "Title", with: @resume.title
    fill_in "User", with: @resume.user_id
    click_on "Update Resume"

    assert_text "Resume was successfully updated"
    click_on "Back"
  end

  test "should destroy Resume" do
    visit resume_url(@resume)
    click_on "Destroy this resume", match: :first

    assert_text "Resume was successfully destroyed"
  end
end
