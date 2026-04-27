require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "root page renders the product identity" do
    get root_url

    assert_response :success
    assert_select "h1", "Good Programming"
    assert_select "p", /Thoughtful films/
  end
end
