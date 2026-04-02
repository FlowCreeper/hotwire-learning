require "test_helper"

class StimulusControllerTest < ActionDispatch::IntegrationTest
  setup do
    @stimulu = stimulus(:one)
  end

  test "should get index" do
    get stimulus_url
    assert_response :success
  end

  test "should get new" do
    get new_stimulu_url
    assert_response :success
  end

  test "should create stimulu" do
    assert_difference("Stimulu.count") do
      post stimulus_url, params: { stimulu: { description: @stimulu.description, title: @stimulu.title } }
    end

    assert_redirected_to stimulu_url(Stimulu.last)
  end

  test "should show stimulu" do
    get stimulu_url(@stimulu)
    assert_response :success
  end

  test "should get edit" do
    get edit_stimulu_url(@stimulu)
    assert_response :success
  end

  test "should update stimulu" do
    patch stimulu_url(@stimulu), params: { stimulu: { description: @stimulu.description, title: @stimulu.title } }
    assert_redirected_to stimulu_url(@stimulu)
  end

  test "should destroy stimulu" do
    assert_difference("Stimulu.count", -1) do
      delete stimulu_url(@stimulu)
    end

    assert_redirected_to stimulus_url
  end
end
