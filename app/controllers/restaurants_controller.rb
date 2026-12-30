class RestaurantsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @reviews = Review.includes(:user, :restaurant).order(created_at: :desc)
  end

  def new
    @restaurant_review = RestaurantReview.new
  end

  def create
    @restaurant_review = RestaurantReview.new(restaurant_review_params)
    if @restaurant_review.valid?
      @restaurant_review.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def restaurant_review_params
    params.require(:restaurant_review).permit(
      :name, :address, :website, :place_id, :latitude, :longitude,
      :title, :rating, :category_id, :scene_id, :visited_date, :image, :body
    ).merge(user_id: current_user.id)
  end
end