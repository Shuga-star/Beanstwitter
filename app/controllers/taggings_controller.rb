class TaggingsController < ApplicationController
    def create
    taggable = find_taggable
    tag = Tag.find_or_create_by(name: params[:tag][:name])

    taggable.tags << tag

    redirect_back fallback_location: root_path
  end

  private

  def find_taggable
    params[:taggable_type].constantize.find(params[:taggable_id])
  end
end
