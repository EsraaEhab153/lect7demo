//
//  ThreadsViewController.swift
//  lect7demo
//
//  Created by Esraa Ehab on 11/05/2026.
//

import UIKit

class ThreadsViewController: UIViewController {
    
    @IBOutlet weak var imageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        DispatchQueue.global(qos: .background).async {
            let url = URL(string: "https://m.media-amazon.com/images/M/MV5BNWE4ODBjNDItYTE1MC00ODg1LTg5MzUtZDRkY2ZiZjQyYTgzXkEyXkFqcGdeQXVyMjMxOTE0ODA@._V1_Ratio0.6716_AL_.jpg")
            
            if let data = try? Data(contentsOf: url!){
                let image = UIImage(data: data)
                DispatchQueue.main.async {
                    self.imageView?.image = image
                }
            }
            
        }
        
        
        // Task2
        
        let concurrentQueue = DispatchQueue(label: "My Custom Queue", attributes: .concurrent)
        
        print("*** async ***")
        
        concurrentQueue.async {
            print("async task1 started")
            sleep(2)
            print("async task1 finished")
        }
        
        concurrentQueue.async {
            print("async task2 started")
            print("async task2 finished")
        }
        
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 3) {
            print("*** sync ***")
            
            concurrentQueue.sync {
                print("sync task1 started")
                sleep(2)
                print("sync task1 finished")
            }
            
            concurrentQueue.sync {
                print("sync task2 started")
                print("sync task2 finished")
            }
        }
        
        
        
        //task3
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 6) {
            print("*** operationQueue ***")
            
            let operationQueue = OperationQueue()
            
            let operation1 = BlockOperation {
                print("operation 1: download data started")
                sleep(2)
                print("operation 1: download data finished")
            }
            
            let operation2 = BlockOperation {
                print("operation 2: edit data started")
                print("operation 2: edit data finished")
            }
            
            let operation3 = BlockOperation {
                print("operation 3: display data to user")
            }
            
            operation2.addDependency(operation1)
            operation3.addDependency(operation2)
            
            operationQueue.addOperations([operation3, operation1, operation2], waitUntilFinished: false)
            
        }
    }
}
