require "test_helper"

class LiaisonoffrecvsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @liaisonoffrecv = liaisonoffrecvs(:one)
  end

  test "should get index" do
    get liaisonoffrecvs_url
    assert_response :success
  end

  test "should get new" do
    get new_liaisonoffrecv_url
    assert_response :success
  end

  test "should create liaisonoffrecv" do
    assert_difference("Liaisonoffrecv.count") do
      post liaisonoffrecvs_url, params: { liaisonoffrecv: { applied_at: @liaisonoffrecv.applied_at, joboffer_id: @liaisonoffrecv.joboffer_id, requires_calendar_change: @liaisonoffrecv.requires_calendar_change, resume_id: @liaisonoffrecv.resume_id, status: @liaisonoffrecv.status } }
    end

    assert_redirected_to liaisonoffrecv_url(Liaisonoffrecv.last)
  end

  test "should show liaisonoffrecv" do
    get liaisonoffrecv_url(@liaisonoffrecv)
    assert_response :success
  end

  test "should get edit" do
    get edit_liaisonoffrecv_url(@liaisonoffrecv)
    assert_response :success
  end

  test "should update liaisonoffrecv" do
    patch liaisonoffrecv_url(@liaisonoffrecv), params: { liaisonoffrecv: { applied_at: @liaisonoffrecv.applied_at, joboffer_id: @liaisonoffrecv.joboffer_id, requires_calendar_change: @liaisonoffrecv.requires_calendar_change, resume_id: @liaisonoffrecv.resume_id, status: @liaisonoffrecv.status } }
    assert_redirected_to liaisonoffrecv_url(@liaisonoffrecv)
  end

  test "should destroy liaisonoffrecv" do
    assert_difference("Liaisonoffrecv.count", -1) do
      delete liaisonoffrecv_url(@liaisonoffrecv)
    end

    assert_redirected_to liaisonoffrecvs_url
  end
end
