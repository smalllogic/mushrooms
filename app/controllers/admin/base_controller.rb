class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin!

  layout "admin"

  private

  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "您没有访问该页面的权限。"
    end
  end
end
