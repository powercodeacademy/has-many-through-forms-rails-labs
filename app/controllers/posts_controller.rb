class PostsController < ApplicationController
  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post
    else
      render :new
    end
  end

  def show
    @post = Post.find(params[:id])
    @comment = Comment.new
    @comment.build_user
  end

  private

  def post_params
    params.require(:post).permit(
      :title,
      :content,
      category_ids: [],
      categories_attributes: [:name]
    )
  end
end