class LiaisonoffrecvsController < ApplicationController
  before_action :set_liaisonoffrecv, only: %i[ show edit update destroy ]

  # GET /liaisonoffrecvs or /liaisonoffrecvs.json
  def index
    @liaisonoffrecvs = Liaisonoffrecv.all
  end

  # GET /liaisonoffrecvs/1 or /liaisonoffrecvs/1.json
  def show
  end

  # GET /liaisonoffrecvs/new
  def new
    @liaisonoffrecv = Liaisonoffrecv.new
  end

  # GET /liaisonoffrecvs/1/edit
  def edit
  end

  # POST /liaisonoffrecvs or /liaisonoffrecvs.json
  def create
    @liaisonoffrecv = Liaisonoffrecv.new(liaisonoffrecv_params)

    respond_to do |format|
      if @liaisonoffrecv.save
        format.html { redirect_to mescandidatures_joboffer_path(@liaisonoffrecv.joboffer), notice: "Liaisonoffrecv was successfully created." }
        format.json { render :show, status: :created, location: @liaisonoffrecv }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @liaisonoffrecv.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /liaisonoffrecvs/1 or /liaisonoffrecvs/1.json
  def update
    respond_to do |format|
      if @liaisonoffrecv.update(liaisonoffrecv_params)
        format.html { redirect_to mescandidatures_joboffer_path(@liaisonoffrecv.joboffer), notice: "Liaisonoffrecv was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @liaisonoffrecv }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @liaisonoffrecv.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /liaisonoffrecvs/1 or /liaisonoffrecvs/1.json
  def destroy
    @liaisonoffrecv.destroy!

    respond_to do |format|
      format.html { redirect_to liaisonoffrecvs_path, notice: "Liaisonoffrecv was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_liaisonoffrecv
      @liaisonoffrecv = Liaisonoffrecv.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def liaisonoffrecv_params
      params.expect(liaisonoffrecv: [ :joboffer_id, :resume_id, :status, :requires_calendar_change, :applied_at ])
    end
end
