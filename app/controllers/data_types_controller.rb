class DataTypesController < ApplicationController
  before_action :set_data_type, only: %i[ show edit update destroy ]

  # GET /data_types or /data_types.json
  def index
    @data_types = DataType.all
  end

  # GET /data_types/1 or /data_types/1.json
  def show
  end

  # GET /data_types/new
  def new
    @data_type = DataType.new
  end

  # GET /data_types/1/edit
  def edit
  end

  # POST /data_types or /data_types.json
  def create
    @data_type = DataType.new(data_type_params)

    respond_to do |format|
      if @data_type.save
        format.html { redirect_to @data_type, notice: "Data type was successfully created." }
        format.json { render :show, status: :created, location: @data_type }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @data_type.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /data_types/1 or /data_types/1.json
  def update
    respond_to do |format|
      if @data_type.update(data_type_params)
        format.html { redirect_to @data_type, notice: "Data type was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @data_type }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @data_type.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /data_types/1 or /data_types/1.json
  def destroy
    @data_type.destroy!

    respond_to do |format|
      format.html { redirect_to data_types_path, notice: "Data type was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_data_type
      @data_type = DataType.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def data_type_params
      params.expect(data_type: [ :name ])
    end
end
