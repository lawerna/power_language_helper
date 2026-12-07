require 'rails_helper'

RSpec.describe WordFamily, type: :model do
  let(:hund) { Word.create!(name: "hund") }
  let(:dog)  { Word.create!(name: "dog") }

  it "has many words through memberships" do
    family = WordFamily.create!(words: [ hund, dog ])

    expect(family.words).to contain_exactly(hund, dog)
  end

  it "does not allow the same word twice in one family" do
    family = WordFamily.create!(words: [ hund ])
    duplicate = WordFamilyMembership.new(word: hund, word_family: family)

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:word_id]).to include("has already been taken")
  end

  it "is blocked by the database too, even without the validation" do
    family = WordFamily.create!(words: [ hund ])

    expect {
      WordFamilyMembership.insert_all!([ { word_id: hund.id, word_family_id: family.id } ])
    }.to raise_error(ActiveRecord::RecordNotUnique)
  end

  describe "deleting" do
    it "keeps its words, only the links are removed" do
      family = WordFamily.create!(words: [ hund, dog ])

      family.destroy!

      expect(Word.where(id: [ hund.id, dog.id ]).count).to eq(2)
      expect(WordFamilyMembership.count).to eq(0)
    end
  end
end
