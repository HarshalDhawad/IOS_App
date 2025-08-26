//
//  ApiPageView.swift
//  UICollectionViewApp
//
//  Created by Harshal Dhawad on 22/08/25.
//

import UIKit

protocol ApiPageViewDelegate: NSObject {
    func presentNewViewController()
}

class ApiPageView: UIView {
    let stackView = UIStackView()
    let imageView = UIImageView()
    let primaryText = UILabel()
    let secondaryText = UILabel()
    let button = UIButton()
    weak var delegate: ApiPageViewDelegate?
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    func setupView() {

        stackView.axis = .horizontal
        stackView.spacing = 30
        
        let textStackView = UIStackView()
        textStackView.axis = .vertical
        textStackView.spacing = 5

        textStackView.addArrangedSubview(primaryText)
        textStackView.addArrangedSubview(secondaryText)
        
        imageView.layer.cornerRadius = imageView.frame.size.width/2
        
        button.setTitle("View", for: .normal)
        button.setTitleColor(.blue, for: .normal)
        button.addTarget(self, action: #selector(viewButtonClicked), for: .touchUpInside)
        primaryText.font = .boldSystemFont(ofSize: 20)
        secondaryText.font = .italicSystemFont(ofSize: 10)
        secondaryText.textColor = .black
        secondaryText.numberOfLines = 3
        
        stackView.addArrangedSubview(imageView)
        stackView.addArrangedSubview(textStackView)
        stackView.addArrangedSubview(button)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        
    }
    
    @objc func viewButtonClicked(sender: UIButton) {
        print("button tapped")
        primaryText.text = "Clicked"
        delegate?.presentNewViewController()
    }
}

