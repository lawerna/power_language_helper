class WordFamily < ApplicationRecord
  has_many :word_family_memberships, dependent: :destroy
  has_many :words, through: :word_family_memberships
end
