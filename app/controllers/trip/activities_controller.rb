class Trip
  class ActivitiesController < ApplicationController
    def create
      leg = Trip::Leg.find(params[:leg_id])
      leg.activities.create!(activity_params)

      redirect_to trip_leg_path(leg.trip, leg)
    end

    private

    def activity_params
      params.require(:trip_activity).permit(:name, :description, :start, :end)
    end
  end
end
