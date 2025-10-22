class RestaurantSerializer < ActiveModel::Serializer
  attributes :id, :name, :address, :owner_id
  belongs_to :owner, serializer: UserSerializer
end
