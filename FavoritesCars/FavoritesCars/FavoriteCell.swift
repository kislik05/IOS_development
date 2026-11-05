import UIKit

class FavoriteCell: UITableViewCell {
    

    @IBOutlet weak var itemImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    
    // Массив для 5 звездочек
    @IBOutlet var starImageViews: [UIImageView]!
    
    // Метод для заполнения ячейки
    func configure(with item: FavoriteItem) {
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
        itemImageView.image = UIImage(named: item.imageName)
        
        // Настраивание звездочки
        for (index, starView) in starImageViews.enumerated() {
            if index < item.rating {
                starView.image = UIImage(systemName: "star.fill")
                starView.tintColor = .systemYellow
            } else {
                starView.image = UIImage(systemName: "star")
                starView.tintColor = .systemGray
            }
        }
    }
}
