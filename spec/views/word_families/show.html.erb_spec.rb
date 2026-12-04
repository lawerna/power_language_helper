require 'rails_helper'

RSpec.describe "word_families/show", type: :view do
  before(:each) do
    assign(:word_family, WordFamily.create!())
  end

  it "renders attributes in <p>" do
    render
  end
end
