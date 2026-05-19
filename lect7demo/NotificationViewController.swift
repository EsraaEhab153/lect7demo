//
//  NotificationViewController.swift
//  lect7demo
//
//  Created by Esraa Ehab on 13/05/2026.
//

import UIKit

class NotificationViewController: UIViewController, UNUserNotificationCenterDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        requestNotificationPermission()
        UNUserNotificationCenter.current().delegate = self
    }
    func requestNotificationPermission(){
        let permission = UNUserNotificationCenter.current()
        permission.requestAuthorization(options: [.alert,.badge,.sound]){isSuccess,error in
            if isSuccess{
                print("permission successeded")
            }
            else{
                print("permission failed")
            }
        }
    }

    @IBAction func tenSecTapped(_ sender: Any) {
        let content = UNMutableNotificationContent()
        content.title = "10 sec timeout!"
        content.body = "the 10 sec interval is timeout"
        content.sound = .default
        content.badge = NSNumber(value: 1)
        
        if let url = Bundle.main.url(forResource: "hand", withExtension: "png"){
            if let attachment = try? UNNotificationAttachment(identifier: "hand", url: url){
                content.attachments = [attachment]
            }
        }
        
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 10, repeats: false)
        
        let request = UNNotificationRequest(identifier: "10sec", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request){error in
            if let error = error {
                print("error adding 10 sec notification")
            }
        }
    }
    
     @IBAction func setReminderTapped(_ sender: Any) {
         let content = UNMutableNotificationContent()
         content.title = "Reminder!"
         content.body = "this is the reminder notification"
         content.sound = .default
         content.badge = NSNumber(value: 1)
         
         if let url = Bundle.main.url(forResource: "hand", withExtension: "png"){
             if let attachment = try? UNNotificationAttachment(identifier: "hand", url: url){
                 content.attachments = [attachment]
             }
         }
         
         let triggerDate = Date().addingTimeInterval(60)
         let dateComponent = Calendar.current.dateComponents([.year , .month,.day,.hour,.minute,.second], from: triggerDate)
         
         let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponent, repeats: false)
         
         let request = UNNotificationRequest(identifier: "reminder", content: content, trigger: trigger)
         UNUserNotificationCenter.current().add(request){error in
             if let error = error {
                 print("error adding reminder notification")
             }
         }
     }
    
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner,.sound,.badge])
    }
    
        func userNotificationCenter(_ center: UNUserNotificationCenter,
                                    didReceive response: UNNotificationResponse,
                                    withCompletionHandler completionHandler: @escaping () -> Void) {
            
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let nextVC = storyboard.instantiateViewController(identifier: "threadViewController") as? ThreadsViewController{
                self.present(nextVC, animated: true)
            }
            UIApplication.shared.applicationIconBadgeNumber = 0
            completionHandler()
        }
  
}
