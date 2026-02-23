class Admin::DashboardsController < ApplicationController
  layout "admin"
  before_action :authenticate_user!
  before_action :ensure_admin!

  def show
    @total_users = User.count
    @basic_users = User.basic.count
    @pro_users = User.pro.count
    @total_revenue = (@basic_users * 100) + (@pro_users * 200)

    @recent_users = User.all.order(created_at: :desc).limit(5)
  end

  private

  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "관리자 권한이 필요합니다."
    end
  end
end
