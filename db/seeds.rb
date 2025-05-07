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
    make: "Tesla", model: "Model S", year: 2023, range: 405.0, ceiling: 30, payload: 900.0,
    price: 79999.99, images: "image_1.jpeg", fuel_type: "Electric", quantity: 5, user: users.first
  },
  {
    make: "Porsche", model: "Taycan", year: 2022, range: 300.5, ceiling: 47.8, payload: 650.0,
    price: 85000.00, images: "image_2.jpeg", fuel_type: "Electric", quantity: 3, user: users.first
  },
  {
    make: "Ford", model: "Mustang Mach-E", year: 2022, range: 312.0, ceiling: 22.4, payload: 500.0,
    price: 52999.00, images: "image_3.jpeg", fuel_type: "Electric", quantity: 6, user: users.first
  },
  {
    make: "Lucid", model: "Air Pure", year: 2023, range: 410.0, ceiling: 17.9, payload: 1000.0,
    price: 82000.00, images: "image_4.jpeg", fuel_type: "Electric", quantity: 2, user: users.first
  },
  {
    make: "Rivian", model: "R1T", year: 2023, range: 328.0, ceiling: 25.7, payload: 1400.0,
    price: 73000.00, images: "image_5.jpeg", fuel_type: "Electric", quantity: 4, user: users.first
  },
  {
    make: "AeroX", model: "Falcon X1", year: 2025, range: 520.0, ceiling: 35.0, payload: 850.0,
    price: 150000.00, images: "image (1).jpeg", fuel_type: "Electric", quantity: 3, user: users.first
  },
  {
    make: "SkyDrive", model: "SD-05", year: 2024, range: 150.0, ceiling: 10.0, payload: 400.0,
    price: 98000.00, images: "image (1).png", fuel_type: "Electric", quantity: 4, user: users.first
  },
  {
    make: "NeoFly", model: "UrbanJet", year: 2025, range: 380.0, ceiling: 28.0, payload: 750.0,
    price: 132000.00, images: "image (2).jpeg", fuel_type: "Electric", quantity: 5, user: users.first
  },
  {
    make: "VoloCar", model: "BladeRunner", year: 2026, range: 440.0, ceiling: 32.0, payload: 980.0,
    price: 162000.00, images: "image (2).png", fuel_type: "Hybrid", quantity: 2, user: users.first
  },
  {
    make: "HoverX", model: "QuadLift", year: 2025, range: 180.0, ceiling: 12.0, payload: 650.0,
    price: 115000.00, images: "image (3).png", fuel_type: "Electric", quantity: 4, user: users.first
  },
  {
    make: "AirCar", model: "Prototype 1", year: 2024, range: 310.0, ceiling: 18.0, payload: 560.0,
    price: 120000.00, images: "image (4).jpg", fuel_type: "Gasoline", quantity: 2, user: users.first
  },
  {
    make: "Aviato", model: "SkyCruze LX", year: 2026, range: 460.0, ceiling: 30.0, payload: 820.0,
    price: 148000.00, images: "image (5).jpg", fuel_type: "Hybrid", quantity: 2, user: users.first
  },
  {
    make: "SkyLux", model: "HaloJet", year: 2025, range: 480.0, ceiling: 38.0, payload: 870.0,
    price: 175000.00, images: "image (6).jpg", fuel_type: "Electric", quantity: 2, user: users.first
  },
  {
    make: "XenoDrive", model: "AeroFlash", year: 2025, range: 430.0, ceiling: 29.0, payload: 740.0,
    price: 143000.00, images: "image (6).webp", fuel_type: "Hybrid", quantity: 4, user: users.first
  },
  {
    make: "JetDrive", model: "GlidePro", year: 2023, range: 310.0, ceiling: 20.0, payload: 600.0,
    price: 97000.00, images: "image (7).jpeg", fuel_type: "Gasoline", quantity: 5, user: users.first
  },
  {
    make: "Flyon", model: "Cloudster", year: 2025, range: 370.0, ceiling: 26.0, payload: 780.0,
    price: 112000.00, images: "image (8).jpg", fuel_type: "Hybrid", quantity: 2, user: users.first
  },
  {
    make: "RetroFly", model: "Vintair", year: 1977, range: 220.0, ceiling: 12.0, payload: 500.0,
    price: 67000.00, images: "image (9).jpg", fuel_type: "Gasoline", quantity: 1, user: users.first
  },
  {
    make: "Volantix", model: "RotorX1", year: 2025, range: 450.0, ceiling: 32.0, payload: 780.0,
    price: 139000.00, images: "image (10).jpg", fuel_type: "Hybrid", quantity: 3, user: users.first
  },
  {
    make: "AirVision", model: "GlideAlpha", year: 2024, range: 415.0, ceiling: 28.0, payload: 730.0,
    price: 123000.00, images: "image (11).jpg", fuel_type: "Gasoline", quantity: 2, user: users.first
  },
  {
    make: "Nimbus Aero", model: "SkyPod", year: 2025, range: 470.0, ceiling: 35.0, payload: 820.0,
    price: 149000.00, images: "image (12).jpg", fuel_type: "Electric", quantity: 4, user: users.first
  },
  {
    make: "Stratos", model: "Falcon Z9", year: 2026, range: 520.0, ceiling: 40.0, payload: 880.0,
    price: 178000.00, images: "image (13).jpg", fuel_type: "Hybrid", quantity: 2, user: users.first
  },
  {
    make: "Mansory", model: "BlackVeloce", year: 2025, range: 500.0, ceiling: 33.0, payload: 950.0,
    price: 199999.00, images: "image (14).jpg", fuel_type: "Electric", quantity: 1, user: users.first
  }
])

