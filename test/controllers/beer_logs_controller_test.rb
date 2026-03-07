require "test_helper"

class BeerLogsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @beer_log = beer_logs(:one)
  end

  test "should get index" do
    get beer_logs_url
    assert_response :success
  end

  test "should get new" do
    get new_beer_log_url
    assert_response :success
  end

  test "should create beer_log" do
    assert_difference("BeerLog.count") do
      post beer_logs_url, params: { beer_log: { amount: @beer_log.amount, comment: @beer_log.comment, companion: @beer_log.companion, drunk_at: @beer_log.drunk_at, name: @beer_log.name, place: @beer_log.place, rating: @beer_log.rating } }
    end

    assert_redirected_to beer_log_url(BeerLog.last)
  end

  test "should show beer_log" do
    get beer_log_url(@beer_log)
    assert_response :success
  end

  test "should get edit" do
    get edit_beer_log_url(@beer_log)
    assert_response :success
  end

  test "should update beer_log" do
    patch beer_log_url(@beer_log), params: { beer_log: { amount: @beer_log.amount, comment: @beer_log.comment, companion: @beer_log.companion, drunk_at: @beer_log.drunk_at, name: @beer_log.name, place: @beer_log.place, rating: @beer_log.rating } }
    assert_redirected_to beer_log_url(@beer_log)
  end

  test "should destroy beer_log" do
    assert_difference("BeerLog.count", -1) do
      delete beer_log_url(@beer_log)
    end

    assert_redirected_to beer_logs_url
  end
end
