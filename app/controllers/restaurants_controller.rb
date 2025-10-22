# frozen_string_literal: true

class RestaurantsController < ApplicationController
  before_action :authorize_request, except: %i[index show]
  before_action :set_restaurant, only: %i[show update destroy]

  def index
    restaurants = Restaurant.includes(:owner).all
    render json: restaurants, each_serializer: RestaurantSerializer
  end

  def show
    render json: @restaurant, serializer: RestaurantSerializer
  end

  def create
    restaurant = current_user.restaurants.build(restaurant_params)
    if restaurant.save
      render json: restaurant, serializer: RestaurantSerializer, status: :created
    else
      render json: { errors: restaurant.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    return render json: { error: "Forbidden" }, status: :forbidden if @restaurant.owner_id != current_user.id

    if @restaurant.update(restaurant_params)
      render json: @restaurant, serializer: RestaurantSerializer
    else
      render json: { errors: @restaurant.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    return render json: { error: "Forbidden" }, status: :forbidden if @restaurant.owner_id != current_user.id

    @restaurant.destroy
    head :no_content
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
  end

  def restaurant_params
    params.require(:restaurant).permit(:name, :address)
  end
end
