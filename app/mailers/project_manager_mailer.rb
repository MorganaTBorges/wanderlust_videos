class ProjectManagerMailer < ApplicationMailer
  default from: 'no-reply@wanderlust.com'

  def notify(project_manager, message)
    @project_manager = project_manager
    @message = message

    mail(to: @project_manager.email, subject: "Update for your project") do |format|
      format.text { render plain: @message }
    end
  end
end
