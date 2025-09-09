//
//  TweetTableViewCell.swift
//  TwitterSampleApp
//
//  Created by 山田健輔 on 2025/08/31.
//

import UIKit

class TweetTableViewCell: UITableViewCell {
    @IBOutlet weak var usernameLable: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var editButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var tweetLabel: UILabel!
    
    @IBAction func editButtonTapped(_ sender: UIButton) {
        print("編集ボタンが押された")
    }
    
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        print("削除ボタンが押された")
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func configure(tweet: Tweet) {
        usernameLable.text = tweet.username
        dateLabel.text = tweet.dateString
        tweetLabel.text = tweet.body
    }
}
