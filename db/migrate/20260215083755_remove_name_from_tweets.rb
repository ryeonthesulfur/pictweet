class RemoveNameFromTweets < ActiveRecord::Migration[7.1]
  def change
    remove_column :tweets, :name, :string
  end
end


#「:name」だけでなく、「:tweets」や「:string」もある理由は、万が一、ロールバックしたくなったときに
#Railsがデータを復元する目印にできるようにするため。