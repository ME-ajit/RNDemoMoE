//
//  NotificationService.swift
//  NotificationService
//
//  Created by Ajit Pandit on 22/07/25.
//

import UserNotifications
import MoEngageRichNotification
import MoEngageSDK

class NotificationService: UNNotificationServiceExtension {
    
    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?
    
    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        //print("Notification payload:", request.content.userInfo)
        if let _ = request.content.userInfo["moengage"]{
            MoEngageSDKRichNotification.setAppGroupID("group.AppReact.NSE")
            MoEngageSDKMessaging.sharedInstance.logNotificationReceived(withPayload: request.content.userInfo)
            MoEngageSDKRichNotification.handle(richNotificationRequest: request, withContentHandler: contentHandler)
        } else {
            
        }
    }
    
    override func serviceExtensionTimeWillExpire() {
        if let contentHandler = contentHandler, let bestAttemptContent =  bestAttemptContent {
            contentHandler(bestAttemptContent)
        }
    }
    
}
