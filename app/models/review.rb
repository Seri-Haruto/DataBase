class Review < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :user_id, uniqueness: { scope: :post_id }
end
