class CheckInsController < ApplicationController
  before_action :set_check_in, only: %i[show edit update destroy mark_ready print]

  def index
    @check_ins = current_user.check_ins.order(created_at: :desc)
  end

  def new
    @check_in = current_user.check_ins.new
  end

  def create
    @check_in = current_user.check_ins.new(check_in_params)
    if @check_in.save
      redirect_to @check_in, notice: "Check-in saved."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @agenda_item = AgendaItem.new(check_in: @check_in)
  end

  def edit
  end

  def update
    if @check_in.update(check_in_params)
      redirect_to @check_in, notice: "Your check-in has been updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @check_in.destroy!
    redirect_to check_ins_path, notice: "Check-in and its agenda were deleted."
  end

  def mark_ready
    if @check_in.mark_ready!
      redirect_to @check_in, notice: "Your agenda is marked ready."
    else
      redirect_to @check_in, alert: "Add at least one topic before marking your agenda ready."
    end
  end

  def print
    response.headers["Cache-Control"] = "no-store"
  end

  private

  def set_check_in
    @check_in = current_user.check_ins.find(params[:id])
  end

  def check_in_params
    params.require(:check_in).permit(:mood, :note, :matters_most)
  end
end
