class StimulusController < ApplicationController
  before_action :set_stimulu, only: %i[ show edit update destroy ]

  # GET /stimulus or /stimulus.json
  def index
    @stimulus = Stimulu.all
  end

  # GET /stimulus/1 or /stimulus/1.json
  def show
  end

  # GET /stimulus/new
  def new
    @stimulu = Stimulu.new
  end

  # GET /stimulus/1/edit
  def edit
  end

  # POST /stimulus or /stimulus.json
  def create
    @stimulu = Stimulu.new(stimulu_params)

    respond_to do |format|
      if @stimulu.save
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @stimulu.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /stimulus/1 or /stimulus/1.json
  def update
    respond_to do |format|
      if @stimulu.update(stimulu_params)
        format.html { redirect_to @stimulu, notice: "Stimulu was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @stimulu }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @stimulu.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /stimulus/1 or /stimulus/1.json
  def destroy
    @stimulu.destroy!

    respond_to do |format|
      format.html { redirect_to stimulus_path, notice: "Stimulu was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_stimulu
      @stimulu = Stimulu.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def stimulu_params
      params.expect(stimulu: [ :title, :description ])
    end
end
