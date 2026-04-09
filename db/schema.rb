# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_09_011121) do
  create_table "trip_activities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.datetime "end"
    t.string "name"
    t.datetime "start"
    t.integer "trip_leg_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_leg_id"], name: "index_trip_activities_on_trip_leg_id"
  end

  create_table "trip_legs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date"
    t.text "lodging_description"
    t.string "name"
    t.date "start_date"
    t.text "travel_description"
    t.string "travel_mode"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_trip_legs_on_trip_id"
  end

  create_table "trips", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.date "end_date"
    t.string "name"
    t.date "start_date"
    t.datetime "updated_at", null: false
  end
end
