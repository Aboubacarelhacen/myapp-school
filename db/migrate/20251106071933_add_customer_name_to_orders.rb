class AddCustomerNameToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :customer_name, :string
  end
end
