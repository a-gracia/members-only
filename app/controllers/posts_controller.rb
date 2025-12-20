class PostsController < ApplicationController
  before_action :require_login, only: [ :new, :create ]
  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    @post.user_id = current_user.id
    if @post.save
      flash[:notice] = "Posted"
      redirect_to root_path
    else
      flash[:error] = "Error"
      render :edit, status: :unprocessable_entity
    end
  end

  def index
    @posts = Post.all
  end

  private
  def post_params
    params.expect(post: [ :body ])
  end

  def require_login
    unless user_signed_in?
      flash[:notice] = "User must be signed in!"
      redirect_to root_path
    end
  end
end
