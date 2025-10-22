# frozen_string_literal: true

class OrderItemsController < ApplicationController
  before_action :authorize_request
  before_action :set_order

  def index
    render json: @order.order_items, each_serializer: OrderItemSerializer
  end

  def create
    item = @order.order_items.build(order_item_params)
    item.unit_price ||= item.product.price
    if item.save
      @order.recalculate_total!
      render json: item, serializer: OrderItemSerializer, status: :created
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    item = @order.order_items.find(params[:id])
    item.destroy
    @order.recalculate_total!
    head :no_content
  end

  private

  def set_order
    @order = Order.find(params[:order_id])
    return render json: { error: "Forbidden" }, status: :forbidden if @order.user_id != current_user.id
  end

  def order_item_params
    params.require(:order_item).permit(:product_id, :quantity, :unit_price)
  end
end
