module Notifications
  class NotifyProjectManager
    include Interactor

    def call
      project = context.project
      project_manager = project.project_manager
      message = "A new update is available for your project: #{project.name}"

      NotifyProjectManager.perform_async(project_manager.id, message)
    end
  end
end
