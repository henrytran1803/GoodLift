//
//  LaunchViewController.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 29/4/25.
//

import UIKit

class LaunchViewController: UIViewController {
    
    private let plate25 = UIImageView(image: UIImage(named: "25kg-upper"))
    private let plate20 = UIImageView(image: UIImage(named: "20kg-upper"))
    private let plate15 = UIImageView(image: UIImage(named: "15kg-upper"))
    private let plate10 = UIImageView(image: UIImage(named: "10kg-upper"))
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "GOODLIFT"
        label.font = UIFont.boldSystemFont(ofSize: 40)
        label.textAlignment = .center
        label.textColor = .label
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor.systemBackground
        
        [plate25, plate20, plate15, plate10, titleLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        setupLayout()
        startPlateAnimations()
    }
    
    private func setupLayout() {
        let plateSize: CGFloat = 90
        
        // Set vị trí từng bánh tạ nằm theo chiều ngang giữa màn hình
        NSLayoutConstraint.activate([
            plate25.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            plate25.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -130),
            plate25.widthAnchor.constraint(equalToConstant: plateSize),
            plate25.heightAnchor.constraint(equalToConstant: plateSize),
            
            plate20.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            plate20.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -40),
            plate20.widthAnchor.constraint(equalToConstant: plateSize),
            plate20.heightAnchor.constraint(equalToConstant: plateSize),
            
            plate15.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            plate15.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 40),
            plate15.widthAnchor.constraint(equalToConstant: plateSize),
            plate15.heightAnchor.constraint(equalToConstant: plateSize),
            
            plate10.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            plate10.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 130),
            plate10.widthAnchor.constraint(equalToConstant: plateSize),
            plate10.heightAnchor.constraint(equalToConstant: plateSize),
            
            titleLabel.topAnchor.constraint(equalTo: plate25.bottomAnchor, constant: 60),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        // Bánh tạ ban đầu:
        // - Xoay 90 độ
        // - Scale 80%
        // - Dịch lên trên một chút
        [plate25, plate20, plate15, plate10].forEach { plate in
            plate.transform = CGAffineTransform(translationX: 0, y: -100)
                .rotated(by: .pi / 2)
                .scaledBy(x: 0.9, y: 0.9)
        }
    }
    
    private func startPlateAnimations() {
        animatePlateBounce(plate25, delay: 0.0)
        animatePlateBounce(plate20, delay: 0.2)
        animatePlateBounce(plate15, delay: 0.4)
        animatePlateBounce(plate10, delay: 0.6)
    }
    
    private func animatePlateBounce(_ plate: UIImageView, delay: TimeInterval) {
        let downTransform = CGAffineTransform(translationX: 0, y: 20)
            .rotated(by: CGFloat(Double.pi / 36)) // 5 độ
            .scaledBy(x: 0.8, y: 0.8)

        let upTransform = CGAffineTransform(translationX: 0, y: -20)
            .rotated(by: CGFloat(-Double.pi / 36)) // -5 độ
            .scaledBy(x: 0.8, y: 0.8)

        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.bounceAnimation(for: plate, downTransform: downTransform, upTransform: upTransform)
        }
    }

    private func bounceAnimation(for plate: UIImageView, downTransform: CGAffineTransform, upTransform: CGAffineTransform) {
        UIView.animate(withDuration: 1.0, delay: 0, options: [.curveEaseInOut], animations: {
            plate.transform = downTransform
        }, completion: { _ in
            UIView.animate(withDuration: 1.0, delay: 0, options: [.curveEaseInOut], animations: {
                plate.transform = upTransform
            }, completion: { _ in
                // Gọi lại chính bounceAnimation để lặp vô hạn
                self.bounceAnimation(for: plate, downTransform: downTransform, upTransform: upTransform)
            })
        })
    }
}
