# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

p "Cleaning flats..."
Flat.destroy_all
p "Flats cleaned."

p "Creating flats..."
5.times do |flat|
  Flat.create!(
    name: Faker::Company.name,
    address: Faker::Address.street_address,
    description: Faker::Lorem.paragraph,
    price_per_night: Faker::Number.between(from: 50, to: 1999),
    number_of_guests: Faker::Number.between(from: 1, to: 10),
    image_url: "https://picsum.photos/400/300?random=#{rand(1000)}"
  )
end
p "#{Flat.count} flats created!"