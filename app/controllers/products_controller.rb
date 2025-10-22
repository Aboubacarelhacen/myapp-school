# frozen_string_literal: true

class ProductsController < ApplicationController
  before_action :authorize_request, except: %i[index show]
  before_action :set_restaurant, only: %i[index create]
  before_action :set_product, only: %i[show update destroy]

  def index
    products = if params[:restaurant_id]
                 @restaurant.products
               else
                 Product.all
               end
    render json: products, each_serializer: ProductSerializer
  end

  def show
    render json: @product, serializer: ProductSerializer
  end

  def create
    return render json: { error: "Forbidden" }, status: :forbidden if @restaurant.owner_id != current_user.id

    product = @restaurant.products.build(product_params)
    if product.save
      render json: product, serializer: ProductSerializer, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    return render json: { error: "Forbidden" }, status: :forbidden unless @product.restaurant.owner_id == current_user.id

    if @product.update(product_params)
      render json: @product, serializer: ProductSerializer
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    return render json: { error: "Forbidden" }, status: :forbidden unless @product.restaurant.owner_id == current_user.id

    @product.destroy
    head :no_content
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id]) if params[:restaurant_id]
  end

  def set_product
    @product = Product.find(params[:id]) if params[:id]
  end

  def product_params
    params.require(:product).permit(:name, :description, :price)
  end
end
