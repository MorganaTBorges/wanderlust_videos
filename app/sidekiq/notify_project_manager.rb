class NotifyProjectManager
  include Sidekiq::Job

  def perform(project_manager_id, message)
    project_manager = User.find(project_manager_id)

    ProjectManagerMailer.notify(project_manager, message).deliver_later
  end
end
