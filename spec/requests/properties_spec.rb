require 'rails_helper'

RSpec.describe "Properties API", type: :request do
  let!(:property) { create(:property, internal_notes: "TOP SECRET") }

  describe "GET /properties.json" do
    it "returns a successful 200 response" do
      get properties_path, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.parsed_body['data']).not_to be_empty
    end
  end

  describe "GET /properties/:id.json" do
    context "as a normal user" do
      it "hides internal notes" do
        get property_path(property), as: :json
        expect(response.parsed_body).not_to have_key('internal_notes')
      end
    end

    context "as an admin" do
      it "shows internal notes" do
        get property_path(property), params: { admin: 'true' }, as: :json
        expect(response.parsed_body['internal_notes']).to eq("TOP SECRET")
      end
    end
  end
end
