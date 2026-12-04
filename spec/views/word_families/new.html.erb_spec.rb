require 'rails_helper'

RSpec.describe "word_families/new", type: :view do
  before(:each) do
    assign(:word_family, WordFamily.new())
  end

  it "renders new word_family form" do
    render

    assert_select "form[action=?][method=?]", word_families_path, "post" do
    end
  end
end
