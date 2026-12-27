class RestaurantsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @restaurants = Restaurant.all
    @reviews = Review.includes(:user, :restaurant).order(created_at: :desc)
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    @reviews = @restaurant.reviews.includes(:user).with_attached_image.order(created_at: :desc)
  end

  def new
    @restaurant_review = RestaurantReview.new
  end

  def create
    @restaurant_review = RestaurantReview.new(restaurant_review_params)
    if @restaurant_review.save
      redirect_to root_path, notice: "お店とレビューを投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def restaurant_review_params
    params.require(:restaurant_review).permit(
      :place_id, :name, :address, :latitude, :longitude, :website,
      :title, :body, :rating, :visited_date, :category_id, :scene_id, :image
    ).merge(user_id: current_user.id)
  end
end