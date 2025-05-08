class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    render plain: "User: #{@user.username}"
  end
end