class Post < ApplicationRecord
  belongs_to :user

  has_one_attached :pdf

  has_many :reviews, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags

  # Rails 8.1: enum は enum :name, { ... }, prefix: true の形式が安定
  enum :difficulty, { easy: 0, normal: 1, hard: 2, expert: 3 }, prefix: true
  enum :status, { in_progress: 0, done: 1 }, prefix: true

  validates :title, presence: true
  validates :description, presence: true
  validates :difficulty, presence: true
  validates :status, presence: true
  validates :progress_percent,
          numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 100 },
          allow_nil: true

end
