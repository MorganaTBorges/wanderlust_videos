module NotificationServices
  class SendNotifications
    include Interactor

    def send_apple_notification(user, notification, segment)
        ::Communications::PushSenders::Apple::SendSearchRecommendationNotification.call(user: user,
                                                                                        title: notification.title,
                                                                                        description: notification.description,
                                                                                        notification_id: notification.id,
                                                                                        segment_id: segment.id)
    end
  end
end
