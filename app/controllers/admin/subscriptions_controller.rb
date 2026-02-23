class Admin::SubscriptionsController < ApplicationController
  layout "admin"
  before_action :authenticate_user!
  before_action :ensure_admin!

  def index
    @users = User.all.order(created_at: :desc)
  end

  def cancel
    @user = User.find(params[:id])
    if @user.free!
      redirect_to admin_subscriptions_path, notice: "#{@user.email}님의 구독이 즉시 취소되었습니다."
    else
      redirect_to admin_subscriptions_path, alert: "구독 취소 처리에 실패했습니다."
    end
  end

  private

  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "관리자 권한이 필요합니다."
    end
  end
end
