app/controllers/cars_controller.rb
 
class CarsController < ApplicationController
  before_action :authenticate_user!
  def index
    @cars = Car.all
 
    # 🔎 Search
    if params[:query].present?
      @cars = @cars.where("make ILIKE ? OR model ILIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
    end
 
    # ✅ Dropdown Filters
    @cars = @cars.where(fuel_type: params[:fuel_type]) if params[:fuel_type].present?
    @cars = @cars.where(make: params[:make]) if params[:make].present?
    @cars = @cars.where(year: params[:year]) if params[:year].present?
 
    # ✅ Price Range
    @cars = @cars.where("price >= ?", params[:price_min]) if params[:price_min].present?
    @cars = @cars.where("price <= ?", params[:price_max]) if params[:price_max].present?
 
    # ✅ Ceiling Range
    @cars = @cars.where("ceiling >= ?", params[:ceiling_min]) if params[:ceiling_min].present?
    @cars = @cars.where("ceiling <= ?", params[:ceiling_max]) if params[:ceiling_max].present?
 
    # ✅ Payload Range
    @cars = @cars.where("payload >= ?", params[:payload_min]) if params[:payload_min].present?
    @cars = @cars.where("payload <= ?", params[:payload_max]) if params[:payload_max].present?
 
    # ✅ Sorting
    case params[:sort]
    when "price_asc"
      @cars = @cars.order(price: :asc)
    when "price_desc"
      @cars = @cars.order(price: :desc)
    when "year_desc"
      @cars = @cars.order(year: :desc)
    when "year_asc"
      @cars = @cars.order(year: :asc)
    end
  end
 
  def show
    @car = Car.includes(comments: :user).find(params[:id])
  end
end
 