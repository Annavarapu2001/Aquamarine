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
 
ActiveRecord::Schema[7.1].define(version: 2025_04_22_071843) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"
 
  create_table "cars", force: :cascade do |t|
    t.string "make"
    t.string "model"
    t.integer "year"
    t.float "range"
    t.float "ceiling"
    t.float "payload"
    t.float "price"
    t.text "images"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "fuel_type"
  end
 
  create_table "cart_items", force: :cascade do |t|
    t.bigint "cart_id", null: false
    t.bigint "car_id", null: false
    t.integer "quantity"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_cart_items_on_car_id"
    t.index ["cart_id"], name: "index_cart_items_on_cart_id"
  end
 
  create_table "carts", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_carts_on_user_id"
  end
 
  create_table "event_registrations", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "event_id", null: false
    t.bigint "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_event_registrations_on_car_id"
    t.index ["event_id"], name: "index_event_registrations_on_event_id"
    t.index ["user_id"], name: "index_event_registrations_on_user_id"
  end
 
  create_table "event_votes", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "event_id", null: false
    t.bigint "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_event_votes_on_car_id"
    t.index ["event_id"], name: "index_event_votes_on_event_id"
    t.index ["user_id"], name: "index_event_votes_on_user_id"
  end
 
  create_table "events", force: :cascade do |t|
    t.string "title"
    t.string "location"
    t.date "date"
    t.string "status"
    t.jsonb "photos", default: []
    t.jsonb "winners", default: []
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
 
  create_table "feedbacks", force: :cascade do |t|
    t.bigint "user_id"
    t.text "content"
    t.string "target_type"
    t.bigint "target_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["target_type", "target_id"], name: "index_feedbacks_on_target_type_and_target_id"
    t.index ["user_id"], name: "index_feedbacks_on_user_id"
  end
 
  create_table "orders", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.decimal "total_price"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "total_amount"
    t.string "card_name"
    t.string "card_number"
    t.string "cvv"
    t.string "expiry_date"
    t.string "shipping_address"
    t.string "payment_method"
    t.datetime "order_date"
    t.index ["user_id"], name: "index_orders_on_user_id"
  end
 
  create_table "payment_methods", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "method_type"
    t.string "cardNumber"
    t.string "expirationDate"
    t.string "cvv"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_payment_methods_on_user_id"
  end
 
  create_table "purchases", force: :cascade do |t|
    t.string "orderID"
    t.bigint "user_id", null: false
    t.bigint "car_id", null: false
    t.bigint "shipping_address_id", null: false
    t.bigint "payment_method_id", null: false
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_purchases_on_car_id"
    t.index ["payment_method_id"], name: "index_purchases_on_payment_method_id"
    t.index ["shipping_address_id"], name: "index_purchases_on_shipping_address_id"
    t.index ["user_id"], name: "index_purchases_on_user_id"
  end
 
  create_table "shipping_addresses", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "street"
    t.string "city"
    t.string "zipCode"
    t.string "country"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_shipping_addresses_on_user_id"
  end
 
  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "password"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at", precision: nil
    t.datetime "remember_created_at", precision: nil
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end
 
  create_table "wishlist_items", force: :cascade do |t|
    t.bigint "wishlist_id", null: false
    t.bigint "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_wishlist_items_on_car_id"
    t.index ["wishlist_id"], name: "index_wishlist_items_on_wishlist_id"
  end
 
  create_table "wishlists", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_wishlists_on_user_id"
  end
 
  add_foreign_key "cart_items", "cars"
  add_foreign_key "cart_items", "carts"
  add_foreign_key "carts", "users"
  add_foreign_key "event_registrations", "cars"
  add_foreign_key "event_registrations", "events"
  add_foreign_key "event_registrations", "users"
  add_foreign_key "event_votes", "cars"
  add_foreign_key "event_votes", "events"
  add_foreign_key "event_votes", "users"
  add_foreign_key "feedbacks", "users"
  add_foreign_key "orders", "users"
  add_foreign_key "payment_methods", "users"
  add_foreign_key "purchases", "cars"
  add_foreign_key "purchases", "payment_methods"
  add_foreign_key "purchases", "shipping_addresses"
  add_foreign_key "purchases", "users"
  add_foreign_key "shipping_addresses", "users"
  add_foreign_key "wishlist_items", "cars"
  add_foreign_key "wishlist_items", "wishlists"
  add_foreign_key "wishlists", "users"
end