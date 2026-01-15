class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :post, null: false, foreign_key: true
      t.integer :rating, null: false
      t.text :body

      t.timestamps
    end

    add_index :reviews, [:user_id, :post_id], unique: true
  end
end
