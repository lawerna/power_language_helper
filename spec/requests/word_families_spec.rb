require 'rails_helper'

RSpec.describe "/word_families", type: :request do
  # This should return the minimal set of attributes required to create a valid
  # WordFamily. As you add validations to WordFamily, be sure to
  # adjust the attributes here as well.
  let(:valid_attributes) {
    { description: "the animal" }
  }

  describe "GET /index" do
    it "renders a successful response" do
      WordFamily.create! valid_attributes
      get word_families_url
      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "renders a successful response" do
      word_family = WordFamily.create! valid_attributes
      get word_family_url(word_family)
      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "renders a successful response" do
      get new_word_family_url
      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    it "renders a successful response" do
      word_family = WordFamily.create! valid_attributes
      get edit_word_family_url(word_family)
      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new WordFamily" do
        expect {
          post word_families_url, params: { word_family: valid_attributes }
        }.to change(WordFamily, :count).by(1)
      end

      it "redirects to the created word_family" do
        post word_families_url, params: { word_family: valid_attributes }
        expect(response).to redirect_to(word_family_url(WordFamily.last))
      end

      it "creates a WordFamily without a description" do
        expect {
          post word_families_url, params: { word_family: { description: "" } }
        }.to change(WordFamily, :count).by(1)
      end
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      let(:new_attributes) {
        { description: "a pet" }
      }

      it "updates the requested word_family" do
        word_family = WordFamily.create! valid_attributes
        patch word_family_url(word_family), params: { word_family: new_attributes }
        word_family.reload
        expect(word_family.description).to eq("a pet")
      end

      it "redirects to the word_family" do
        word_family = WordFamily.create! valid_attributes
        patch word_family_url(word_family), params: { word_family: new_attributes }
        word_family.reload
        expect(response).to redirect_to(word_family_url(word_family))
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested word_family" do
      word_family = WordFamily.create! valid_attributes
      expect {
        delete word_family_url(word_family)
      }.to change(WordFamily, :count).by(-1)
    end

    it "redirects to the word_families list" do
      word_family = WordFamily.create! valid_attributes
      delete word_family_url(word_family)
      expect(response).to redirect_to(word_families_url)
    end
  end
end
