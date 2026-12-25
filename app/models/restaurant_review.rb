class RestaurantReview
  include ActiveModel::Model

  attr_accessor :user_id,:place_id, :name, :address, :latitude, :longitude, :website,:title, :body, :rating, :visited_date, :category_id, :scene_id, :image

  with_options presence: true do
    validates :user_id
    validates :place_id
    validates :name
    validates :address
    validates :latitude
    validates :longitude
    validates :title, length: { maximum: 50 }
    validates :body
    validates :rating, inclusion: { in: [1, 2, 3, 4, 5, "1", "2", "3", "4", "5"], message: "を選択してください" }
    validates :visited_date
  end

  validates :category_id, numericality: { other_than: 1, message: "を選択してください" }
  validates :scene_id, numericality: { other_than: 1, message: "を選択してください" }

  def save
    return false if invalid?

    ActiveRecord::Base.transaction do
      restaurant = Restaurant.find_or_initialize_by(place_id: place_id)
      restaurant.assign_attributes(
        name: name,
        address: address,
        latitude: latitude,
        longitude: longitude,
        website: website
      )
      restaurant.save!

      Review.create!(
        user_id: user_id,restaurant_id: restaurant.id,title: title,body: body,rating: rating,visited_date: visited_date,category_id: category_id,scene_id: scene_id,image: image)
    end

    true
  rescue ActiveRecord::RecordInvalid
    false
  end
end