class HomeController < ApplicationController
  before_action :authenticate_user!

  def index
    @timeline = TimelineFetcher.new(current_user).call
  end
end