module Api
  module V1
    class CarsController < ApplicationController
      def index
        render json: Car.all
      end

      def show
        @car = Car.find(params[:id])
        render json: @car
      end
    end
  end
end
