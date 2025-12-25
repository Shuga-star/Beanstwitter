class CommentsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_comment, only: [:destroy]


  def create
    @commentable = find_commentable
    @comment = @commentable.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      flash[:success] = "コメントしました"
    else
      flash[:alert] = "コメントできませんでした"
    end

    redirect_back(fallback_location: root_path)
  end

  def destroy
    if @comment.user == current_user
      @comment.destroy
      flash[:success] = "コメントを削除しました"
    else
      flash[:alert] = "削除する権限がありません"
    end

    redirect_back(fallback_location: root_path)
  end


  private

  def comment_params
    params.require(:comment).permit(:content)
  end

  def find_commentable
    params.each do |name, value|
      if name =~ /(.+)_id$/
        return $1.classify.constantize.find(value)
      end
    end
    nil
  end

  def set_comment
    @comment = Comment.find(params[:id])
  end
end