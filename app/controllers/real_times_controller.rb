class RealTimesController < ApplicationController
  before_action :set_real_time, only: %i[ show edit update destroy ]

  # GET /real_times or /real_times.json
  def index
    @real_times = RealTime.order(created_at: :desc)
  end

  # GET /real_times/1 or /real_times/1.json
  def show
  end

  # GET /real_times/new
  def new
    @real_time = RealTime.new
  end

  # GET /real_times/1/edit
  def edit
  end

  # POST /real_times or /real_times.json
  def create
    @real_time = RealTime.new(real_time_params)

    respond_to do |format|
      if @real_time.save
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @real_time.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /real_times/1 or /real_times/1.json
  def update
    respond_to do |format|
      if @real_time.update(real_time_params)
        format.html { redirect_to @real_time, notice: "Real time was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @real_time }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @real_time.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /real_times/1 or /real_times/1.json
  def destroy
    @real_time.destroy!

    respond_to do |format|
      format.html { redirect_to real_times_path, notice: "Real time was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_real_time
      @real_time = RealTime.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def real_time_params
      params.expect(real_time: [ :message ])
    end
end
