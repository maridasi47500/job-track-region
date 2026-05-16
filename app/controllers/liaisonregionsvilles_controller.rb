class LiaisonregionsvillesController < ApplicationController
  before_action :set_liaisonregionsville, only: %i[ show edit update destroy ]

  # GET /liaisonregionsvilles or /liaisonregionsvilles.json
  def index
    @liaisonregionsvilles = Liaisonregionsville.all
  end

  # GET /liaisonregionsvilles/1 or /liaisonregionsvilles/1.json
  def show
  end

  # GET /liaisonregionsvilles/new
  def new
    @liaisonregionsville = Liaisonregionsville.new
  end

  # GET /liaisonregionsvilles/1/edit
  def edit
  end

  # POST /liaisonregionsvilles or /liaisonregionsvilles.json
  def create
    @liaisonregionsville = Liaisonregionsville.new(liaisonregionsville_params)

    respond_to do |format|
      if @liaisonregionsville.save
        format.html { redirect_to @liaisonregionsville.region, notice: "Liaisonregionsville was successfully created." }
        format.json { render :show, status: :created, location: @liaisonregionsville }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @liaisonregionsville.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /liaisonregionsvilles/1 or /liaisonregionsvilles/1.json
  def update
    respond_to do |format|
      if @liaisonregionsville.update(liaisonregionsville_params)
        format.html { redirect_to @liaisonregionsville.region, notice: "Liaisonregionsville was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @liaisonregionsville }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @liaisonregionsville.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /liaisonregionsvilles/1 or /liaisonregionsvilles/1.json
  def destroy
    @liaisonregionsville.destroy!

    respond_to do |format|
      format.html { redirect_to liaisonregionsvilles_path, notice: "Liaisonregionsville was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_liaisonregionsville
      @liaisonregionsville = Liaisonregionsville.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def liaisonregionsville_params
      params.expect(liaisonregionsville: [ :region_id, :ville_id ])
    end
end
