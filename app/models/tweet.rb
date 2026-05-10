class Tweet < ApplicationRecord
  belongs_to :user
  after_create_commit :fanout_tweet

  private

  def fanout_tweet
    FanoutTweetJob.perform_async(id,user_id)
  end
end
