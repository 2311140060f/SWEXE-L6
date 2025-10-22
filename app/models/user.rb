class User < ApplicationRecord
  has_secure_password

  has_many :tweets, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :like_tweets, through: :likes, source: :tweet

  validates :uid, presence: true, uniqueness: true

  def like_tweet(tweet)
    like_tweets << tweet unless liked_tweet?(tweet)
  end

  def unlike_tweet(tweet)
    likes.find_by(tweet_id: tweet.id)&.destroy
  end

  def liked_tweet?(tweet)
    like_tweets.include?(tweet)
  end
end
