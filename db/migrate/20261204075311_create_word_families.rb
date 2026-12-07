class CreateWordFamilies < ActiveRecord::Migration[8.1]
  def change
    create_table :word_families do |t|
      t.string :description # optional, e.g. "the animal" for hund and dog
      t.timestamps
    end
  end
end
