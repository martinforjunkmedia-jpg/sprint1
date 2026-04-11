require 'test_helper'

class ProductsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers  # ← ¡ESTO ES OBLIGATORIO!
  
  setup do
    @product = products(:one)
    @admin = admins(:admin_one)             # ← Carga admin del fixture
    sign_in @admin                           # ← ¡LOGUEA AL ADMIN!
  end

  test "should get index" do
    get products_url
    assert_response :success
  end

  test "should get new" do
    get new_product_url
    assert_response :success
  end

  test "should create product" do
    assert_difference('Product.count', 1) do
      post products_url, params: { 
        product: { 
          name: "Nuevo Producto", 
          price: 999,
          admin_id: @admin.id   # ← Incluye el admin_id
        } 
      }
    end
    
    assert_redirected_to product_path(Product.last)
  end

  test "should show product" do
    get product_url(@product)
    assert_response :success
  end

  test "should get edit" do
    get edit_product_url(@product)
    assert_response :success
  end

  test "should update product" do
    patch product_url(@product), params: { 
      product: { 
        name: "Producto Actualizado",
        price: 1500,
        admin_id: @admin.id   # ← Incluye el admin_id
      } 
    }
    
    assert_redirected_to product_path(@product)
  end

    test "should destroy product" do
    # PRIMERO elimina los cart_items asociados al producto
    CartItem.where(product: @product).destroy_all
    
    # LUEGO elimina el producto
    assert_difference('Product.count', -1) do
      delete product_url(@product)
    end
    
    assert_redirected_to products_url
  end
end