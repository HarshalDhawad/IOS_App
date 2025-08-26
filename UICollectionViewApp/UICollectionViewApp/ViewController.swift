import UIKit

class ViewController: UIViewController, ApiPageViewDelegate, UICollectionViewDelegateFlowLayout {
    
    let pages = ["Weather App","API-2","API-3","API-4","API-5"]
    
    private var collectionView: UICollectionView!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupLayout()
    }
    
    func setupLayout() {
        // create flowLayout and set item size.
        let layout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 20, left: 0, bottom: 20, right: 0)
        
        //create collection View set data source.
        collectionView = UICollectionView(frame: self.view.frame, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
    }
    
    // Delegate method to set item size properly
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.view.frame.width, height: self.view.frame.height/8)
    }

    // Protocol method from ApiPageViewDelegate
    func presentNewViewController() {
        print("newControler")
        let newViewController = WeatherViewController()
        present(newViewController, animated: true)
    }
}
extension ViewController: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return pages.count
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cellForDifferentPages = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
        cellForDifferentPages.contentView.subviews.forEach { $0.removeFromSuperview() }
        
        let page = pages[indexPath.section]
        let pageView = ApiPageView(frame: .zero)
        pageView.delegate = self
        pageView.imageView.image = UIImage(systemName: "person")
        pageView.primaryText.text = page
        pageView.secondaryText.text = "secondaryText"
        pageView.translatesAutoresizingMaskIntoConstraints = false
        cellForDifferentPages.contentView.addSubview(pageView)
        NSLayoutConstraint.activate([
            pageView.topAnchor.constraint(equalTo: cellForDifferentPages.contentView.topAnchor, constant: 10),
            pageView.bottomAnchor.constraint(equalTo: cellForDifferentPages.contentView.bottomAnchor, constant: -10),
            pageView.leadingAnchor.constraint(equalTo: cellForDifferentPages.contentView.leadingAnchor, constant: 10),
            pageView.trailingAnchor.constraint(equalTo: cellForDifferentPages.contentView.trailingAnchor, constant: -10)
        ])
        
        cellForDifferentPages.backgroundColor = .systemGray5
        cellForDifferentPages.layer.cornerRadius = 10
        cellForDifferentPages.layer.masksToBounds = true

        return cellForDifferentPages
    }
}
