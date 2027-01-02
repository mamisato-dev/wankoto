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

ActiveRecord::Schema[7.2].define(version: 2027_01_02_052527) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "dog_members", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_dog_members_on_dog_id"
    t.index ["user_id", "dog_id"], name: "index_dog_members_on_user_id_and_dog_id", unique: true
    t.index ["user_id"], name: "index_dog_members_on_user_id"
  end

  create_table "dogs", force: :cascade do |t|
    t.string "name", null: false
    t.date "birthday"
    t.integer "sex"
    t.string "breed"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "food_records", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.bigint "food_id", null: false
    t.datetime "recorded_at", null: false
    t.decimal "amount", precision: 6, scale: 1, null: false
    t.decimal "leftover_amount", precision: 6, scale: 1, default: "0.0", null: false
    t.text "memo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_food_records_on_dog_id"
    t.index ["food_id"], name: "index_food_records_on_food_id"
    t.index ["user_id"], name: "index_food_records_on_user_id"
  end

  create_table "foods", force: :cascade do |t|
    t.bigint "dog_id", null: false
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id", "name"], name: "index_foods_on_dog_id_and_name", unique: true
    t.index ["dog_id"], name: "index_foods_on_dog_id"
  end

  create_table "invitations", force: :cascade do |t|
    t.string "invite_code", null: false
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.datetime "used_at"
    t.datetime "expires_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_invitations_on_dog_id"
    t.index ["invite_code"], name: "index_invitations_on_invite_code", unique: true
    t.index ["user_id"], name: "index_invitations_on_user_id"
  end

  create_table "toilet_records", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.datetime "recorded_at", null: false
    t.integer "kind", null: false
    t.integer "stool_condition"
    t.text "memo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_toilet_records_on_dog_id"
    t.index ["user_id"], name: "index_toilet_records_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "nickname", null: false
    t.string "email", null: false
    t.string "crypted_password"
    t.string "salt"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "walk_records", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.datetime "started_at", null: false
    t.datetime "ended_at"
    t.text "memo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_walk_records_on_dog_id"
    t.index ["user_id"], name: "index_walk_records_on_user_id"
  end

  create_table "weight_records", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "dog_id", null: false
    t.datetime "recorded_at", null: false
    t.decimal "weight", precision: 4, scale: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dog_id"], name: "index_weight_records_on_dog_id"
    t.index ["user_id"], name: "index_weight_records_on_user_id"
  end

  add_foreign_key "dog_members", "dogs"
  add_foreign_key "dog_members", "users"
  add_foreign_key "food_records", "dogs"
  add_foreign_key "food_records", "foods"
  add_foreign_key "food_records", "users"
  add_foreign_key "foods", "dogs"
  add_foreign_key "invitations", "dogs"
  add_foreign_key "invitations", "users"
  add_foreign_key "toilet_records", "dogs"
  add_foreign_key "toilet_records", "users"
  add_foreign_key "walk_records", "dogs"
  add_foreign_key "walk_records", "users"
  add_foreign_key "weight_records", "dogs"
  add_foreign_key "weight_records", "users"
end
