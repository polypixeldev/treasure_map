class TripsController < ApplicationController
  def index
    @trips = Trip.all
  end

  def create
    Trip.create!(trip_params)

    redirect_to root_path
  end

  def show
    @trip = Trip.find(params[:id])
  end

  private

  def trip_params
    params.require(:trip).permit(:name, :description, :start_date, :end_date)
  end
end
