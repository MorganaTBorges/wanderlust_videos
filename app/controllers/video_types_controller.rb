class VideoTypesController < ApplicationController
  def index
    @video_types = VideoType.all
    @project = Project.new
  end
end
