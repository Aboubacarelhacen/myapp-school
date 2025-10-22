# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Auth", type: :request do
  describe "POST /signup" do
    it "signs up a user and returns token" do
      payload = { user: { email: "new@example.com", name: "New User", password: "password", password_confirmation: "password" } }
      post "/signup", params: payload
      expect(response).to have_http_status(:created)
      expect(json["token"]).to be_present
      expect(json["user"]["email"]).to eq("new@example.com")
    end
  end

  describe "POST /login" do
    it "logs in a user and returns token" do
      user = User.create!(email: "login@example.com", name: "Log In", password: "password", password_confirmation: "password")
      post "/login", params: { email: "login@example.com", password: "password" }
      expect(response).to have_http_status(:ok)
      expect(json["token"]).to be_present
      expect(json["user"]["email"]).to eq(user.email)
    end
  end
end
