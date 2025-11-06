# frozen_string_literal: true

class Order < ApplicationRecord
  belongs_to :user, optional: true
  has_many :order_items, dependent: :destroy
  accepts_nested_attributes_for :order_items, allow_destroy: true

  STATUSES = %w[pending paid cancelled shipped].freeze

  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :total, numericality: { greater_than_or_equal_to: 0 }
  validates :customer_name, presence: true

  def recalculate_total!
    update!(total: order_items.sum("quantity * unit_price"))
  end
end
