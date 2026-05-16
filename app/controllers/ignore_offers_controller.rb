class IgnoreOffersController < ApplicationController
  before_action :set_ignore_offer, only: %i[ show edit update destroy ]

  # GET /ignore_offers or /ignore_offers.json
  def index
    @ignore_offers = IgnoreOffer.all
  end

  # GET /ignore_offers/1 or /ignore_offers/1.json
  def show
  end

  # GET /ignore_offers/new
  def new
    @ignore_offer = IgnoreOffer.new(user: current_user)
  end

  # GET /ignore_offers/1/edit
  def edit
  end

  # POST /ignore_offers or /ignore_offers.json
  def create
    @ignore_offer = IgnoreOffer.new(ignore_offer_params)

    respond_to do |format|
      if @ignore_offer.save
        format.html { redirect_to @ignore_offer, notice: "Ignore offer was successfully created." }
        format.json { render :show, status: :created, location: @ignore_offer }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @ignore_offer.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /ignore_offers/1 or /ignore_offers/1.json
  def update
    respond_to do |format|
      if @ignore_offer.update(ignore_offer_params)
        format.html { redirect_to @ignore_offer, notice: "Ignore offer was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @ignore_offer }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @ignore_offer.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /ignore_offers/1 or /ignore_offers/1.json
  def destroy
    @ignore_offer.destroy!

    respond_to do |format|
      format.html { redirect_to ignore_offers_path, notice: "Ignore offer was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ignore_offer
      @ignore_offer = IgnoreOffer.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def ignore_offer_params
      params.expect(ignore_offer: [ :user_id, :region_id, :ignore, :start_date, :end_date, :reason ])
    end
end
