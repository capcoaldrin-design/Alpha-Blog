class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  # we put helper_method method to become available in views not just in controller
  # because if we put the method in helpers folder, it will be only available to use in views only not in controller
  helper_method :current_user, :logged_in?
  # when we place some method in application controller, it will become available to all of the controller file.
  def current_user
    # if we have current_user, it will return current_user instance variable if it has current_user already
    # if not, we will do a query of the user's table to find the user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def logged_in?
    # by using "!!", it will convert the method to a boolean.
    # then it will return true if there is current_user and false it it has not.
    !!current_user
  end

  def require_user
    if !logged_in?
      flash[:alert] = "You need to login to perform that action!!"
      redirect_to login_path
    end
  end
end
