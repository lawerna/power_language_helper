require 'rails_helper'

RSpec.describe Word, type: :model do
  let(:hund)  { Word.create!(name: "hund") }
  let(:dog)   { Word.create!(name: "dog") }
  let(:pies)  { Word.create!(name: "pies") }
  let(:zamek) { Word.create!(name: "zamek") }
  let(:castle) { Word.create!(name: "castle") }
  let(:zipper) { Word.create!(name: "zipper") }

  describe "#word_families" do
    it "can belong to several families (zamek = castle and zipper)" do
      castle_family = WordFamily.create!(words: [ zamek, castle ])
      zipper_family = WordFamily.create!(words: [ zamek, zipper ])

      expect(zamek.word_families).to contain_exactly(castle_family, zipper_family)
    end
  end

  describe "#translations" do
    it "returns the other words in the same family" do
      WordFamily.create!(words: [ hund, dog, pies ])

      expect(hund.translations).to contain_exactly(dog, pies)
    end

    it "returns words from every family the word belongs to, without duplicates" do
      WordFamily.create!(words: [ zamek, castle ])
      WordFamily.create!(words: [ zamek, zipper, castle ])

      expect(zamek.translations.to_a).to contain_exactly(castle, zipper)
    end

    it "is empty for a word in no family" do
      expect(hund.translations).to be_empty
    end
  end

  describe "deleting" do
    it "removes its memberships but keeps the family and the other words" do
      family = WordFamily.create!(words: [ hund, dog ])

      hund.destroy!

      expect(family.reload.words).to contain_exactly(dog)
      expect(WordFamilyMembership.where(word_id: hund.id)).to be_empty
    end
  end
end
