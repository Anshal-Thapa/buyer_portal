# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Clearing old data..."
Favourite.destroy_all
Property.destroy_all

puts "Seeding properties..."
properties = [
  {
    title: "Traditional Newari House",
    address: "Patan Durbar Square, Lalitpur",
    price: 35_000_000,
    bedrooms: 5, bathrooms: 2,
    description: "Beautifully restored brick house with traditional 'Tikijhya' windows and a central courtyard (Chowk)."
  },
  {
    title: "Bhaisepati Modern Bungalow",
    address: "Karyabinayak Marg, Bhaisepati",
    price: 65_000_000,
    bedrooms: 4, bathrooms: 4,
    description: "Luxury bungalow in a prime residential area with a private lawn and view of the Himalayas."
  },
  {
    title: "Thamel Boutique Studio",
    address: "Chaksibari Marg, Thamel",
    price: 8_500_000,
    bedrooms: 1, bathrooms: 1,
    description: "Compact, stylish studio perfect for expats or airbnb, right in the heart of the tourist hub."
  },
  {
    title: "Peaceful Jhamsikhel Apartment",
    address: "Arun Thapa Chowk, Jhamsikhel",
    price: 22_000_000,
    bedrooms: 3, bathrooms: 2,
    description: "Modern 3BHK apartment within walking distance to the best cafes and restaurants in 'Jhamel'."
  },
  {
    title: "Budhanilkantha Hillside Villa",
    address: "Deuba Chowk, Budhanilkantha",
    price: 48_000_000,
    bedrooms: 4, bathrooms: 3,
    description: "Elevated villa offering fresh air and a panoramic view of the Kathmandu Valley."
  },
  {
    title: "Pokhara Lakeside Retreat",
    address: "Sedi Bagar, Lakeside Pokhara",
    price: 28_000_000,
    bedrooms: 3, bathrooms: 2,
    description: "Holiday home with a stunning direct view of Fewa Lake and the Machhapuchhre range."
  },
  {
    title: "Baneshwor Executive Flat",
    address: "Shantinagar, New Baneshwor",
    price: 15_000_000,
    bedrooms: 2, bathrooms: 2,
    description: "Centrally located flat, ideal for professionals working near the Parliament or corporate offices."
  },
  {
    title: "Chobhar Eco-Cottage",
    address: "Chobhar Hill, Kirtipur",
    price: 12_000_000,
    bedrooms: 2, bathrooms: 1,
    description: "A rustic getaway on the edge of the valley, featuring stone masonry and solar heating."
  }
]

properties.each { |attrs| Property.create!(attrs) }
puts "Done — #{Property.count} properties seeded."
