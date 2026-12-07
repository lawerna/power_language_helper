class WordsController < ApplicationController
  before_action :set_word, only: %i[ show edit update destroy add_translation remove_translation ]

  # GET /words or /words.json
  def index
    @words = Word.all
  end

  # GET /words/1 or /words/1.json
  def show
  end

  # GET /words/new
  def new
    @word = Word.new
  end

  # GET /words/1/edit
  def edit
  end

  # POST /words or /words.json
  def create
    @word = Word.new(word_params)
    same_as = same_as_names

    saved = Word.transaction do
      @word.save!
      link_words(@word, same_as) if same_as.any?
      true
    rescue ActiveRecord::RecordInvalid
      raise ActiveRecord::Rollback
    end

    respond_to do |format|
      if saved
        format.html { redirect_to @word, notice: "Word was successfully created." }
        format.json { render :show, status: :created, location: @word }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @word.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /words/1 or /words/1.json
  def update
    respond_to do |format|
      if @word.update(word_params)
        format.html { redirect_to @word, notice: "Word was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @word }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @word.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /words/1 or /words/1.json
  def destroy
    @word.destroy!

    respond_to do |format|
      format.html { redirect_to words_path, notice: "Word was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # POST /words/1/add_translation
  def add_translation
    names = same_as_names
    if names.any?
      Word.transaction { link_words(@word, names) }
      redirect_to @word, notice: "Translation added."
    else
      redirect_to @word, notice: "Type a word first."
    end
  end

  # DELETE /words/1/remove_translation?translation_id=3
  def remove_translation
    other = Word.find(params[:translation_id])
    WordFamilyMembership.where(word: other, word_family_id: @word.word_family_ids).destroy_all
    redirect_to @word, notice: "#{other.name} is no longer connected to #{@word.name}.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_word
      @word = Word.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def word_params
      params.expect(word: [ :name ])
    end

    # Words typed in the "Same as" / "Add translation" fields, cleaned up
    def same_as_names
      Array(params[:same_as]).map { |n| n.to_s.strip }.reject(&:blank?).uniq
    end

    # Put `word` and all words named in `other_names` in the same family.
    # Reuses existing words, and the first family any of them is already in.
    def link_words(word, other_names)
      others = other_names.map { |name| Word.find_or_create_by!(name: name) }
      family = [ word, *others ].flat_map(&:word_families).first || WordFamily.create!

      [ word, *others ].each do |w|
        family.words << w unless family.words.include?(w)
      end
    end
end
