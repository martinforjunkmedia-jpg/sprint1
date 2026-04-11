class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def create
    product = Product.find(params[:product_id])
    quantity = params[:quantity].to_i
    
    # Buscamos si el usuario ya tiene este producto en su carrito
    @cart_item = current_user.cart_items.find_or_initialize_by(product_id: product.id)

    # Si es nuevo, la cantidad será la que envió el user.
    # Si ya existía, sumamos la nueva cantidad a la anterior.
    if @cart_item.new_record?
      @cart_item.quantity = quantity
    else
      @cart_item.quantity += quantity
    end

    if @cart_item.save
      redirect_to root_path, notice: "#{product.name} (x#{@cart_item.quantity}) añadido al carrito."
    else
      redirect_to product_path(product), alert: "No se pudo añadir al carrito."
    end
  end
end