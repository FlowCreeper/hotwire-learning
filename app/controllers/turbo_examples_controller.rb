class TurboExamplesController < ApplicationController
  before_action :set_turbo_example, only: %i[ show edit update destroy ]

  # GET /turbo_examples or /turbo_examples.json
  def index
    @turbo_examples = TurboExample.all
  end

  # GET /turbo_examples/1 or /turbo_examples/1.json
  def show
  end

  # GET /turbo_examples/new
  def new
    @turbo_example = TurboExample.new
  end

  # GET /turbo_examples/1/edit
  def edit
  end

  # POST /turbo_examples or /turbo_examples.json
  def create
    @turbo_example = TurboExample.new(turbo_example_params)

    respond_to do |format|
      if @turbo_example.save
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @turbo_example.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /turbo_examples/1 or /turbo_examples/1.json
  def update
    respond_to do |format|
      if @turbo_example.update(turbo_example_params)
        format.html { redirect_to @turbo_example, notice: "Turbo example was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @turbo_example }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @turbo_example.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /turbo_examples/1 or /turbo_examples/1.json
  def destroy
    @turbo_example.destroy!

    respond_to do |format|
      format.html { redirect_to turbo_examples_path, notice: "Turbo example was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_turbo_example
      @turbo_example = TurboExample.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def turbo_example_params
      params.expect(turbo_example: [ :title ])
    end
end
