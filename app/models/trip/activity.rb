# == Schema Information
#
# Table name: trip_activities
#
#  id          :integer          not null, primary key
#  description :text
#  end         :datetime
#  name        :string
#  start       :datetime
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  trip_leg_id :integer          not null
#
# Indexes
#
#  index_trip_activities_on_trip_leg_id  (trip_leg_id)
#
class Trip
  class Activity < ApplicationRecord
    belongs_to :trip_leg, class_name: "Trip::Leg"

    validates :end, comparison: { greater_than: :start }
  end
end
