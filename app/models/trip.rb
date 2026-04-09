# == Schema Information
#
# Table name: trips
#
#  id          :integer          not null, primary key
#  description :text
#  end_date    :date
#  name        :string
#  start_date  :date
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
class Trip < ApplicationRecord
  validates :end_date, comparison: { greater_than: :start_date }

  has_many :legs
end
