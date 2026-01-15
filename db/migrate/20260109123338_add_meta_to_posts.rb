class AddMetaToPosts < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :due_on, :date
    add_column :posts, :difficulty, :integer, null: false, default: 2
    add_column :posts, :status, :integer, null: false, default: 0

    add_index :posts, :due_on
    add_index :posts, :difficulty
    add_index :posts, :status
  end
end
