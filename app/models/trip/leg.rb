# == Schema Information
#
# Table name: trip_legs
#
#  id                  :integer          not null, primary key
#  end_date            :date
#  lodging_description :text
#  name                :string
#  start_date          :date
#  travel_description  :text
#  travel_mode         :string
#  created_at          :datetime         not null
#  updated_at          :datetime         not null
#  trip_id             :integer          not null
#
# Indexes
#
#  index_trip_legs_on_trip_id  (trip_id)
#
class Trip
  class Leg < ApplicationRecord
    belongs_to :trip
    has_many :activities, foreign_key: :trip_leg_id

    enum :travel_mode, { flight: "flight", train: "train", car: "car" }

    validates :end_date, comparison: { greater_than: :start_date }
  end
end
