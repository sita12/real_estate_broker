require 'rails_helper'

RSpec.describe PropertyQuery do
  let!(:cheap_house) { create(:property, price: 100000, suburb: "Southside", beds: 1) }
  let!(:expensive_house) { create(:property, price: 900000, suburb: "Northside", beds: 4) }

  describe "#call" do
    it "filters by price_min" do
      params = { price_min: "500000" }
      results = PropertyQuery.new(params).call
      expect(results).to include(expensive_house)
      expect(results).not_to include(cheap_house)
    end

    it "filters by suburb case-insensitively" do
      params = { suburb: "north" }
      results = PropertyQuery.new(params).call
      expect(results).to include(expensive_house)
      expect(results.count).to eq(1)
    end

    it "filters by keyword in title" do
      params = { keyword: "Penthouse" }
      results = PropertyQuery.new(params).call
      expect(results).to include(expensive_house)
    end

    it "returns only active properties by default" do
      sold_property = create(:property, status: :sold)
      results = PropertyQuery.new({}).call
      expect(results).not_to include(sold_property)
    end
  end
end
