//
//  ApiTableViewCell.swift
//  examen
//
//  Created by Tardes on 17/2/26.
//

import UIKit

class ApiTableViewCell: UITableViewCell {

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        cardView.layer.cornerRadius = 12
        cardView.layer.masksToBounds = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func configure(with movie: Movie) {
        posterImageView.loadFrom(url: movie.poster)
        titleLabel.text = movie.title
        yearLabel.text = movie.year
    }
    
}
