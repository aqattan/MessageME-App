class SessionsController < ApplicationController
  include ActionsHelper
  before_action :logged_in_redirect, only: [:new, :create]

  def new
  end

  def create
    user = User.find_by(username: params[:session][:username])
    if user && user.authenticate(params[:session][:password])
      session[:user_id] = user.id
      create_message('Just logged in!')
      flash[:success] = "You have successfully logged in"
      redirect_to root_path
    else
      flash.now[:error] = "There was Something wrong with your login information"
      render 'new'
    end
  end

  def destroy
    create_message('Just logged out!')
    session[:user_id] = nil
    flash[:success] = "You have successfully logged out"
    redirect_to login_path
  end

  def new_signup
  end

  def signup
    user = User.new(user_params)
    if user.save
      session[:user_id] = user.id
      create_message('Just signed up!')
      flash[:success] = "You have successfully Signed up"
      redirect_to root_path
    else
      flash.now[:error] = user.errors.full_messages.last
      render 'new_signup'
    end
  end

  private

  def logged_in_redirect
    if logged_in?
      flash[:error] = "You are already logged in"
      redirect_to login_path
    end
  end

  def user_params
    params.require(:session).permit(:username, :password)
  end

  def create_message(body)
    message = Message.create(user: current_user, body: body)
    ActionCable.server.broadcast 'chatroom_channel', {message: message_render(message)}
  end

end
