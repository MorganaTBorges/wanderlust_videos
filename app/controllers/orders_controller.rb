class OrdersController < ApplicationController
  before_action :set_video_types, only: [:new, :create]

  def new
    @project = Project.new
  end

  def create
    result = Orders::Create.call(project_params: project_params)

    if result.success?
      redirect_to projects_path
    else
      @project = result.project || Project.new
        flash.now[:alert] = result.errors
      render :new
    end
  end

  private

  def set_video_types
    @video_types = VideoType.all
  end

  def project_params
    params.require(:project).permit(:name, :raw_footage_link, video_type_ids: [])
  end
end
