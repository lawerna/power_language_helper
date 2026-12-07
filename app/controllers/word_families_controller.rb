class WordFamiliesController < ApplicationController
  before_action :set_word_family, only: %i[ show edit update destroy ]

  # GET /word_families or /word_families.json
  def index
    @word_families = WordFamily.all
  end

  # GET /word_families/1 or /word_families/1.json
  def show
  end

  # GET /word_families/new
  def new
    @word_family = WordFamily.new
  end

  # GET /word_families/1/edit
  def edit
  end

  # POST /word_families or /word_families.json
  def create
    @word_family = WordFamily.new(word_family_params)

    respond_to do |format|
      if @word_family.save
        format.html { redirect_to @word_family, notice: "Word family was successfully created." }
        format.json { render :show, status: :created, location: @word_family }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @word_family.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /word_families/1 or /word_families/1.json
  def update
    respond_to do |format|
      if @word_family.update(word_family_params)
        format.html { redirect_to @word_family, notice: "Word family was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @word_family }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @word_family.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /word_families/1 or /word_families/1.json
  def destroy
    @word_family.destroy!

    respond_to do |format|
      format.html { redirect_to word_families_path, notice: "Word family was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_word_family
      @word_family = WordFamily.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def word_family_params
      params.expect(word_family: [ :description ])
    end
end
