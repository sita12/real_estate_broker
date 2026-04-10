require 'rails_helper'

RSpec.describe Property, type: :model do
  describe "validations" do
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:suburb) }
    it { should validate_numericality_of(:price).is_greater_than_or_equal_to(0) }
    it { should validate_numericality_of(:beds).only_integer.is_greater_than_or_equal_to(0) }
  end

  describe "enums" do
    it "defines property_type enum" do
      expect(subject).to define_enum_for(:property_type).with_values([:house, :apartment, :townhouse, :studio])
    end
  end
end

