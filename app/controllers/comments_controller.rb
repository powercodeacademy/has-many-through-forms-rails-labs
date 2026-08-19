class CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.save
      redirect_to @post
  end

  def new
    @comment = Comment.new
  end

  private

  def comment_params
    params.require(:comment).permit(
      :content, 
      :user_id, 
      user_attributes: [:username])
  end
end
