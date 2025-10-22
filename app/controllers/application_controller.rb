# frozen_string_literal: true

class ApplicationController < ActionController::API
  before_action :set_default_format

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request

  attr_reader :current_user

  private

  def set_default_format
    request.format = :json
  end

  def authorize_request
    header = request.headers["Authorization"]
    token = header.split(" ").last if header.present?
    decoded = JsonWebToken.decode(token)
    @current_user = User.find(decoded[:user_id])
  rescue StandardError
    render json: { error: "Unauthorized" }, status: :unauthorized
  end

  def record_not_found(err)
    render json: { error: err.message }, status: :not_found
  end

  def bad_request(err)
    render json: { error: err.message }, status: :bad_request
  end
end
