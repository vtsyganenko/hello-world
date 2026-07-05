//
//  ViewController.swift
//  NSLayoutConstraintDemo
//
//  Created by Виталий Цыганенко on 01.07.2026.
//

import UIKit

class ViewController: UIViewController {
    
    static let interactiveElementHeight: CGFloat = 44

    private let firstOperandLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "First operand:"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        return label
    }()

    private let firstOperandInput = {
        let input = UITextField()
        input.translatesAutoresizingMaskIntoConstraints = false
        input.font = UIFont.preferredFont(forTextStyle: .title2)
        input.borderStyle = .roundedRect
        return input
    }()
    
    private let operatorLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "+"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        label.textAlignment = .center
        return label
    }()
    
    private let secondOperandLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Second operand:"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        return label
    }()

    private let secondOperandInput = {
        let input = UITextField()
        input.translatesAutoresizingMaskIntoConstraints = false
        input.font = UIFont.preferredFont(forTextStyle: .title2)
        input.borderStyle = .roundedRect
        return input
    }()
    
    private let equalLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "="
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        label.textAlignment = .center
        return label
    }()
    
    private let resultLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "result"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        label.textAlignment = .right
        return label
    }()
    
    private let calcButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Calc", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.layer.cornerRadius = 8
        button.clipsToBounds = true
        return button
    }()
    
    private let cardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .green
        return view
    }()
    
    private let copyButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Copy to clipboard", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.layer.cornerRadius = 8
        button.clipsToBounds = true
        return button
    }()
    
    private let clearButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Clear result", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.layer.cornerRadius = 8
        button.clipsToBounds = true
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .systemBackground
        
        setupHierarchy()
        setupConstraints()
    }
    
    private func setupHierarchy() {
        view.addSubview(firstOperandLabel)
        view.addSubview(firstOperandInput)
        view.addSubview(operatorLabel)
        view.addSubview(secondOperandLabel)
        view.addSubview(secondOperandInput)
        view.addSubview(equalLabel)
        view.addSubview(resultLabel)
        view.addSubview(calcButton)
        
        cardView.addSubview(copyButton)
        cardView.addSubview(clearButton)
        view.addSubview(cardView)
    }

    //NSLayoutConstraint(
    // item: <#T##Any#>, attribute: <#T##NSLayoutConstraint.Attribute#>, relatedBy: <#T##NSLayoutConstraint.Relation#>,
    // toItem: <#T##Any?#>, attribute: <#T##NSLayoutConstraint.Attribute#>,
    // multiplier: <#T##CGFloat#>, constant: <#T##CGFloat#>)
    
    private func setupConstraints() {
        let firstOperandLabelLeading = NSLayoutConstraint(
            item: firstOperandLabel, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let firstOperandLabelY = NSLayoutConstraint(
            item: firstOperandLabel, attribute: .top, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .top, multiplier: 1.0, constant: 0)
        NSLayoutConstraint.activate([firstOperandLabelLeading, firstOperandLabelY])
        
        let firstOperandInputLeading = NSLayoutConstraint(
            item: firstOperandInput, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let firstOperandInputTrailing = NSLayoutConstraint(
            item: firstOperandInput, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let firstOperandInputY = NSLayoutConstraint(
            item: firstOperandInput, attribute: .top, relatedBy: .equal,
            toItem: firstOperandLabel, attribute: .bottom, multiplier: 1.0, constant: 10)
        let firstOperandInputHeight = NSLayoutConstraint(
            item: firstOperandInput, attribute: .height, relatedBy: .equal,
            toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: ViewController.interactiveElementHeight)
        NSLayoutConstraint.activate([firstOperandInputLeading, firstOperandInputTrailing,
                                     firstOperandInputY, firstOperandInputHeight])
        
        
        let operatorLabelLeading = NSLayoutConstraint(
            item: operatorLabel, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let operatorLabelTrailing = NSLayoutConstraint(
            item: operatorLabel, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let operatorLabelY = NSLayoutConstraint(
            item: operatorLabel, attribute: .top, relatedBy: .equal,
            toItem: firstOperandInput, attribute: .bottom, multiplier: 1.0, constant: 10)
        NSLayoutConstraint.activate([operatorLabelLeading, operatorLabelTrailing, operatorLabelY])
        
        
        let secondOperandLabelLeading = NSLayoutConstraint(
            item: secondOperandLabel, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let secondOperandLabelY = NSLayoutConstraint(
            item: secondOperandLabel, attribute: .top, relatedBy: .equal,
            toItem: operatorLabel, attribute: .bottom, multiplier: 1.0, constant: 10)
        NSLayoutConstraint.activate([secondOperandLabelLeading, secondOperandLabelY])
        
        let secondOperandInputLeading = NSLayoutConstraint(
            item: secondOperandInput, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let secondOperandInputTrailing = NSLayoutConstraint(
            item: secondOperandInput, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let secondOperandInputY = NSLayoutConstraint(
            item: secondOperandInput, attribute: .top, relatedBy: .equal,
            toItem: secondOperandLabel, attribute: .bottom, multiplier: 1.0, constant: 10)
        let secondOperandInputHeight = NSLayoutConstraint(
            item: secondOperandInput, attribute: .height, relatedBy: .equal,
            toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: ViewController.interactiveElementHeight)
        NSLayoutConstraint.activate([secondOperandInputLeading, secondOperandInputTrailing,
                                     secondOperandInputY, secondOperandInputHeight])
        
        
        let equalLabelLeading = NSLayoutConstraint(
            item: equalLabel, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let equalLabelTrailing = NSLayoutConstraint(
            item: equalLabel, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let equalLabelY = NSLayoutConstraint(
            item: equalLabel, attribute: .top, relatedBy: .equal,
            toItem: secondOperandInput, attribute: .bottom, multiplier: 1.0, constant: 10)
        NSLayoutConstraint.activate([equalLabelLeading, equalLabelTrailing, equalLabelY])
        
        
        let resultLabelLeading = NSLayoutConstraint(
            item: resultLabel, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let resultLabelTrailing = NSLayoutConstraint(
            item: resultLabel, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let resultLabelY = NSLayoutConstraint(
            item: resultLabel, attribute: .top, relatedBy: .equal,
            toItem: equalLabel, attribute: .bottom, multiplier: 1.0, constant: 10)
        NSLayoutConstraint.activate([resultLabelLeading, resultLabelTrailing, resultLabelY])
        
        
        let calcButtonLeading = NSLayoutConstraint(
            item: calcButton, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let calcButtonTrailing = NSLayoutConstraint(
            item: calcButton, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let calcButtonY = NSLayoutConstraint(
            item: calcButton, attribute: .bottom, relatedBy: .equal,
            toItem: cardView, attribute: .top, multiplier: 1.0, constant: -10)
        let calcButtonHeight = NSLayoutConstraint(
            item: calcButton, attribute: .height, relatedBy: .equal,
            toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: ViewController.interactiveElementHeight)
        NSLayoutConstraint.activate([calcButtonLeading, calcButtonTrailing,
                                     calcButtonY, calcButtonHeight])
        
        
        let cardViewLeading = NSLayoutConstraint(
            item: cardView, attribute: .leading, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .leading, multiplier: 1.0, constant: 20)
        let cardViewTrailing = NSLayoutConstraint(
            item: cardView, attribute: .trailing, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .trailing, multiplier: 1.0, constant: -20)
        let cardViewY = NSLayoutConstraint(
            item: cardView, attribute: .bottom, relatedBy: .equal,
            toItem: view.safeAreaLayoutGuide, attribute: .bottom, multiplier: 1.0, constant: -20)
        let cardViewHeight = NSLayoutConstraint(
            item: cardView, attribute: .height, relatedBy: .equal,
            toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: ViewController.interactiveElementHeight)
        NSLayoutConstraint.activate([cardViewLeading, cardViewTrailing, cardViewY, cardViewHeight])
        
        
        // layout in the card view:
        
        let copyButtonLeading = NSLayoutConstraint(
            item: copyButton, attribute: .leading, relatedBy: .equal,
            toItem: cardView, attribute: .leading, multiplier: 1.0, constant: 0)
        let copyButtonHeight = NSLayoutConstraint(
            item: copyButton, attribute: .height, relatedBy: .equal,
            toItem: cardView, attribute: .height, multiplier: 1.0, constant: 0)
        NSLayoutConstraint.activate([copyButtonLeading, copyButtonHeight])
        
        let clearButtonLeading = NSLayoutConstraint(
            item: clearButton, attribute: .leading, relatedBy: .equal,
            toItem: copyButton, attribute: .trailing, multiplier: 1.0, constant: 10)
        let clearButtonTrailing = NSLayoutConstraint(
            item: clearButton, attribute: .trailing, relatedBy: .equal,
            toItem: cardView, attribute: .trailing, multiplier: 1.0, constant: 0)
        let clearButtonHeight = NSLayoutConstraint(
            item: clearButton, attribute: .height, relatedBy: .equal,
            toItem: cardView, attribute: .height, multiplier: 1.0, constant: 0)
        NSLayoutConstraint.activate([clearButtonLeading, clearButtonTrailing, clearButtonHeight])
        
        // same width for copyButton and clearButton
        let copyButtonAndCleanButtonWidths = NSLayoutConstraint(
            item: copyButton, attribute: .width, relatedBy: .equal,
            toItem: clearButton, attribute: .width, multiplier: 1.0, constant: 0.0)
        NSLayoutConstraint.activate([copyButtonAndCleanButtonWidths])
        
    }

}

