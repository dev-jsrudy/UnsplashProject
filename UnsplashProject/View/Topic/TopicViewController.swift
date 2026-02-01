//
//  TopicViewController.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/26/26.
//

import UIKit
import SnapKit
import Kingfisher

class TopicViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let goldenLabel = UILabel()
    private let businessLabel = UILabel()
    private let architectureLabel = UILabel()
    
    private lazy var goldenCollectionView = createCollectionView()
    private lazy var businessCollectionView = createCollectionView()
    private lazy var architectureCollectionView = createCollectionView()
    
    private var goldenList: [Photo] = []
    private var businessList: [Photo] = []
    private var architectureList: [Photo] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        configureDelegate()
        
        setupUI()
        fetchInitData()
    }
    
    private func createCollectionView() -> UICollectionView {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 150, height: 250)
        layout.sectionInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.register(PhotoCollectionViewCell.self, forCellWithReuseIdentifier: "PhotoCell")
        cv.showsHorizontalScrollIndicator = false
        
        return cv
    }
    
    private func configureDelegate() {
        [goldenCollectionView, businessCollectionView, architectureCollectionView].forEach {
            $0.delegate = self
            $0.dataSource = self
        }
    }
}

extension TopicViewController {
    func setupUI() {
        view.backgroundColor = .white
        self.navigationItem.title = "OUR TOPIC"

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [goldenLabel, goldenCollectionView,
         businessLabel, businessCollectionView,
         architectureLabel, architectureCollectionView].forEach {
            contentView.addSubview($0)
        }

        scrollView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }

        contentView.snp.makeConstraints { make in
            make.edges.equalTo(scrollView.contentLayoutGuide)
            make.width.equalTo(scrollView.frameLayoutGuide)
        }

        goldenLabel.text = Topic.goldenHour.title
        goldenLabel.font = .boldSystemFont(ofSize: 20)
        goldenLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(20)
            make.leading.equalToSuperview().inset(16)
        }

        goldenCollectionView.snp.makeConstraints { make in
            make.top.equalTo(goldenLabel.snp.bottom).offset(10)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(250)
        }

        businessLabel.text = Topic.business.title
        businessLabel.font = .boldSystemFont(ofSize: 20)
        businessLabel.snp.makeConstraints { make in
            make.top.equalTo(goldenCollectionView.snp.bottom).offset(30)
            make.leading.equalToSuperview().inset(16)
        }

        businessCollectionView.snp.makeConstraints { make in
            make.top.equalTo(businessLabel.snp.bottom).offset(10)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(250)
        }

        architectureLabel.text = Topic.architecture.title
        architectureLabel.font = .boldSystemFont(ofSize: 20)
        architectureLabel.snp.makeConstraints { make in
            make.top.equalTo(businessCollectionView.snp.bottom).offset(30)
            make.leading.equalToSuperview().inset(16)
        }

        architectureCollectionView.snp.makeConstraints { make in
            make.top.equalTo(architectureLabel.snp.bottom).offset(10)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(250)
            make.bottom.equalToSuperview().offset(-20)
        }
    }
}

extension TopicViewController {
    private func fetchInitData() {
        NetworkManager.shared.fetchTopicPhotos(topicID: Topic.goldenHour.rawValue) { [weak self] photos in
            self?.goldenList = Array(photos.prefix(10))
            DispatchQueue.main.async { self?.goldenCollectionView.reloadData() }
        }
        
        NetworkManager.shared.fetchTopicPhotos(topicID: Topic.business.rawValue) { [weak self] photos in
            self?.businessList = Array(photos.prefix(10))
            DispatchQueue.main.async { self?.businessCollectionView.reloadData() }
        }
        
        NetworkManager.shared.fetchTopicPhotos(topicID: Topic.architecture.rawValue) { [weak self] photos in
            self?.architectureList = Array(photos.prefix(10))
            DispatchQueue.main.async { self?.architectureCollectionView.reloadData() }
        }
    }
}

extension TopicViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == goldenCollectionView {
            return goldenList.count
        } else if collectionView == businessCollectionView {
            return businessList.count
        } else {
            return architectureList.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PhotoCell", for: indexPath) as! PhotoCollectionViewCell
        
        let data: Photo
        if collectionView == goldenCollectionView {
            data = goldenList[indexPath.item]
        } else if collectionView == businessCollectionView {
            data = businessList[indexPath.item]
        } else {
            data = architectureList[indexPath.item]
        }
        
        if let url = URL(string: data.urls.small) {
            cell.photoImageView.kf.setImage(with: url)
        }
        
        cell.configureCornerRadius(with: data, isRounded: true)
        cell.starLabel.text = " ★ \(data.likes.formattedWithComma) "
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = PhotoDetailViewController()
        if collectionView == goldenCollectionView {
            vc.photo = goldenList[indexPath.item]
        } else if collectionView == businessCollectionView {
            vc.photo = businessList[indexPath.item]
        } else if collectionView == architectureCollectionView {
            vc.photo = architectureList[indexPath.item]
        }

        navigationController?.pushViewController(vc, animated: true)
    }
}
