class DashboardController < ApplicationController
  def index
    @job_applications = JobApplication.all.order(date_applied: :desc)
  end
end
