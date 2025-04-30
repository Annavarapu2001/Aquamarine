class Admin::CarsController < ApplicationController
    before_action :authenticate_admin!
    before_action :set_car, only: [:show, :edit, :update, :destroy, :update_quantity]
  
    def index
      @cars = Car.all
    end
  
    def new
      @car = Car.new
    end
  
    def create
      @car = Car.new(car_params)
      if @car.save
        redirect_to admin_cars_path, notice: 'Car added successfully.'
      else
        render :new
      end
    end
  
    def show
    end
  
    def edit
    end
  
    def update
      if @car.update(car_params)
        redirect_to admin_cars_path, notice: 'Car updated successfully.'
      else
        render :edit
      end
    end
  
    def destroy
      @car.destroy
      redirect_to admin_cars_path, notice: 'Car deleted successfully.'
    end
  
    def update_quantity
      if @car.update(quantity: params[:car][:quantity])
        redirect_to admin_cars_path, notice: 'Quantity updated successfully.'
      else
        render :edit
      end
    end
  
    private
  
    def set_car
      @car = Car.find(params[:id])
    end
  
    def car_params
      params.require(:car).permit(:make, :model, :year, :fuel_type, :price, :range, :ceiling, :payload, :images, :quantity)
    end
  end