class EntreprisesController < ApplicationController
  before_action :set_entreprise, only: %i[ show edit update destroy ]

  # GET /entreprises or /entreprises.json
  def index
    @entreprises = Entreprise.all
  end

  # GET /entreprises/1 or /entreprises/1.json
  def show
  end

  # GET /entreprises/new
  def new
    @entreprise = Entreprise.new
  end

  # GET /entreprises/1/edit
  def edit
  end

  # POST /entreprises or /entreprises.json
  def create
    @entreprise = Entreprise.new(entreprise_params)

    respond_to do |format|
      if @entreprise.save
        format.html { redirect_to @entreprise, notice: "Entreprise was successfully created." }
        format.json { render :show, status: :created, location: @entreprise }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @entreprise.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /entreprises/1 or /entreprises/1.json
  def update
    respond_to do |format|
      if @entreprise.update(entreprise_params)
        format.html { redirect_to @entreprise, notice: "Entreprise was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @entreprise }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @entreprise.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /entreprises/1 or /entreprises/1.json
  def destroy
    @entreprise.destroy!

    respond_to do |format|
      format.html { redirect_to entreprises_path, notice: "Entreprise was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_entreprise
      @entreprise = Entreprise.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def entreprise_params
      params.expect(entreprise: [ :name, :ville_id, :sector_id, :website ])
    end
end
