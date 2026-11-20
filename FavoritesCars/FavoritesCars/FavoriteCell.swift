import UIKit

class FavoriteCell: UITableViewCell {
    
    @IBOutlet weak var itemImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    
    // Массив для 5 звездочек рейтинга (0–5)
    @IBOutlet var starImageViews: [UIImageView]!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        itemImageView.image = nil
        titleLabel.text = nil
        subtitleLabel.text = nil
        if let starImageViews = starImageViews {
            for starView in starImageViews {
                starView.image = UIImage(systemName: "star")
                starView.tintColor = .systemGray
            }
        }
    }
    
    // Метод для заполнения ячейки
    func configure(with item: FavoriteItem) {
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
        itemImageView.image = UIImage(named: item.imageName)
        
        let clampedRating = max(0, min(5, item.rating))
        if let starImageViews = starImageViews {
            for (index, starView) in starImageViews.enumerated() {
                if index < clampedRating {
                    starView.image = UIImage(systemName: "star.fill")
                    starView.tintColor = .systemYellow
                } else {
                    starView.image = UIImage(systemName: "star")
                    starView.tintColor = .systemGray
                }
            }
        }
    }
}
