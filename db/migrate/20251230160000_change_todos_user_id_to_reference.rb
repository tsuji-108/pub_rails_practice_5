class ChangeTodosUserIdToReference < ActiveRecord::Migration[8.0]
  def change
    remove_column :todos, :user_id, :string
    add_reference :todos, :user, foreign_key: true, null: true
  end
end
