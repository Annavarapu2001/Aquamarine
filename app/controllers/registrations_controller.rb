class RegistrationsController < ApplicationController
    before_action :authenticate_user!
    before_action :load_resources, only: [:new, :create]
   
    def new
      @registration = Registration.new
    end
   
    def create
      @registration = current_user.registrations.build(registration_params)
      if @registration.save
        redirect_to events_path, notice: 'Car registered for event.'
      else
        render :new
      end
    end
   
    private
   
    def registration_params
      params.require(:registration).permit(:event_id, :car_id)
    end
   
    def load_resources
      @events = Event.approved.where("date >= ?", Date.today)
      @cars = current_user.cars
    end
  end
   