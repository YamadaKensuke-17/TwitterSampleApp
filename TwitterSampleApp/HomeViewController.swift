//
//  HomeViewController.swift
//  TwitterSampleApp
//
//  Created by 山田健輔 on 2025/08/30.
//

import UIKit

class HomeViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    var tweets: [Tweet] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureButton()
        
        let nib = UINib(nibName: "TweetTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "TweetTableViewCell")
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 100
        
        tableView.dataSource = self
        tableView.delegate = self
    }
    
    func configureButton() {
        addButton.layer.cornerRadius = addButton.frame.height / 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tweets.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TweetTableViewCell", for: indexPath) as! TweetTableViewCell
        let tweet = tweets[indexPath.row]
        cell.usernameLable.text = tweet.username //cell.configure(tweet: tweet)
        cell.tweetLabel.text = tweet.body        //cell.configure(tweet: tweet)
        cell.dateLabel.text = tweet.dateString   //cell.configure(tweet: tweet)
        return cell
    }
    
    @IBAction func newTweetButtonTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "NewTweetViewController", bundle: nil)
        guard let newTweetVC = storyboard.instantiateViewController(withIdentifier: "NewTweetViewController") as? NewTweetViewController else { return }
        let nav = UINavigationController(rootViewController: newTweetVC)
        nav.modalPresentationStyle = .fullScreen
        newTweetVC.onPost = { [weak self] tweet in
            self?.tweets.insert(tweet, at: 0)
            self?.tableView.reloadData()
        }
        
        present(nav, animated: true, completion: nil)
    }
}
