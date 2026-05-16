require "test_helper"

class JobBoardUrlsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @job_board_url = job_board_urls(:one)
  end

  test "should get index" do
    get job_board_urls_url
    assert_response :success
  end

  test "should get new" do
    get new_job_board_url_url
    assert_response :success
  end

  test "should create job_board_url" do
    assert_difference("JobBoardUrl.count") do
      post job_board_urls_url, params: { job_board_url: { link: @job_board_url.link, region_id: @job_board_url.region_id } }
    end

    assert_redirected_to job_board_url_url(JobBoardUrl.last)
  end

  test "should show job_board_url" do
    get job_board_url_url(@job_board_url)
    assert_response :success
  end

  test "should get edit" do
    get edit_job_board_url_url(@job_board_url)
    assert_response :success
  end

  test "should update job_board_url" do
    patch job_board_url_url(@job_board_url), params: { job_board_url: { link: @job_board_url.link, region_id: @job_board_url.region_id } }
    assert_redirected_to job_board_url_url(@job_board_url)
  end

  test "should destroy job_board_url" do
    assert_difference("JobBoardUrl.count", -1) do
      delete job_board_url_url(@job_board_url)
    end

    assert_redirected_to job_board_urls_url
  end
end
