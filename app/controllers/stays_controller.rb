class StaysController < ApplicationController
  before_action :set_stay, only: %i[ show edit update destroy ]

  # GET /stays or /stays.json
  def index
    @stays = Stay.all
  end

  # GET /stays/1 or /stays/1.json
  def show
  end

  # GET /stays/new
  def new
    @stay = Stay.new(user: current_user)
  end

  # GET /stays/1/edit
  def edit
  end

  # POST /stays or /stays.json
  def create
    @stay = Stay.new(stay_params)

    respond_to do |format|
      if @stay.save
        format.html { redirect_to @stay, notice: "Stay was successfully created." }
        format.json { render :show, status: :created, location: @stay }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @stay.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /stays/1 or /stays/1.json
  def update
    respond_to do |format|
      if @stay.update(stay_params)
        format.html { redirect_to @stay, notice: "Stay was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @stay }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @stay.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /stays/1 or /stays/1.json
  def destroy
    @stay.destroy!

    respond_to do |format|
      format.html { redirect_to stays_path, notice: "Stay was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_stay
      @stay = Stay.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def stay_params
      params.expect(stay: [ :periode_id, :start_date, :end_date, :location, :user_id ])
    end
end
