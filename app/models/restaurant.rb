class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy

  validates :place_id , presence: true , uniqueness: true
  validates :name     , presence: true
  validates :address  , presence: true
  validates :latitude , presence: true
  validates :longitude, presence: true
end
