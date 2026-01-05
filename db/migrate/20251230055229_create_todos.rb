class CreateTodos < ActiveRecord::Migration[8.0]
  def change
    create_table :todos do |t|
      t.string :user_id
      t.string :title
      t.boolean :completed

      t.timestamps
    end
  end
end
