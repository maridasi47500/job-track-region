require "test_helper"

class IgnoreOffersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @ignore_offer = ignore_offers(:one)
  end

  test "should get index" do
    get ignore_offers_url
    assert_response :success
  end

  test "should get new" do
    get new_ignore_offer_url
    assert_response :success
  end

  test "should create ignore_offer" do
    assert_difference("IgnoreOffer.count") do
      post ignore_offers_url, params: { ignore_offer: { end_date: @ignore_offer.end_date, ignore: @ignore_offer.ignore, reason: @ignore_offer.reason, region_id: @ignore_offer.region_id, start_date: @ignore_offer.start_date, user_id: @ignore_offer.user_id } }
    end

    assert_redirected_to ignore_offer_url(IgnoreOffer.last)
  end

  test "should show ignore_offer" do
    get ignore_offer_url(@ignore_offer)
    assert_response :success
  end

  test "should get edit" do
    get edit_ignore_offer_url(@ignore_offer)
    assert_response :success
  end

  test "should update ignore_offer" do
    patch ignore_offer_url(@ignore_offer), params: { ignore_offer: { end_date: @ignore_offer.end_date, ignore: @ignore_offer.ignore, reason: @ignore_offer.reason, region_id: @ignore_offer.region_id, start_date: @ignore_offer.start_date, user_id: @ignore_offer.user_id } }
    assert_redirected_to ignore_offer_url(@ignore_offer)
  end

  test "should destroy ignore_offer" do
    assert_difference("IgnoreOffer.count", -1) do
      delete ignore_offer_url(@ignore_offer)
    end

    assert_redirected_to ignore_offers_url
  end
end
