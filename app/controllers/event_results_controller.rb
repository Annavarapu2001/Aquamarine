class EventResultsController < ApplicationController
  def index
    @events = Event.completed
    render :index
  end
end