class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :configure_permitted_parameters, if: :devise_controller?
before_action :disable_turbo_for_devise
  protected
  def disable_turbo_for_devise
    request.format = :html
  end
  def after_sign_in_path_for(resource)
    tweets_path
  end
  def after_sign_out_path_for(resource_or_scope)
    root_path   # hello#index
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:email])
    devise_parameter_sanitizer.permit(:sign_in, keys: [:email])
    devise_parameter_sanitizer.permit(:account_update, keys: [:email])
  end
end
