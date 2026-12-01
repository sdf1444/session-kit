class PagesController < ApplicationController
  skip_before_action :require_authentication, only: :home

  def home
    redirect_to check_ins_path if current_user
  end
end
