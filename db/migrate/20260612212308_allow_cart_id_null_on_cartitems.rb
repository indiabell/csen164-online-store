class AllowCartIdNullOnCartitems < ActiveRecord::Migration[8.0]
  def change
    change_column_null :cartitems, :cart_id, true
  end
end