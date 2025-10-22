class OrderSerializer < ActiveModel::Serializer
  attributes :id, :user_id, :total, :status, :created_at, :updated_at
  has_many :order_items
end
