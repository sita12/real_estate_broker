require 'rails_helper'

RSpec.describe PropertyService do
  let(:service) { PropertyService.new({ price_min: 500000 }) }

  describe "#search" do
    it "returns an ActiveRecord relation" do
      expect(service.search).to be_a(ActiveRecord::Relation)
    end
  end

  describe "#find" do
    let(:property) { create(:property) }
    it "finds the property and includes agent" do
      result = service.find(property.id)
      expect(result).to eq(property)
      expect(result.association(:agent)).to be_loaded
    end
  end
end
