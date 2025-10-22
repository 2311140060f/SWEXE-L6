class TweetsController < ApplicationController
  before_action :set_tweet, only: [:destroy]
  before_action :require_login, only: [:create, :destroy]

  def index
    @tweets = Tweet.includes(:user).order(created_at: :desc)
    @tweet = Tweet.new
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)
    if @tweet.save
      redirect_to root_path, notice: "ツイートしました"
    else
      @tweets = Tweet.includes(:user).order(created_at: :desc)
      flash.now[:alert] = @tweet.errors.full_messages.join(", ")
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    if @tweet.user == current_user
      @tweet.destroy
      redirect_to root_path, notice: "削除しました"
    else
      redirect_to root_path, alert: "削除権限がありません"
    end
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:message)
  end

  def require_login
    unless logged_in?
      redirect_to root_path, alert: "ログインしてください"
    end
  end
end
