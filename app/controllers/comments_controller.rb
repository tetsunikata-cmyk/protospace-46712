class CommentsController < ApplicationController
  before_action :authenticate_user!, only: :create

 def create
   @comment = Comment.new(comment_params)
    if @comment.save
      redirect_to prototype_path(@comment.prototype), notice: "コメントを投稿しました"
    else
      # 失敗時は詳細ページを再表示（render）※入力値を保持、エラーメッセージも出せる
      @prototype = @comment.prototype
      @comments  = @prototype.comments.includes(:user).order(created_at: :asc)
      render "prototypes/show", status: :unprocessable_entity
    end
 end
 
 private

  def comment_params
    params.require(:comment)
          .permit(:text)
          .merge(user_id: current_user.id, prototype_id: params[:comment][:prototype_id])
  end
end