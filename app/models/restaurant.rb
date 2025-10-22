# frozen_string_literal: true

class Restaurant < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :products, dependent: :destroy

  validates :name, :address, presence: true
end
