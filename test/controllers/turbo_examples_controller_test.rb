require "test_helper"

class TurboExamplesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @turbo_example = turbo_examples(:one)
  end

  test "should get index" do
    get turbo_examples_url
    assert_response :success
  end

  test "should get new" do
    get new_turbo_example_url
    assert_response :success
  end

  test "should create turbo_example" do
    assert_difference("TurboExample.count") do
      post turbo_examples_url, params: { turbo_example: { title: @turbo_example.title } }
    end

    assert_redirected_to turbo_example_url(TurboExample.last)
  end

  test "should show turbo_example" do
    get turbo_example_url(@turbo_example)
    assert_response :success
  end

  test "should get edit" do
    get edit_turbo_example_url(@turbo_example)
    assert_response :success
  end

  test "should update turbo_example" do
    patch turbo_example_url(@turbo_example), params: { turbo_example: { title: @turbo_example.title } }
    assert_redirected_to turbo_example_url(@turbo_example)
  end

  test "should destroy turbo_example" do
    assert_difference("TurboExample.count", -1) do
      delete turbo_example_url(@turbo_example)
    end

    assert_redirected_to turbo_examples_url
  end
end
