class LikesController < ApplicationController
  before_action :require_login

  def create
    tweet = Tweet.find(params[:tweet_id])
    current_user.likes.create(tweet: tweet)
    redirect_to root_path
  end

  def destroy
    like = current_user.likes.find_by(tweet_id: params[:tweet_id])
    like&.destroy
    redirect_to root_path
  end

  private

  def require_login
    unless logged_in?
      redirect_to root_path, alert: "ログインしてください"
    end
  end
end
