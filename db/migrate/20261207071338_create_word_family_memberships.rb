class CreateWordFamilyMemberships < ActiveRecord::Migration[8.1]
  def change
    create_table :word_family_memberships do |t|
      # "zamek is a member of the castle family"
      t.references :word,        null: false, foreign_key: { on_delete: :cascade }
      t.references :word_family, null: false, foreign_key: { on_delete: :cascade }
      t.timestamps
    end

    # A word can't be in the same family twice
    add_index :word_family_memberships, [ :word_id, :word_family_id ], unique: true
  end
end
