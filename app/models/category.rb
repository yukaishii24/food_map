class Category < ActiveHash::Base
  self.data = [
    { id: 1, name: '---' },
    { id: 2, name: '和食' },
    { id: 3, name: '洋食・フレンチ・イタリアン' },
    { id: 4, name: '中華・アジア・エスニック' },
    { id: 5, name: 'ラーメン・麺類' },
    { id: 6, name: '焼肉・ホルモン' },
    { id: 7, name: '居酒屋・ダイニングバー' },
    { id: 8, name: 'カフェ・スイーツ' },
    { id: 9, name: 'パン・ベーカリー' },
    { id: 10, name: 'ファストフード・軽食' },
    { id: 11, name: 'その他' }
  ]

  include ActiveHash::Associations
  has_many :reviews
end