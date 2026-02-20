class TweetsController < ApplicationController
  before_action :set_tweet, only: [:edit, :show]
  before_action :move_to_index, except: [:index, :show]



  def index
    @tweets = Tweet.includes(:user).order("created_at DESC")
  end

  def new
    @tweet = Tweet.new
  end 

  def create
    Tweet.create(tweet_params)
    redirect_to '/'
  end

  def edit
  end

  def update
    tweet = Tweet.find(params[:id])
    tweet.update(tweet_params)
    redirect_to root_path
  end

  def show
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to root_path
  end


  private

  def tweet_params
    params.require(:tweet).permit(:text, :image).merge(user_id: current_user.id)
  end

  def set_tweet
    @tweet = Tweet.find(params[:id])
  end

  def move_to_index
    unless user_signed_in?
      redirect_to action: :index
    end
  end

end



#「tweet_path(tweet.id)」のid番号がデータベース上、3番目のものだった場合、
#「3」である「tweet.id」を真っ先に受け取るのはdestroyメソッド内の
#「params[:id]」である。
#
#
#updateとdeleteアクション内でインスタンス変数としてtweetに「＠」をつけなくてもいい理由は、
#それら二つのアクションによって行われる処理がいずれもデータベース上への反映のみだからである。
#つまり、ビューへの処理が何もないということ。むしろ、ビューはそれら二つのアクションによって改変された
#データベースから直接読み込んでブラウザ画面を映し出すので、わざわざ二つのアクションからビューファイルのほうへ
#処理したデータ情報をインスタンス変数を経由して送ることはしなくてもいいのだ。