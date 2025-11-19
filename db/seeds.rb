# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
Restaurant.create!(name: "Dishoom", address: "7 Boundary St, London E2 7JE", phone_number: 111222333, category: "french")
puts "Created #{Restaurant.name}"
Restaurant.create!(name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", phone_number: 222333444, category: "italian")
puts "Created #{Restaurant.name}"
Restaurant.create!(name: "Pippo's", address: "Weserstrasse High St, Berlin E3 3PQ", phone_number: 333444555, category: "italian")
puts "Created #{Restaurant.name}"
Restaurant.create!(name: "Calhm", address: "High St, Berlin F1 4PQ", phone_number: 444555666, category: "belgian")
puts "Created #{Restaurant.name}"
Restaurant.create!(name: "Wen Cheng", address: "High St, Berlin F1 4PQ", phone_number: 444555666, category: "chinese")
puts "Created #{Restaurant.name}"


# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."
