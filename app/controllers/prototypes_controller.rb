class PrototypesController < ApplicationController
before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]
before_action :set_prototype, only: [:show, :edit, :update,  :destroy]
before_action :ensure_owner!, only: [:edit, :update, :destroy] 
  # トップページ（一覧）表示用
  def index
    @prototypes = Prototype
                    .includes(:user)                # 投稿者名のN+1回避
                    .with_attached_image            # 画像のN+1回避
                    .order(created_at: :desc)
  end

  def new
    @prototype = Prototype.new
  end

  def create
    @prototype =  current_user.prototypes.build(prototype_params)
    if @prototype.save
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @prototype = Prototype.find(params[:id])
    @comment   = Comment.new                                 
    @comments  = @prototype.comments.includes(:user).order(created_at: :asc)
  end

  def edit
  end

  def update
  if @prototype.update(prototype_params)
      redirect_to @prototype, notice: "更新しました"
  else
      flash.now[:alert] = "入力に不備があります"
      render :edit, status: :unprocessable_entity
  end
  end

  def destroy
    @prototype.destroy!
    redirect_to root_path, notice: "削除しました"
  end


  private

   def set_prototype
    @prototype = Prototype.find(params[:id])
   end

  def prototype_params
    params.require(:prototype)
          .permit(:title, :catch_copy, :concept, :image)
          .merge(user_id: current_user.id)
          .permit(:title, :catch_copy, :concept, :image) 
  end

  def ensure_owner!
  unless current_user.id == @prototype.user_id
    redirect_to root_path, alert: "権限がありません"
  end
  end
end
