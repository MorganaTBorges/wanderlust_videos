module Projects
  class Create
    include Interactor

    def call
      default_pm = User.default_project_manager
      client = User.find_by(role: 'client') # context.current_user

      project = Project.new(
        context.project_params.except(:video_type_ids).merge(
          project_manager: default_pm,
          client: client,
          status: :in_progress
        )
      )

      if project.save
        video_type_ids = context.project_params[:video_type_ids] || []
        video_type_ids.each do |video_type_id|
          project.orders.create!(video_type_id: video_type_id)
        end

        context.project = project
      else
        context.fail!(error: project.errors.full_messages.to_sentence)
      end
    end
  end
end
