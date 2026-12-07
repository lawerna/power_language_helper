class WordFamilyMembership < ApplicationRecord
  belongs_to :word
  belongs_to :word_family

  validates :word_id, uniqueness: { scope: :word_family_id }
end
