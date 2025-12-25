class OthersController < ApplicationController
    before_action :authenticate_user!, except: [:index,:show]
  before_action :set_other, only: [:edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

    def index
        @others = Other.all
         if params[:tag_ids].present?
    @others = @others.joins(:tags)
                   .where(tags: { id: params[:tag_ids] })
                   .distinct
  end
    
    end

    def new
    @other = Other.new
  end

  def create
    other = Other.new(other_params)
     other.user_id = current_user.id
    if other.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @other = Other.find(params[:id])
    @comments = @other.comments
        @comment = Comment.new
  end

  def edit
    @other = Other.find(params[:id])
  end

  def update
    other = Other.find(params[:id])
    

    if other.update(other_params)
      redirect_to :action => "show", :id => other.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    other = Other.find(params[:id])
    other.destroy
    redirect_to action: :index
  end



def authorize_user!
  if @other.nil? || @other.user != current_user
    redirect_to others_path, alert: "権限がありません"
  end
end

  private

def set_other
  @other = Other.find_by(id: params[:id])
end

  def other_params
    params.require(:other).permit(:title, :line, :add, :image, tag_ids: [])
  end
end
