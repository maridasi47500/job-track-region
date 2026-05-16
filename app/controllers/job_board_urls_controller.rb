class JobBoardUrlsController < ApplicationController
  before_action :set_job_board_url, only: %i[ show edit update destroy ]

  # GET /job_board_urls or /job_board_urls.json
  def index
    @job_board_urls = JobBoardUrl.all
  end

  # GET /job_board_urls/1 or /job_board_urls/1.json
  def show
  end

  # GET /job_board_urls/new
  def new
    @job_board_url = JobBoardUrl.new(user: current_user)
  end

  # GET /job_board_urls/1/edit
  def edit
  end

  # POST /job_board_urls or /job_board_urls.json
  def create
    @job_board_url = JobBoardUrl.new(job_board_url_params)

    respond_to do |format|
      if @job_board_url.save
        format.html { redirect_to @job_board_url, notice: "Job board url was successfully created." }
        format.json { render :show, status: :created, location: @job_board_url }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @job_board_url.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /job_board_urls/1 or /job_board_urls/1.json
  def update
    respond_to do |format|
      if @job_board_url.update(job_board_url_params)
        format.html { redirect_to @job_board_url, notice: "Job board url was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @job_board_url }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @job_board_url.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /job_board_urls/1 or /job_board_urls/1.json
  def destroy
    @job_board_url.destroy!

    respond_to do |format|
      format.html { redirect_to job_board_urls_path, notice: "Job board url was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_job_board_url
      @job_board_url = JobBoardUrl.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def job_board_url_params
      params.expect(job_board_url: [ :region_id, :link, :user_id ])
    end
end
