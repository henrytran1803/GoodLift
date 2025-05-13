//
//  CustomTabbar.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 10/5/25.
//

import UIKit

class CustomTabbar: UITabBarController {

    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */
    
    override func viewDidLoad() {
        setupTabBar()
    }
    private func setupTabBar() {
        let homeVC = HomeViewController()
        homeVC.tabBarItem = UITabBarItem(title: "Home",
                                         image: UIImage(systemName: "house"),
                                         selectedImage: UIImage(systemName: "house.fill"))

        let historyVC = HistoryViewController()
        historyVC.tabBarItem = UITabBarItem(title: "History",
                                            image: UIImage(systemName: "book.closed"),
                                            selectedImage: UIImage(systemName: "book.closed.fill"))
        let settingVC = SettingViewController()
        settingVC.tabBarItem = UITabBarItem(title: "Setting",
                                            image: UIImage(systemName: "gear"),
                                            selectedImage: UIImage(systemName: "gear"))
        viewControllers = [homeVC, historyVC, settingVC]
        
        tabBar.tintColor = .accent
        tabBar.unselectedItemTintColor = .lightGray


        if #available(iOS 15.0, *) {
            let appearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
            appearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterialDark)
            appearance.backgroundColor = UIColor(named: "background")?.withAlphaComponent(0.3) // Màu nền kết hợp blur mờ
            
            tabBar.standardAppearance = appearance
            tabBar.scrollEdgeAppearance = appearance
        } else {
            tabBar.isTranslucent = true
            tabBar.backgroundColor = UIColor(named: "background")?.withAlphaComponent(0.3)
        }


    }
}
