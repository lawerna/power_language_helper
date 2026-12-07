class Word < ApplicationRecord
  has_many :word_family_memberships, dependent: :destroy
  has_many :word_families, through: :word_family_memberships

  # List very other word that shares at least one family with me
  def translations
    Word.joins(:word_family_memberships)
        .where(word_family_memberships: { word_family_id: word_family_ids })
        .where.not(id: id)
        .distinct
  end
end
