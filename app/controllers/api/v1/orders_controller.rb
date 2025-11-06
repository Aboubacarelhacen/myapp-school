# frozen_string_literal: true

module Api
  module V1
    class OrdersController < ApplicationController
      # Public endpoint for demo purposes - no authentication required
      
      def index
        orders = Order.all.order(created_at: :desc).limit(50)
        
        # Simple JSON response matching frontend expectations
        render json: orders.map { |order|
          {
            id: order.id,
            customer_name: order.customer_name || "Guest",
            total_amount: order.total.to_f,
            status: order.status,
            created_at: order.created_at
          }
        }
      end

      def create
        # Extract parameters - prefer unwrapped for API calls
        customer_name = params[:customer_name] || params.dig(:order, :customer_name)
        total_amount = params[:total_amount]&.to_f || params.dig(:order, :total_amount)&.to_f || 0
        status = params[:status] || params.dig(:order, :status) || 'pending'
        
        order = Order.new(
          customer_name: customer_name,
          total: total_amount,
          status: status
        )
        
        # Set a default user if not authenticated (for demo purposes)
        order.user = current_user if defined?(current_user) && current_user
        
        if order.save
          render json: {
            id: order.id,
            customer_name: order.customer_name,
            total_amount: order.total.to_f,
            status: order.status,
            created_at: order.created_at
          }, status: :created
        else
          render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def order_params
        params.require(:order).permit(:customer_name, :total_amount, :status).tap do |p|
          # Map total_amount to total for the model
          p[:total] = p.delete(:total_amount) if p[:total_amount]
        end
      end
    end
  end
end
