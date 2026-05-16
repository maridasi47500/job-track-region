require "test_helper"

class EntreprisesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @entreprise = entreprises(:one)
  end

  test "should get index" do
    get entreprises_url
    assert_response :success
  end

  test "should get new" do
    get new_entreprise_url
    assert_response :success
  end

  test "should create entreprise" do
    assert_difference("Entreprise.count") do
      post entreprises_url, params: { entreprise: { name: @entreprise.name, sector_id: @entreprise.sector_id, ville_id: @entreprise.ville_id, website: @entreprise.website } }
    end

    assert_redirected_to entreprise_url(Entreprise.last)
  end

  test "should show entreprise" do
    get entreprise_url(@entreprise)
    assert_response :success
  end

  test "should get edit" do
    get edit_entreprise_url(@entreprise)
    assert_response :success
  end

  test "should update entreprise" do
    patch entreprise_url(@entreprise), params: { entreprise: { name: @entreprise.name, sector_id: @entreprise.sector_id, ville_id: @entreprise.ville_id, website: @entreprise.website } }
    assert_redirected_to entreprise_url(@entreprise)
  end

  test "should destroy entreprise" do
    assert_difference("Entreprise.count", -1) do
      delete entreprise_url(@entreprise)
    end

    assert_redirected_to entreprises_url
  end
end
