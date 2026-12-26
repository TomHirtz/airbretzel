class InscriptionsController < ApplicationController
  before_action :set_inscription, only: %i[ show edit update destroy ]

  # GET /inscriptions or /inscriptions.json
  def index
    @inscriptions = Inscription.all
  end

  # GET /inscriptions/1 or /inscriptions/1.json
  def show
  end

  # GET /inscriptions/new
  def new
    @inscription = Inscription.new
  end

  # GET /inscriptions/1/edit
  def edit
  end

  # POST /inscriptions or /inscriptions.json
  def create
    @inscription = Inscription.new(inscription_params)

    respond_to do |format|
      if @inscription.save
        format.html { redirect_to root_path, notice: "Inscription enregistrée." }
        format.json { head :created }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @inscription.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /inscriptions/1 or /inscriptions/1.json
  def update
    respond_to do |format|
      if @inscription.update(inscription_params)
        format.html { redirect_to @inscription, notice: "Inscription was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @inscription }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @inscription.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /inscriptions/1 or /inscriptions/1.json
  def destroy
    @inscription.destroy!

    respond_to do |format|
      format.html { redirect_to inscriptions_path, notice: "Inscription was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_inscription
      @inscription = Inscription.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def inscription_params
      params.expect(inscription: [ :vid, :nom, :prenom, :email, :callsign, :password ])
    end
end
