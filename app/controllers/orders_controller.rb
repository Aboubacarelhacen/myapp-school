# frozen_string_literal: true

class OrdersController < ApplicationController
  before_action :authorize_request
  before_action :set_order, only: %i[show update destroy]

  def index
    orders = Order.where(user_id: current_user.id).includes(order_items: :product)
    render json: orders, each_serializer: OrderSerializer
  end

  def show
    return render json: { error: "Forbidden" }, status: :forbidden if @order.user_id != current_user.id

    render json: @order, serializer: OrderSerializer
  end

  def create
    order = current_user.orders.build(order_params)
    ActiveRecord::Base.transaction do
      order.order_items.each { |oi| oi.unit_price ||= oi.product.price }
      if order.save
        order.recalculate_total!
        render json: order, serializer: OrderSerializer, status: :created
      else
        render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
        raise ActiveRecord::Rollback
      end
    end
  end

  def update
    return render json: { error: "Forbidden" }, status: :forbidden if @order.user_id != current_user.id

    if @order.update(order_params)
      @order.recalculate_total!
      render json: @order, serializer: OrderSerializer
    else
      render json: { errors: @order.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    return render json: { error: "Forbidden" }, status: :forbidden if @order.user_id != current_user.id

    @order.destroy
    head :no_content
  end

  private

  def set_order
    @order = Order.includes(:order_items).find(params[:id])
  end

  def order_params
    params.require(:order).permit(:status, order_items_attributes: %i[id product_id quantity unit_price _destroy])
  end
end
