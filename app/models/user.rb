class User < ApplicationRecord
  has_many :projects

  enum :role, { client: 0, project_manager: 1 }

  def self.default_project_manager
    User.where(role: :project_manager).first
  end
end
