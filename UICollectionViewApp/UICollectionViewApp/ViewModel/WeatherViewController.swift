import UIKit

class WeatherViewController: UIViewController {
    private let weatherNetworkManger = WeatherApiRequest()
    private var location: [Location] = []
    private var collectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupLayout()
        
        // Fetch data when the view loads
        weatherNetworkManger.weaterReport { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let location):
                    self?.location = [location] // Assign the single location to the array
                    print("### .\(location)")
                    self?.collectionView.reloadData()
                case .failure(let error):
                    print("Error fetching weather: \(error)")
                }
            }
        }
    }
    
    func setupLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: self.view.frame.width, height: self.view.frame.height/4)
        
        collectionView = UICollectionView(frame: self.view.frame, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.register(WeatherViewCell.self, forCellWithReuseIdentifier: "WeatherCell")
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
    }
}

extension WeatherViewController: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return location.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let weatherViewCell = collectionView.dequeueReusableCell(withReuseIdentifier: "WeatherCell", for: indexPath) as! WeatherViewCell
        
        if !location.isEmpty {
            weatherViewCell.bind(location: location[indexPath.section])
        }
        
        return weatherViewCell
    }
}

// Custom UICollectionViewCell to hold WeatherView
class WeatherViewCell: UICollectionViewCell {
    let weatherView = WeatherView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {

        contentView.addSubview(weatherView)
        weatherView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            weatherView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            weatherView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            weatherView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            weatherView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
    }
    
    func bind(location: Location) {
        weatherView.bind(location: location)
    }
}
    
