//
//  LaunchViewController.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 29/4/25.
//

import UIKit

class LaunchViewController: UIViewController {
    
    private let plate25 = UIImageView(image: UIImage(named: "25kg"))
    private let plate20 = UIImageView(image: UIImage(named: "20kg"))
    private let plate15 = UIImageView(image: UIImage(named: "15kg"))
    private let plate10 = UIImageView(image: UIImage(named: "10kg"))
    private let plate5 = UIImageView(image: UIImage(named: "5kg"))
    private let plate2_5 = UIImageView(image: UIImage(named: "2.5kg"))
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "GOODLIFT"
        label.font = UIFont.boldSystemFont(ofSize: 36)
        label.textAlignment = .center
        label.textColor = .textPrimary
        label.alpha = 1 // luôn hiện
        return label
    }()
    
    private var plates: [UIImageView] = []
    private var hasSetupInitialTransform = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .background
        
        plates = [plate25, plate20, plate15, plate10, plate5, plate2_5]
        plates.forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.contentMode = .scaleAspectFit
            view.addSubview($0)
        }
        view.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        setupInitialLayout()
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                self.goToTabBar()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if !hasSetupInitialTransform {
            hasSetupInitialTransform = true
            startLoadingAnimation()
        }
    }
    
    private func setupInitialLayout() {
        let plateWidth: CGFloat = view.frame.width / 4
        let plateHeight: CGFloat = plateWidth * 1.25

        for plate in plates {
            let isSmallPlate = (plate == plate2_5)
            NSLayoutConstraint.activate([
                plate.widthAnchor.constraint(equalToConstant: isSmallPlate ? plateWidth / 2 : plateWidth),
                plate.heightAnchor.constraint(equalToConstant: isSmallPlate ? plateHeight / 2 : plateHeight),
                plate.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                plate.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
        }

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.centerYAnchor, constant: 150),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    private func startLoadingAnimation() {
        movePlatesOut(index: 0)
    }
    
    private func movePlatesOut(index: Int) {
        let reversedPlates = plates.reversed()
        
        guard index < reversedPlates.count else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.movePlatesIn(index: 0)
            }
            return
        }
        
        let plate = reversedPlates[reversedPlates.index(reversedPlates.startIndex, offsetBy: index)]
        
        UIView.animate(withDuration: 0.4, delay: 0, options: [.curveEaseIn], animations: {
            plate.center = CGPoint(x: -200, y: self.view.center.y)
            plate.transform = CGAffineTransform(rotationAngle: -CGFloat.pi * 2)
        }, completion: { _ in
            plate.transform = .identity
            self.movePlatesOut(index: index + 1)
        })
    }
    private func goToTabBar() {
         let tabBarController = CustomTabbar()
         if let window = UIApplication.shared.windows.first {
             window.rootViewController = tabBarController
             window.makeKeyAndVisible()
         }
     }
    private func movePlatesIn(index: Int) {
        guard index < plates.count else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.startLoadingAnimation()
            }
            return
        }
        
        let plate = plates[index]
        
        // Reset plate nằm ở ngoài bên phải
        plate.center = CGPoint(x: self.view.frame.width + 200, y: self.view.center.y)
        
        UIView.animate(withDuration: 0.4, delay: 0, options: [.curveEaseOut], animations: {
            plate.center = self.view.center
            plate.transform = CGAffineTransform(rotationAngle: CGFloat.pi * 2)
        }, completion: { _ in
            plate.transform = .identity
            self.movePlatesIn(index: index + 1)
        })
    }
}
