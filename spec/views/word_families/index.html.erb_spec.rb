require 'rails_helper'

RSpec.describe "word_families/index", type: :view do
  before(:each) do
    assign(:word_families, [
      WordFamily.create!(),
      WordFamily.create!()
    ])
  end

  it "renders a list of word_families" do
    render
    cell_selector = 'div>p'
  end
end
