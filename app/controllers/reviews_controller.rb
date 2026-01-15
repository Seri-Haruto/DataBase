class ReviewsController < ApplicationController
  before_action :require_login

  def create
    @post = Post.find(params[:post_id])
    @review = @post.reviews.new(review_params)
    @review.user = current_user

    if @review.save
      redirect_to post_path(@post), notice: "レビューを投稿しました。"
    else
      @reviews = @post.reviews.includes(:user).order(created_at: :desc)
      render "posts/show", status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review).permit(:rating, :body)
  end
end
