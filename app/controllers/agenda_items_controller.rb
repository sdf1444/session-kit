class AgendaItemsController < ApplicationController
  before_action :set_check_in
  before_action :set_agenda_item, only: %i[edit update destroy move]

  def create
    @agenda_item = @check_in.agenda_items.new(agenda_item_params)
    if @agenda_item.save
      clear_ready_status
      redirect_to @check_in, notice: "Topic added to your agenda."
    else
      @agenda_items = @check_in.agenda_items.to_a.reject(&:new_record?)
      render "check_ins/show", status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @agenda_item.update(agenda_item_params)
      clear_ready_status
      redirect_to @check_in, notice: "Agenda topic updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @agenda_item.destroy!
    clear_ready_status
    redirect_to @check_in, notice: "Agenda topic removed."
  end

  def move
    direction = params[:direction]
    unless %w[up down].include?(direction)
      return redirect_to @check_in, alert: "Choose a valid reorder direction."
    end

    @check_in.with_lock do
      items = @check_in.agenda_items.to_a
      current_index = items.index(@agenda_item)
      target_index = direction == "up" ? current_index - 1 : current_index + 1
      if target_index.between?(0, items.length - 1)
        items[current_index], items[target_index] = items[target_index], items[current_index]
        items.each_with_index { |item, position| item.update_columns(position: items.length + position) }
        items.each_with_index { |item, position| item.update_columns(position: position) }
        clear_ready_status
      end
    end

    redirect_to @check_in
  end

  private

  def set_check_in
    @check_in = current_user.check_ins.find(params[:check_in_id])
  end

  def set_agenda_item
    @agenda_item = @check_in.agenda_items.find(params[:id])
  end

  def agenda_item_params
    params.require(:agenda_item).permit(:title)
  end

  def clear_ready_status
    @check_in.update!(agenda_ready_at: nil) if @check_in.agenda_ready_at?
  end
end
