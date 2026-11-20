import UIKit

class ViewController: UIViewController, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    
    // Массив с 20 автомобилями. Имена картинок строго соответствуют Assets.xcassets
    let favorites: [FavoriteItem] = [
        FavoriteItem(title: "Land Rover Defender", subtitle: "Классический британский внедорожник", imageName: "land_rover_defender", rating: 5),
        FavoriteItem(title: "Benz Patent-Motorwagen", subtitle: "Первый автомобиль в мире (1886 год)", imageName: "1886_benz_patent_motorwagen", rating: 5),
        FavoriteItem(title: "Ford GT40", subtitle: "Легендарный победитель гонок Ле-Мана", imageName: "ford_gt40", rating: 5),
        FavoriteItem(title: "Cooper T43", subtitle: "Инновационный гоночный болид Formula 1", imageName: "cooper_t43", rating: 4),
        FavoriteItem(title: "Lunar Roving Vehicle", subtitle: "Автомобиль для исследования поверхности Луны", imageName: "lunar_rover", rating: 5),
        FavoriteItem(title: "Ford Mustang", subtitle: "Легендарный американский масл-кар", imageName: "ford_mustang", rating: 5),
        FavoriteItem(title: "G-Wiz", subtitle: "Компактный городской электромобиль", imageName: "g_wiz", rating: 1),
        FavoriteItem(title: "Austin Mini", subtitle: "Культовый британский компактный хэтчбек", imageName: "austin_mini", rating: 4),
        FavoriteItem(title: "Jeep Cherokee", subtitle: "Классический брутальный американский SUV", imageName: "jeep_cherokee", rating: 4),
        FavoriteItem(title: "Toyota Prius", subtitle: "Первый в мире массовый гибридный автомобиль", imageName: "toyota_prius", rating: 3),
        FavoriteItem(title: "Tesla Model S", subtitle: "Инновационный электрический седан премиум-класса", imageName: "tesla_model_s", rating: 5),
        FavoriteItem(title: "Toyota Hilux", subtitle: "Неубиваемый японский пикап для любых дорог", imageName: "toyota_hilux", rating: 5),
        FavoriteItem(title: "Audi Quattro", subtitle: "Легендарный полноприводный раллийный автомобиль", imageName: "audi_quattro", rating: 5),
        FavoriteItem(title: "Nissan Qashqai", subtitle: "Популярный компактный семейный кроссовер", imageName: "nissan_qashqai", rating: 3),
        FavoriteItem(title: "Bugatti Veyron", subtitle: "Инженерный шедевр и рекордсмен скорости", imageName: "bugatti_veyron", rating: 5),
        FavoriteItem(title: "VW Beetle", subtitle: "Легендарный «Жук» — самый массовый автомобиль", imageName: "vw_beetle", rating: 4),
        FavoriteItem(title: "Thrust SSC", subtitle: "Сверхзвуковой автомобиль-рекордсмен суши", imageName: "thrust_ssc", rating: 4),
        FavoriteItem(title: "Little Tikes Cozy Coupe", subtitle: "Самый продаваемый игрушечный автомобиль", imageName: "little_tykes_cozy", rating: 2),
        FavoriteItem(title: "Google Street View Car", subtitle: "Специальный автомобиль для съёмки панорам карт", imageName: "google_streetview_cars", rating: 3),
        FavoriteItem(title: "Audi R10 TDI", subtitle: "Революционный дизельный спортпрототип Ле-Мана", imageName: "audi_r10_tdi", rating: 5)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }
    
    // MARK: - UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FavoriteCell", for: indexPath) as! FavoriteCell
        let item = favorites[indexPath.row]
        cell.configure(with: item)
        return cell
    }
}

