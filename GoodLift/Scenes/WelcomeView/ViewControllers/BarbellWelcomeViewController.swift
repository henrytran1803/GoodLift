//
//  BarbellWelcomeViewController.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 30/4/25.
//

import UIKit

class BarbellWelcomeViewController: UIViewController {
    
    private let viewModel = BarbellWelcomeViewModel()
    
    private let barbellWithPlate: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "barbell-with-plate"))
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 34, weight: .black)
        label.textColor = .textPrimary
        label.textAlignment = .center
        return label
    }()
    
    private let sloganLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.italicSystemFont(ofSize: 16)
        label.textColor = .textSecondary
        label.textAlignment = .center
        return label
    }()
    
    private let liftButton = PrimaryButtonView(title: "")
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .background
        
        setupViews()
        applyViewModel()
        animateBarbellLift()
    }
    
    private func setupViews() {
        [barbellWithPlate, titleLabel, sloganLabel, liftButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        NSLayoutConstraint.activate([
            // Ảnh thanh đòn — nằm cao
            barbellWithPlate.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            barbellWithPlate.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            barbellWithPlate.heightAnchor.constraint(equalToConstant: 240),
            barbellWithPlate.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.7),

            // Title "GOODLIFT" — đặt ở gần giữa
            titleLabel.topAnchor.constraint(equalTo: barbellWithPlate.bottomAnchor, constant: 40),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            // Slogan — lùi xuống, cách xa title hơn
            sloganLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            sloganLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            sloganLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            // Button
            liftButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            liftButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            liftButton.widthAnchor.constraint(equalToConstant: 200),
            liftButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        liftButton.onTap = { [weak self] in
            self?.didTapLift()
        }
    }
    private func animateBarbellLift() {
        let originalY = barbellWithPlate.center.y

        UIView.animate(withDuration: 1,
                       delay: 0,
                       options: [.curveEaseInOut],
                       animations: {
            self.barbellWithPlate.center.y = originalY
        }, completion: { _ in
            UIView.animate(withDuration: 1,
                           delay: 0.5,
                           options: [.curveEaseInOut],
                           animations: {
                self.barbellWithPlate.center.y = originalY
            })
        })
    }
    private func applyViewModel() {
        titleLabel.text = viewModel.title
        sloganLabel.text = viewModel.slogan
        liftButton.setTitle(viewModel.buttonTitle)
       }

    @objc private func didTapLift() {
        let vc = StartViewController() // Giả sử có controller tiếp theo
        navigationController?.pushViewController(vc, animated: true)
    }
}
