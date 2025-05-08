require "test_helper"

class Admin::DashboardControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    sign_in_as(@admin)
  end

  test "should get index" do
    get admin_dashboard_url
    assert_response :success
  end
end

def index
  respond_to do |format|
    format.html { render :index }
  end
end
