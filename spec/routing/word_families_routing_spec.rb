require "rails_helper"

RSpec.describe WordFamiliesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/word_families").to route_to("word_families#index")
    end

    it "routes to #new" do
      expect(get: "/word_families/new").to route_to("word_families#new")
    end

    it "routes to #show" do
      expect(get: "/word_families/1").to route_to("word_families#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/word_families/1/edit").to route_to("word_families#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/word_families").to route_to("word_families#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/word_families/1").to route_to("word_families#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/word_families/1").to route_to("word_families#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/word_families/1").to route_to("word_families#destroy", id: "1")
    end
  end
end
