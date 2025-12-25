class TvsController < ApplicationController
  before_action :authenticate_user!, except: [:index,:show]
  before_action :set_tv, only: [:edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

    def index
        @tvs = Tv.all
        if params[:tag_ids].present?
    @tvs = @tvs.joins(:tags)
                   .where(tags: { id: params[:tag_ids] })
                   .distinct
  end
    
    end

    def new
    @tv = Tv.new
  end

  def create
    tv = Tv.new(tv_params)
     tv.user_id = current_user.id
    if tv.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @tv = Tv.find(params[:id])
    @comments = @tv.comments
        @comment = Comment.new
  end

  def edit
    @tv = Tv.find(params[:id])
  end

  def update
    tv = Tv.find(params[:id])
    

    if tv.update(tv_params)
      redirect_to :action => "show", :id => tv.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    tv = Tv.find(params[:id])
    tv.destroy
    redirect_to action: :index
  end



def authorize_user!
  if @tv.nil? || @tv.user != current_user
    redirect_to tvs_path, alert: "権限がありません"
  end
end

  private

def set_tv
  @tv = Tv.find_by(id: params[:id])
end

  def tv_params
    params.require(:tv).permit(:title, :time, :line, :add, :image, tag_ids: [])
  end
 #ここまで
end
