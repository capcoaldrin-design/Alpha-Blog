class SessionsController < ApplicationController
    def new
    end

    def create
      user = User.find_by(email: params[:session][:email].downcase)
      # check if user exist and to authenticate the password
      if user && user.authenticate(params[:session][:password])
        session[:user_id] = user.id
        flash[:notice] = "Logged-in Successfully!"
        # redirect to the specific users' page
        redirect_to user
      else
        flash.now[:alert] = "There was something wrong with your login details !"
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      session[:user_id] = nil
      flash[:notice] = "You have now Logout to your account"
      redirect_to root_path
    end
end
