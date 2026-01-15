class AddProgressToPosts < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :progress_percent, :integer
  end
end
