//
//  NewTweetViewController.swift
//  TwitterSampleApp
//
//  Created by 山田健輔 on 2025/09/01.
//

import Foundation
import UIKit

class NewTweetViewController: UIViewController {
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var tweetTextView: UITextView!
    
    var onPost: ((Tweet) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        tweetTextView.layer.borderColor = UIColor.lightGray.cgColor
        tweetTextView.layer.borderWidth = 1.0
        tweetTextView.layer.cornerRadius = 6.0
        
        title = "投稿画面"
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "キャンセル",
            style: .plain,
            target: self,
            action: #selector(cancelTapped)
        )
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "投稿",
            style: .done,
            target: self,
            action: #selector(postTapped)
        )
    }
    
    @objc func cancelTapped() {
        dismiss(animated: true, completion: nil)
    }
    
    @objc func postTapped() {
        let newTweet = Tweet(
            username: usernameTextField.text ?? "名無しさん",
            body: tweetTextView.text ?? "",
            createdAt: Date()
        )
        
        onPost?(newTweet)
        dismiss(animated: true, completion: nil)
    }
}
