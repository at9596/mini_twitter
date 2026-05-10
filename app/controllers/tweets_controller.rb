class TweetsController < ApplicationController
  before_action :authenticate_user!

  def create
   @tweet = current_user.tweets.create!(
      tweet_params
    )

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  private

  def tweet_params
    params.require(:tweet)
          .permit(:body)
  end
end
