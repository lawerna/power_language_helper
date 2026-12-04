require 'rails_helper'

RSpec.describe "word_families/edit", type: :view do
  let(:word_family) {
    WordFamily.create!()
  }

  before(:each) do
    assign(:word_family, word_family)
  end

  it "renders the edit word_family form" do
    render

    assert_select "form[action=?][method=?]", word_family_path(word_family), "post" do
    end
  end
end
