class Scene < ActiveHash::Base
  self.data = [
    { id: 1, name: '---' },
    { id: 2, name: 'おひとりさま・ランチ' },
    { id: 3, name: '友人・同僚と' },
    { id: 4, name: 'デート・記念日' },
    { id: 5, name: '家族・子連れ' },
    { id: 6, name: '飲み会・宴会' },
    { id: 7, name: 'カフェ・作業・休憩' },
    { id: 8, name: 'テイクアウト・デリバリー' },
    { id: 9, name: 'その他' }
  ]

  include ActiveHash::Associations
  has_many :reviews
end