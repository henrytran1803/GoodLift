//
//  AppDelegate.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 28/4/25.
//

import UIKit
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        self.window = UIWindow()
        let laucherVC = LaunchViewController()
        
        self.window?.rootViewController = laucherVC
        self.window?.makeKeyAndVisible()
        
        return true
    }


}

