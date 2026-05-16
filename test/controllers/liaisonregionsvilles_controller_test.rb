require "test_helper"

class LiaisonregionsvillesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @liaisonregionsville = liaisonregionsvilles(:one)
  end

  test "should get index" do
    get liaisonregionsvilles_url
    assert_response :success
  end

  test "should get new" do
    get new_liaisonregionsville_url
    assert_response :success
  end

  test "should create liaisonregionsville" do
    assert_difference("Liaisonregionsville.count") do
      post liaisonregionsvilles_url, params: { liaisonregionsville: { region_id: @liaisonregionsville.region_id, ville_id: @liaisonregionsville.ville_id } }
    end

    assert_redirected_to liaisonregionsville_url(Liaisonregionsville.last)
  end

  test "should show liaisonregionsville" do
    get liaisonregionsville_url(@liaisonregionsville)
    assert_response :success
  end

  test "should get edit" do
    get edit_liaisonregionsville_url(@liaisonregionsville)
    assert_response :success
  end

  test "should update liaisonregionsville" do
    patch liaisonregionsville_url(@liaisonregionsville), params: { liaisonregionsville: { region_id: @liaisonregionsville.region_id, ville_id: @liaisonregionsville.ville_id } }
    assert_redirected_to liaisonregionsville_url(@liaisonregionsville)
  end

  test "should destroy liaisonregionsville" do
    assert_difference("Liaisonregionsville.count", -1) do
      delete liaisonregionsville_url(@liaisonregionsville)
    end

    assert_redirected_to liaisonregionsvilles_url
  end
end
