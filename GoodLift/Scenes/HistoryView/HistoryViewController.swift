//
//  HistoryViewController.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 13/5/25.
//

import UIKit

class HistoryViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .background
        let label = UILabel()
        label.text = "History"
        label.textColor = .accent
        view.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false // Quan trọng ❗

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
