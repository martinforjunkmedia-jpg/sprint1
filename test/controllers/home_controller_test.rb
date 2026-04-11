require 'test_helper'

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get root_url                    # ← Cambia home_Index_url por root_url
    # O usa: get home_index_url     # si esa es tu ruta específica
    assert_response :success
  end
end