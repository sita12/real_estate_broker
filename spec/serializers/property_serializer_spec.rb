require 'rails_helper'

RSpec.describe PropertySerializer do
  let(:agent)    { create(:agent, name: "Jane Smith") }
  let(:property) { create(:property, agent: agent, internal_notes: "Secret Key: 123", title: "Luxury Villa") }

  describe "#render" do
    context "when is_admin is false" do
      subject { described_class.new(property, is_admin: false).render }

      it "includes the property title" do
        expect(subject["title"]).to eq("Luxury Villa")
      end

      it "includes the agent name" do
        expect(subject[:agent]).to eq("Jane Smith")
      end

      it "strips out the internal_notes" do
        expect(subject).not_to have_key("internal_notes")
      end

      it "excludes updated_at" do
        expect(subject).not_to have_key("updated_at")
      end
    end

    context "when is_admin is true" do
      subject { described_class.new(property, is_admin: true).render }

      it "includes the internal_notes" do
        expect(subject["internal_notes"]).to eq("Secret Key: 123")
      end

      it "still includes the agent name" do
        expect(subject[:agent]).to eq("Jane Smith")
      end
    end
  end
end
