class CreateTripActivities < ActiveRecord::Migration[8.1]
  def change
    create_table :trip_activities do |t|
      t.belongs_to :trip_leg, null: false

      t.string :name
      t.text :description

      t.datetime :start
      t.datetime :end

      t.timestamps
    end
  end
end
