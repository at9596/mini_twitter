class FanoutTweetJob
  include Sidekiq::Job
   def perform(tweet_id)
    tweet = Tweet.find(tweet_id)

    tweet.user.followers.find_each do |follower|
      TimelineEntry.create!(
        user: follower,
        tweet: tweet
      )
      Rails.cache.delete(
        "timeline:#{follower.id}"
      )
    end
  end
end