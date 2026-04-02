require "test_helper"

class RealTimesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @real_time = real_times(:one)
  end

  test "should get index" do
    get real_times_url
    assert_response :success
  end

  test "should get new" do
    get new_real_time_url
    assert_response :success
  end

  test "should create real_time" do
    assert_difference("RealTime.count") do
      post real_times_url, params: { real_time: { message: @real_time.message } }
    end

    assert_redirected_to real_time_url(RealTime.last)
  end

  test "should show real_time" do
    get real_time_url(@real_time)
    assert_response :success
  end

  test "should get edit" do
    get edit_real_time_url(@real_time)
    assert_response :success
  end

  test "should update real_time" do
    patch real_time_url(@real_time), params: { real_time: { message: @real_time.message } }
    assert_redirected_to real_time_url(@real_time)
  end

  test "should destroy real_time" do
    assert_difference("RealTime.count", -1) do
      delete real_time_url(@real_time)
    end

    assert_redirected_to real_times_url
  end
end
