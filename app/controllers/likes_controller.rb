class LikesController < ApplicationController
  before_action :authenticate_user!
    def create
    like = current_user.likes.create(likeable_id: params[:likeable_id],likeable_type: params[:likeable_type])
    
    redirect_back(fallback_location: root_path)
  end

  def destroy
  
    


   like = Like.find_by(likeable_id: params[:likeable_id],likeable_type: params[:likeable_type], user_id: current_user.id)
    like.destroy
    redirect_back(fallback_location: root_path)
  end
 private

    def like_params
        params.require(:like).permit(:likeable_id, :likeable_type)
    end
   
end
