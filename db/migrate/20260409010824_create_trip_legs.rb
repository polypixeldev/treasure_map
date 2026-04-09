class CreateTripLegs < ActiveRecord::Migration[8.1]
  def change
    create_table :trip_legs do |t|
      t.belongs_to :trip, null: false

      t.string :name
      t.string :travel_mode
      t.text :travel_description
      t.text :lodging_description

      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
