class Project < ApplicationRecord
  belongs_to :client, class_name: "User"
  belongs_to :project_manager, class_name: "User"

  has_many :orders
  has_many :video_types, through: :orders

  enum :status, { in_progress: 0, completed: 1, cancelled: 2 }
end
