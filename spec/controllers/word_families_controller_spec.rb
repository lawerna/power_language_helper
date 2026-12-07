require 'rails_helper'

RSpec.describe WordFamiliesController, type: :controller do
  let(:valid_attributes) {
    { description: "the animal" }
  }

  let(:valid_session) { {} }

  describe "GET #index" do
    it "returns a success response" do
      WordFamily.create! valid_attributes
      get :index, params: {}, session: valid_session
      expect(response).to be_successful
    end
  end

  describe "GET #show" do
    it "returns a success response" do
      word_family = WordFamily.create! valid_attributes
      get :show, params: {id: word_family.to_param}, session: valid_session
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a success response" do
      get :new, params: {}, session: valid_session
      expect(response).to be_successful
    end
  end

  describe "GET #edit" do
    it "returns a success response" do
      word_family = WordFamily.create! valid_attributes
      get :edit, params: {id: word_family.to_param}, session: valid_session
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    context "with valid params" do
      it "creates a new WordFamily" do
        expect {
          post :create, params: {word_family: valid_attributes}, session: valid_session
        }.to change(WordFamily, :count).by(1)
      end

      it "redirects to the created word_family" do
        post :create, params: {word_family: valid_attributes}, session: valid_session
        expect(response).to redirect_to(WordFamily.last)
      end

      it "creates a WordFamily without a description" do
        expect {
          post :create, params: {word_family: { description: "" }}, session: valid_session
        }.to change(WordFamily, :count).by(1)
      end
    end
  end

  describe "PUT #update" do
    context "with valid params" do
      let(:new_attributes) {
        { description: "a pet" }
      }

      it "updates the requested word_family" do
        word_family = WordFamily.create! valid_attributes
        put :update, params: {id: word_family.to_param, word_family: new_attributes}, session: valid_session
        word_family.reload
        expect(word_family.description).to eq("a pet")
      end

      it "redirects to the word_family" do
        word_family = WordFamily.create! valid_attributes
        put :update, params: {id: word_family.to_param, word_family: new_attributes}, session: valid_session
        expect(response).to redirect_to(word_family)
      end
    end
  end

  describe "DELETE #destroy" do
    it "destroys the requested word_family" do
      word_family = WordFamily.create! valid_attributes
      expect {
        delete :destroy, params: {id: word_family.to_param}, session: valid_session
      }.to change(WordFamily, :count).by(-1)
    end

    it "redirects to the word_families list" do
      word_family = WordFamily.create! valid_attributes
      delete :destroy, params: {id: word_family.to_param}, session: valid_session
      expect(response).to redirect_to(word_families_url)
    end
  end

end
