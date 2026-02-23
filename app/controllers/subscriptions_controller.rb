class SubscriptionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @plans = {
      free: { name: "Free", price: 0, features: [ "기본 기능 이용", "광고 포함" ] },
      basic: { name: "Basic", price: 100, features: [ "광고 제거", "우선 지원", "베이직 전용 기능" ] },
      pro: { name: "Pro", price: 200, features: [ "모든 기능 이용", "24/7 지원", "API 접근 권한", "데이터 분석" ] }
    }
  end

  def update
    plan_name = params[:id]
    if User.plans.keys.include?(plan_name)
      current_user.update(plan: plan_name)
      redirect_to subscriptions_path, notice: "#{plan_name.capitalize} 플랜으로 변경되었습니다."
    else
      redirect_to subscriptions_path, alert: "유효하지 않은 플랜입니다."
    end
  end
end
