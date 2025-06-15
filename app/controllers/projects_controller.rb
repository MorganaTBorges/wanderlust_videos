class ProjectsController < ApplicationController
  def index
    @projects = Project.includes(:client).page(1).per(10) #current_user.projects
  end

  def show
    @project = Project.find(params[:id])
  end
end
