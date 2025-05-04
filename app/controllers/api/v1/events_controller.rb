module Api
  module V1
    class EventsController < ApplicationController
      def index
        events = Event.approved.upcoming
        render json: events
      end

      def show
        event = Event.find(params[:id])
        render json: event
      end
    end
  end
end
