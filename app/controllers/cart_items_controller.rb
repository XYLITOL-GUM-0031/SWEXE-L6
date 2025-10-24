class CartItemsController < ApplicationController
  def new
    @cart_item = CartItem.new
    @products = Product.all
  end

  def create
    @cart = current_cart
    product = Product.find(params[:cart_item][:product_id])
    quantity = params[:cart_item][:quantity].to_i

    # 同じ商品がカートにある場合は数量を加算
    existing_item = @cart.cart_items.find_by(product_id: product.id)
    if existing_item
      existing_item.update(quantity: existing_item.quantity + quantity)
    else
      @cart.cart_items.create(product: product, quantity: quantity)
    end

    redirect_to cart_path(@cart), notice: '商品をカートに追加しました。'
  end

  def destroy
    cart_item = CartItem.find(params[:id])
    cart_item.destroy
    redirect_to cart_path(cart_item.cart), notice: '商品をカートから削除しました。'
  end
end
