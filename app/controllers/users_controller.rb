class UsersController < ApplicationController
  def show
    user = User.find(params[:id])
    @nickname = user.nickname
    @tweets = user.tweets
  end
end


#「user = User.find(params[:id])」の「:id」はusersテーブルにあるユーザーIDのこと。
#投稿されたツイートの「投稿者【名前】」をクリックしたときに、usersコントローラーのshowメソッドが
#その当該のユーザーIDに紐づいた情報を引っ張ってきて、変数の「user」に入れてくれる。

#また、以下のようなコードにおいて、
#@nickname = user.nicknameでは、
#変数の「user」は、usersテーブルの「nickname」というカラムから直接ニックネーム情報を引っ張ってきて、「@nickname」に入れる。

#一方、
#@tweets = user.tweetsでは、
#変数「user」は、アソシエーションによって紐づけられたTweetモデルのtweetsテーブルのレコード情報を「@tweets」に入れている。


#その変数「user」が参照しに行くデータ「@tweets」の中身は、「tweets_controller.rb」ファイルのcreateアクションにて、
#新規投稿をHTTPメソッドによって投稿する際に呼び出された「tweet_params」メソッドが、
#usersテーブルにあるユーザーIDとtweetsテーブルのカラム「user_id」をmergeしたものである。






#########################################「current_userメソッド」を使っている場合############################################################

#「@nickname = current_user.nickname」と書くことで、URLのIDを見ずに、常に「今ログインしているユーザー」のニックネームを表示する。
#「@tweets = current_user.tweets」と書くことで、URLのIDを見ずに、常に「今ログインしているユーザー」のツイートを表示することができます。


#【「@nickname = User.find(params[:id]).nickname」というふうには書かない理由】
#「current_user」は、**「今ログインしているユーザー」**の情報を取得するヘルパーメソッドです。
#このコードは、URLのID（params[:id]）を全く見ていません。
#そのため、例えばログインしているあなたのIDが 1 だとして、ブラウザで /users/1 にアクセスしても、
#/users/5 にアクセスしても、/users/999 にアクセスしても、常にあなた自身のマイページが表示されます


#「@nickname = User.find(params[:id]).nickname」と書いてしまうと、URLのIDを見てしまうため、
#例えば /users/5 にアクセスした場合、IDが 5 のユーザーのニックネームを表示してしまいます。
#また、「@tweets = User.find(params[:id]).tweets」と書いてしまうと、URLのIDを見てしまうため、
#例えば /users/5 にアクセスした場合、IDが 5 のユーザーのツイートを表示してしまいます。


#「current_user.tweets」は、**「今ログインしているユーザーが投稿したツイート」**を取得するコードです。
#「current_user」は、**「今ログインしているユーザー」**の情報を取得するヘルパーメソッドです。

