class TimelineFetcher
  def initialize(user)
    @user = user
  end

  def call
    Rails.cache.fetch(cache_key, expires_in: 10.minutes) do
      TimelineEntry
        .includes(tweet: :user)
        .where(user: @user)
        .order(created_at: :desc)
        .to_a
    end
  end

  private

  def cache_key
    "timeline:#{@user.id}"
  end
end