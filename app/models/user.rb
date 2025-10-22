# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password

  has_many :restaurants, foreign_key: "owner_id", class_name: "Restaurant", inverse_of: :owner, dependent: :destroy
  has_many :orders, dependent: :destroy

  VALID_EMAIL_REGEX = /\A[^@\s]+@[^@\s]+\z/
  validates :email, presence: true, uniqueness: true, format: { with: VALID_EMAIL_REGEX }
  validates :name, presence: true
end
