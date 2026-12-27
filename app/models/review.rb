class Review < ApplicationRecord
  extend ActiveHash::Associations::ActiveRecordExtensions

  belongs_to :user
  belongs_to :restaurant
  belongs_to :category
  belongs_to :scene
  
  has_one_attached :image

  validates :title, presence: true, length: { maximum: 50 }
  validates :body, presence: true
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :visited_date, presence: true
  validates :category_id, numericality: { other_than: 1, message: "を選択してください" }
  validates :scene_id, numericality: { other_than: 1, message: "を選択してください" }
end