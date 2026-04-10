FactoryBot.define do
  factory :property do
    agent
    title { "Modern Penthouse" }
    suburb { "Northside" }
    price { 500000.00 }
    beds { 2 }
    baths { 2 }
    property_type { :apartment }
    status { :active }
    internal_notes { "Confidential: Seller is motivated." }
  end
end
