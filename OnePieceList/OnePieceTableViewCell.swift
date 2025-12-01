//
//  OnePieceTableViewCell.swift
//  OnePieceList
//
//  Created by Мади Темешев on 30.11.2025.
//

import UIKit
import SDWebImage

class OnePieceTableViewCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var crewNameLabel: UILabel!
    
    @IBOutlet weak var bountyLabel: UILabel!
    
    @IBOutlet weak var fruitLabel: UILabel!
    
    @IBOutlet weak var ageLabel: UILabel!
    
    @IBOutlet weak var sizeLabel: UILabel!
    
    @IBOutlet weak var fruitImageView: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
            
            layer.shadowColor = UIColor.black.cgColor
            layer.shadowOpacity = 0.15
            layer.shadowOffset = CGSize(width: 0, height: 3)
            layer.shadowRadius = 6
            layer.masksToBounds = false
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setData(person: Characters){
        nameLabel.text = "Name: \(person.name)"
        crewNameLabel.text = "Crew: \(person.crewName ?? "No crew")"
        if person.bounty.contains("Unknown"){
            bountyLabel.text = "Bounty: \(person.bounty)"
        }
        else{
            bountyLabel.text = "Bounty: \(person.bounty)$"
        }
        fruitLabel.text = "Fruit: \(person.fruitName ?? "No fruit")"
        ageLabel.text = "Age: \(person.age)"
        sizeLabel.text = "Height: \(person.size)"
        if let image = person.fruitImage{
            fruitImageView.sd_setImage(with: URL(string: image))
        }else{
            fruitImageView.image = UIImage(named: "nodevilfruit")
        }
        
        
    }

}
