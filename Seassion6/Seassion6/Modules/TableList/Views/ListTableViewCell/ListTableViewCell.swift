//
//  ListTableViewCell.swift
//  Seassion6
//
//  Created by ahmed badr on 24/12/2025.
//

import UIKit

class ListTableViewCell: UITableViewCell {
    @IBOutlet private weak var  movieNameLabel: UILabel!
    @IBOutlet private weak var movieGenreLabel: UILabel!
    @IBOutlet private weak var movieYearLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        movieNameLabel.text = nil
        movieYearLabel.text = nil
        movieGenreLabel.text = nil
    }
    func configure(movie: Movie) {
        movieNameLabel.text = movie.title
        movieYearLabel.text = ".\(movie.year)"
        movieGenreLabel.text = movie.genre
        }
}
