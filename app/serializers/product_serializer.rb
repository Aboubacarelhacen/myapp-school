class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :price, :restaurant_id
end
