class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :reviews, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :nickname, presence: true
  validates :password, format: { with: /\A(?=.*?[a-z])(?=.*?\d)[a-z\d]+\z/i }, allow_nil: true
  validates :first_name_kana , presence: true, format: { with: /\A[\p{Katakana}ー　]+\z/ }
  validates :last_name_kana , presence: true, format: { with: /\A[\p{Katakana}ー　]+\z/ }
end
