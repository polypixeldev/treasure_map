class Trip
  class LegsController < ApplicationController
    def create
      trip = Trip.find(params[:trip_id])
      trip.legs.create!(leg_params)

      redirect_to trip_path(trip)
    end

    def show
      @leg = Trip::Leg.find(params[:id])
    end

    private

    def leg_params
      params.require(:trip_leg).permit(:name, :start_date, :end_date, :lodging_description, :travel_mode, :travel_description)
    end
  end
end
