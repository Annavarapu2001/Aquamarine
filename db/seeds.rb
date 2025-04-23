# frozen_string_literal: true

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.create!(
[
    { username: "tmttplly", email: "tmttplly@gmail.com", password: "abc123" },
    { username: "aannavarapa", email: "aannavarapa@gmail.com", password: "abc123" },
    { username: "mjnnlgd1", email: "mjnnlgd1@gmail.com", password: "abc123" },
    { username: "mgoli", email: "mgoli@gmail.com", password: "abc123" } # 🔐 Admin login
]
)
# === CARS ===
Car.create!(
[
  {
    make: "Tesla",
    model: "Model S",
    year: 2023,
    range: 405.0,
    ceiling: 0.0,
    payload: 900.0,
    price: 79999.99,
    images: "image_1.jpeg",
    fuel_type: "Electric"
  },
  {
    make: "Porsche",
    model: "Taycan",
    year: 2022,
    range: 300.5,
    ceiling: 0.0,
    payload: 650.0,
    price: 85000.00,
    images: "image_2.jpeg",
    fuel_type: "Electric"
  },
  {
    make: "Ford",
    model: "Mustang Mach-E",
    year: 2022,
    range: 312.0,
    ceiling: 0.0,
    payload: 500.0,
    price: 52999.00,
    images: "image_3.jpeg",
    fuel_type: "Electric"
  },
  {
    make: "Lucid",
    model: "Air Pure",
    year: 2023,
    range: 410.0,
    ceiling: 0.0,
    payload: 1000.0,
    price: 82000.00,
    images: "image_4.jpeg",
    fuel_type: "Electric"
  },
  {
    make: "Rivian",
    model: "R1T",
    year: 2023,
    range: 328.0,
    ceiling: 0.0,
    payload: 1400.0,
    price: 73000.00,
    images: "image_5.jpeg",
    fuel_type: "Electric"
  }
]
)