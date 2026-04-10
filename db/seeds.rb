# db/seeds.rb

puts "--- 🗑️  Cleaning Database ---"
Property.destroy_all
Agent.destroy_all

puts "--- 👤 Creating Agents ---"
agents = [
  { name: "Sarah Jenkins", email: "sarah.j@elitebroker.com" },
  { name: "Marcus Thorne", email: "marcus.t@elitebroker.com" },
  { name: "Elena Rodriguez", email: "elena.r@elitebroker.com" }
].map { |a| Agent.create!(a) }

puts "--- 🏠 Creating Property Listings ---"

suburbs = ["Northside", "West End", "Riverside", "Downtown", "South Heights", "Oak Ridge"]
types = [:house, :apartment, :townhouse, :studio] # Matching the enums in your model

# Specific high-quality examples to test search
Property.create!(
  agent: agents.sample,
  title: "Modern Minimalist Loft",
  description: "A stunning open-concept loft featuring floor-to-ceiling windows, polished concrete floors, and a private rooftop terrace. Perfect for urban professionals.",
  price: 850000.00,
  beds: 2,
  baths: 2,
  property_type: :apartment,
  suburb: "Downtown",
  status: :active,
  internal_notes: "Owner is flexible on closing date. Pin code for lockbox: 4492."
)

Property.create!(
  agent: agents.sample,
  title: "Victorian Family Estate",
  description: "Carefully restored 1920s Victorian home. Includes a chef's kitchen, wrap-around porch, and a lush backyard with a swimming pool.",
  price: 2450000.00,
  beds: 5,
  baths: 4,
  property_type: :house,
  suburb: "Riverside",
  status: :active,
  internal_notes: "Security alarm active. Do not show before 10 AM. Seller looking for $2.3M minimum."
)

Property.create!(
  agent: agents.sample,
  title: "Industrial Style Studio",
  description: "Compact and efficient living space in the heart of the arts district. High ceilings and exposed brickwork.",
  price: 425000.00,
  beds: 1,
  baths: 1,
  property_type: :studio,
  suburb: "West End",
  status: :active,
  internal_notes: "Great investment opportunity. Low HOA fees."
)

# Generate 40 more randomized realistic properties for pagination testing
40.times do |i|
  type = types.sample
  beds = (type == :studio ? 1 : rand(2..6))
  baths = rand(1..beds)
  
  # Logic to make prices somewhat realistic based on beds
  base_price = (beds * 200_000) + rand(50_000..500_000)

  Property.create!(
    agent: agents.sample,
    title: "#{['Luxury', 'Charming', 'Sleek', 'Classic', 'Cozy'].sample} #{type.to_s.capitalize} in #{suburbs.sample}",
    description: "This beautiful #{type} offers #{beds} spacious bedrooms and #{baths} modern bathrooms. Located in a prime neighborhood with easy access to transit and local amenities.",
    price: base_price,
    beds: beds,
    baths: baths,
    property_type: type,
    suburb: suburbs.sample,
    status: :active,
    internal_notes: "System ID: REF-#{rand(1000..9999)}. No issues reported in last inspection."
  )
end

puts "--- ✅ Seeding Complete ---"
puts "Created #{Agent.count} Agents"
puts "Created #{Property.count} Properties"
