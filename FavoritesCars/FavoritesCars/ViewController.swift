import UIKit

class ViewController: UIViewController, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    
    // Массив с нашими 20 машинами. Замените имена картинок на те, что вы загрузили в Assets!
    let favorites: [FavoriteItem] = [
        FavoriteItem(title: "Land Rover Defender", subtitle: "Классический внедорожник", imageName: "car1", rating: 5),
        FavoriteItem(title: "Benz Patent-Motorwagen", subtitle: "Первый автомобиль в мире", imageName: "car2", rating: 4),
        FavoriteItem(title: "Ford GT40", subtitle: "Легенда Ле-Мана", imageName: "car3", rating: 5),
        FavoriteItem(title: "Lotus 18", subtitle: "Формула-1 60-х", imageName: "car4", rating: 4),
        FavoriteItem(title: "Lunar Roving Vehicle", subtitle: "Автомобиль для Луны", imageName: "car5", rating: 3),
        FavoriteItem(title: "Ford Mustang Bullitt", subtitle: "Стиль 60-х", imageName: "car6", rating: 5),
        FavoriteItem(title: "Renault Twizy", subtitle: "Компактный электрокар", imageName: "car7", rating: 2),
        FavoriteItem(title: "Mini Cooper", subtitle: "Раллийный хэтчбек", imageName: "car8", rating: 4),
        FavoriteItem(title: "Jeep Cherokee", subtitle: "Квадратный и брутальный", imageName: "car9", rating: 4),
        FavoriteItem(title: "Toyota Prius", subtitle: "Первый массовый гибрид", imageName: "car10", rating: 3),
        FavoriteItem(title: "Tesla Model S", subtitle: "Электромобиль будущего", imageName: "car11", rating: 5),
        FavoriteItem(title: "Toyota Hilux", subtitle: "Неубиваемый пикап", imageName: "car12", rating: 5),
        FavoriteItem(title: "Audi Quattro S1", subtitle: "Король ралли", imageName: "car13", rating: 5),
        FavoriteItem(title: "Nissan Qashqai", subtitle: "Первый кроссовер", imageName: "car14", rating: 3),
        FavoriteItem(title: "Bugatti Veyron", subtitle: "Гиперкар", imageName: "car15", rating: 5),
        FavoriteItem(title: "VW Beetle", subtitle: "Жук", imageName: "car16", rating: 4),
        FavoriteItem(title: "Thrust SSC", subtitle: "Сверхзвуковой рекордсмен", imageName: "car17", rating: 3),
        FavoriteItem(title: "Little Tikes", subtitle: "Детская машинка", imageName: "car18", rating: 2),
        FavoriteItem(title: "Toyota Prius (new)", subtitle: "Новое поколение", imageName: "car19", rating: 4),
        FavoriteItem(title: "Audi R10 TDI", subtitle: "Дизельный победитель", imageName: "car20", rating: 5)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        // Если хотите, чтобы ячейки были без лишних линий:
        // tableView.tableFooterView = UIView()
    }
    
    // MARK: - UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Идентификатор "FavoriteCell" должен совпадать с тем, что вы введете в Storyboard!
        let cell = tableView.dequeueReusableCell(withIdentifier: "FavoriteCell", for: indexPath) as! FavoriteCell
        
        let item = favorites[indexPath.row]
        cell.configure(with: item)
        
        return cell
    }
}
