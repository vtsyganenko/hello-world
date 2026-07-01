//
//  ViewController.swift
//  NSLayoutConstraintDemo
//
//  Created by Виталий Цыганенко on 01.07.2026.
//

import UIKit

class ViewController: UIViewController {

    private let myLabel: UILabel = {
        let label = UILabel()
        label.text = "Hello from the code!"
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .systemBlue
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .systemBackground
        
        setupHierarchy()
        setupConstraints()
    }
    
    private func setupHierarchy() {
        view.addSubview(myLabel)
    }

    private func setupConstraints() {
        let labelCenterX = NSLayoutConstraint(
            item: myLabel,
            attribute: .centerX,
            relatedBy: .equal,
            toItem: view,
            attribute: .centerX,
            multiplier: 1.0,
            constant: 0
        )
        
        let labelCenterY = NSLayoutConstraint(
            item: myLabel,
            attribute: .centerY,
            relatedBy: .equal,
            toItem: view,
            attribute: .centerY,
            multiplier: 1.0,
            constant: 0
        )
        
        NSLayoutConstraint.activate([labelCenterX, labelCenterY])
    }

}

