class FanoutTweetJob
  include Sidekiq::Job
   def perform(tweet_id, user_id)
    tweet = Tweet.find(tweet_id) 
    user  = User.find_by(id: user_id)
    recipients = user.followers.to_a << user

    recipients.each do |recipient|
      Turbo::StreamsChannel.broadcast_prepend_to(
        "timeline_#{recipient.id}",
        target: "tweets",
        partial: "tweets/tweet",
        locals: { tweet: tweet }
      )
      TimelineEntry.create!(
        user: recipient,
        tweet: tweet
      )
      Rails.cache.delete(
        "timeline:#{recipient.id}"
      )
    end
  end
end