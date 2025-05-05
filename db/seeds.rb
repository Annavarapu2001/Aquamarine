# === USERS ===
users = User.create!([
  { username: "tmttplly", email: "tmttplly@gmail.com", password: "abc123" },
  { username: "nnvrapu1", email: "nnvrapu1@gmail.com", password: "abc123" },
  { username: "mjnnlgd1", email: "mjnnlgd1@gmail.com", password: "abc123" },
  { username: "mgoli", email: "mgoli@gmail.com", password: "abc123", admin: true } # Admin
])

users.each do |user_data|
  user = User.find_or_initialize_by(email: user_data[:email])
  unless user.persisted?
    user.assign_attributes(user_data)
    user.save!
    puts "✅ Created user: #{user.email}"
  else
    puts "⏩ Skipped existing user: #{user.email}"
  end
end
# === CARS ===
Car.create!([
  {
    make: "Tesla", model: "Model S", year: 2023, range: 405.0, ceiling: 0.0, payload: 900.0,
    price: 79999.99, images: "image_1.jpeg", fuel_type: "Electric", quantity: 5, user: users.first
  },
  {
    make: "Porsche", model: "Taycan", year: 2022, range: 300.5, ceiling: 0.0, payload: 650.0,
    price: 85000.00, images: "image_2.jpeg", fuel_type: "Electric", quantity: 3, user: users.first
  },
  {
    make: "Ford", model: "Mustang Mach-E", year: 2022, range: 312.0, ceiling: 0.0, payload: 500.0,
    price: 52999.00, images: "image_3.jpeg", fuel_type: "Electric", quantity: 6, user: users.first
  },
  {
    make: "Lucid", model: "Air Pure", year: 2023, range: 410.0, ceiling: 0.0, payload: 1000.0,
    price: 82000.00, images: "image_4.jpeg", fuel_type: "Electric", quantity: 2, user: users.first
  },
  {
    make: "Rivian", model: "R1T", year: 2023, range: 328.0, ceiling: 0.0, payload: 1400.0,
    price: 73000.00, images: "image_5.jpeg", fuel_type: "Electric", quantity: 4, user: users.first
  }
])
