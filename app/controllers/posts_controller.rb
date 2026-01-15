class PostsController < ApplicationController
  before_action :require_login, only: %i[new create edit update destroy]
  before_action :set_post, only: %i[show edit update destroy]
  before_action :require_owner, only: %i[edit update destroy]

  def index
    @tag_name = params[:tag]
    @posts =
      if @tag_name.present?
        Post.joins(:tags).where(tags: { name: @tag_name }).distinct.order(created_at: :desc)
      else
        Post.order(created_at: :desc)
      end
  end

  def show
    @review = Review.new
    @reviews = @post.reviews.includes(:user).order(created_at: :desc)
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    @post.user = current_user

    tag_names = parse_tag_names(params[:post][:tag_names])

    if @post.save
      attach_tags(@post, tag_names)
      redirect_to @post, notice: "投稿を作成しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @tag_names = @post.tags.pluck(:name).join(", ")
  end

  def update
    tag_names = parse_tag_names(params[:post][:tag_names])

    if @post.update(post_params)
      attach_tags(@post, tag_names)
      redirect_to @post, notice: "投稿を更新しました。"
    else
      @tag_names = params[:post][:tag_names].to_s
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "投稿を削除しました。"
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :description, :pdf, :due_on, :difficulty, :status, :progress_percent)
  end


  def parse_tag_names(raw)
    return [] if raw.blank?
    raw.split(",").map(&:strip).reject(&:blank?).uniq
  end

  def attach_tags(post, tag_names)
    tags = tag_names.map { |name| Tag.find_or_create_by!(name: name) }
    post.tags = tags
  end

  def require_owner
    redirect_to @post, alert: "権限がありません。" unless @post.user_id == current_user.id
  end
end
