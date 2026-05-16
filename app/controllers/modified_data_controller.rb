class ModifiedDataController < ApplicationController
  before_action :set_modified_datum, only: %i[ show edit update destroy ]

  # GET /modified_data or /modified_data.json
  def index
    @modified_data = ModifiedDatum.all
  end

  # GET /modified_data/1 or /modified_data/1.json
  def show
  end

  # GET /modified_data/new
  def new
    @modified_datum = ModifiedDatum.new(user: current_user)
  end

  # GET /modified_data/1/edit
  def edit
  end

  # POST /modified_data or /modified_data.json
  def create
    @modified_datum = ModifiedDatum.new(modified_datum_params)

    respond_to do |format|
      if @modified_datum.save
        format.html { redirect_to @modified_datum, notice: "Modified datum was successfully created." }
        format.json { render :show, status: :created, location: @modified_datum }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @modified_datum.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /modified_data/1 or /modified_data/1.json
  def update
    respond_to do |format|
      if @modified_datum.update(modified_datum_params)
        format.html { redirect_to @modified_datum, notice: "Modified datum was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @modified_datum }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @modified_datum.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /modified_data/1 or /modified_data/1.json
  def destroy
    @modified_datum.destroy!

    respond_to do |format|
      format.html { redirect_to modified_data_path, notice: "Modified datum was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_modified_datum
      @modified_datum = ModifiedDatum.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def modified_datum_params
      params.expect(modified_datum: [ :user_id, :profile, :data_type_id, :valeur, :expires_at ])
    end
end
