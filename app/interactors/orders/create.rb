module Orders
  class Create
    include Interactor
    include Interactor::Organizer

    organize Projects::Create,
             Notifications::NotifyProjectManager
  end
end
