class Admin::SystemLogsController < ApplicationController
  layout "admin"
  before_action :authenticate_user!
  before_action :ensure_admin!

  def index
    log_file = Rails.root.join("log", "#{Rails.env}.log")

    if File.exist?(log_file)
      begin
        # 최근 20000바이트를 읽어 마지막 200줄만 추출 (대용량 파일 대응)
        File.open(log_file, "r") do |f|
          file_size = f.size
          seek_offset = [ file_size, 20000 ].min
          f.seek(-seek_offset, File::SEEK_END)
          @logs = f.read.split("\n").last(200).join("\n")
        end
      rescue => e
        @logs = "Error reading log: #{e.message}"
      end
    else
      @logs = "Log file not found at #{log_file}"
    end
  end

  private

  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "관리자 권한이 필요합니다."
    end
  end
end
