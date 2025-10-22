class TopController < ApplicationController
  def main
    redirect_to tweets_path
  end

  def login_form
  end

  def login
    user = User.find_by(uid: params[:uid])
    if user && user.authenticate(params[:pass])
      session[:login_uid] = user.uid
      redirect_to root_path, notice: "ログインしました"
    else
      flash[:alert] = "ログインに失敗しました"
      render :login_form
    end
  end

  def logout
    session.delete(:login_uid)
    redirect_to root_path, notice: "ログアウトしました"
  end
end
