class AppsController < ApplicationController
    before_action :authenticate_user!, except: [:index,:show]
  before_action :set_app, only: [:edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

    def index
        @apps = App.all
        if params[:tag_ids].present?
    @apps = @apps.joins(:tags)
                   .where(tags: { id: params[:tag_ids] })
                   .distinct
  end
    
    end

    def new
    @app = App.new
  end

  def create
    app = App.new(app_params)
     app.user_id = current_user.id
    if app.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @app = App.find(params[:id])
    @comments = @app.comments
        @comment = Comment.new
  end

  def edit
    @app = App.find(params[:id])
  end

  def update
    app = App.find(params[:id])
    

    if app.update(app_params)
      redirect_to :action => "show", :id => app.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    app = App.find(params[:id])
    app.destroy
    redirect_to action: :index
  end



def authorize_user!
  if @app.nil? || @app.user != current_user
    redirect_to apps_path, alert: "権限がありません"
  end
end

  private

def set_app
  @app = App.find_by(id: params[:id])
end

  def app_params
    params.require(:app).permit(:title, :line, :add, :image, tag_ids: [])
  end
 #ここまで
end

