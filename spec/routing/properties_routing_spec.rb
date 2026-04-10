require "rails_helper"

RSpec.describe PropertiesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/properties").to route_to("properties#index")
    end

    it "routes to #show" do
      expect(get: "/properties/1").to route_to("properties#show", id: "1")
    end
    
    it "routes root to #index" do
      expect(get: "/").to route_to("properties#index")
    end
  end
end
