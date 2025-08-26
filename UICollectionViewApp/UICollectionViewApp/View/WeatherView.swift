//
//  WeatherView.swift
//  UICollectionViewApp
//
//  Created by Harshal Dhawad on 22/08/25.
//

import UIKit

//"location": {
//        "name": "New York",
//        "country": "United States of America",
//        "region": "New York",
//        "lat": "40.714",
//        "lon": "-74.006",
//        "timezone_id": "America/New_York",
//        "localtime": "2019-09-07 10:05",
//        "localtime_epoch": 1567850700,
//        "utc_offset": "-4.0"
//    },

class WeatherView: UIView {
    
    let stackView = UIStackView()
    let name = UILabel()
    let country = UILabel()
    let region = UILabel()
    let lat = UILabel()
    let lon = UILabel()
    let timezone_id = UILabel()
    let localtime = UILabel()
    let localtime_epoch = UILabel()
    let utc_offset = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    func setupView() {

        stackView.alignment = .center
        stackView.axis = .vertical
        stackView.spacing = 2

        
        
        stackView.addArrangedSubview(name)
        stackView.addArrangedSubview(country)
        stackView.addArrangedSubview(region)
        stackView.addArrangedSubview(lat)
        stackView.addArrangedSubview(lon)
        stackView.addArrangedSubview(timezone_id)
        stackView.addArrangedSubview(localtime)
        stackView.addArrangedSubview(localtime_epoch)
        stackView.addArrangedSubview(utc_offset)
        

        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: self.topAnchor, constant: 20),
            stackView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])
    }
    
    func bind(location: Location){
        name.text = location.name
        country.text = location.country
        region.text = location.region
        lat.text = String(describing: location.lat)
        lon.text = String(describing: location.lon)
        timezone_id.text = String(describing: location.timezone_id)
        localtime.text = String(describing: location.localtime)
        localtime_epoch.text = String(describing: location.localtime_epoch)
        utc_offset.text = String(describing: location.utc_offset)
        
    }
}
