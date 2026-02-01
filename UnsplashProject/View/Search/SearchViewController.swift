//
//  SearchViewController.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/27/26.
//

import UIKit
import SnapKit
import Kingfisher

class SearchViewController: UIViewController {
    private let searchBar = UISearchBar()
    private lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "사진을 검색해보세요."
        label.textColor = .black
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private var currentPage = 1
    private var currentQuery = ""
    private var isEnd = false
    
    private var searchList: [Photo] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureDelegate()
    }
    
    func createLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        let width = (UIScreen.main.bounds.width - 3) / 2
        layout.itemSize = CGSize(width: width, height: width * 1.5)
        layout.minimumInteritemSpacing = 1
        layout.minimumLineSpacing = 1
        return layout
    }
}

extension SearchViewController {
    func setupUI() {
        view.backgroundColor = .white
        self.navigationItem.title = "SEARCH PHOTO"
        
        [searchBar, collectionView, statusLabel].forEach { view.addSubview($0) }
        
        searchBar.placeholder = "키워드 검색"
        searchBar.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.horizontalEdges.equalToSuperview()
        }
        
        statusLabel.snp.makeConstraints { make in
            make.center.equalTo(collectionView)
            make.horizontalEdges.equalToSuperview().inset(20)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom)
            make.horizontalEdges.bottom.equalToSuperview()
        }

        collectionView.register(PhotoCollectionViewCell.self, forCellWithReuseIdentifier: "PhotoCell")
    }
    
    func configureDelegate() {
        searchBar.delegate = self
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.prefetchDataSource = self
    }
}

extension SearchViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return searchList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PhotoCell", for: indexPath) as! PhotoCollectionViewCell
        
        let data = searchList[indexPath.item]
        
        if let url = URL(string: data.urls.small) {
            cell.photoImageView.kf.setImage(with: url)
        }

        cell.configureCornerRadius(with: data, isRounded: false)
        cell.starLabel.text = " ★ \(data.likes.formattedWithComma) "

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = PhotoDetailViewController()

        let selectedPhoto = searchList[indexPath.item]
        vc.photo = selectedPhoto

        navigationController?.pushViewController(vc, animated: true)
    }
}

extension SearchViewController: UICollectionViewDataSourcePrefetching {
    func collectionView(_ collectionView: UICollectionView, prefetchItemsAt indexPaths: [IndexPath]) {
        for indexPath in indexPaths {
            if searchList.count - 5 == indexPath.item && !isEnd {
                currentPage += 1
                fetchNextPage()
            }
        }
    }
    
    private func fetchNextPage() {
        print(">>> 현재 \(currentPage) 페이지 로딩")
        NetworkManager.shared.fetchSearchPhotos(query: currentQuery, page: currentPage) { [weak self] result in
            guard let self = self else { return }
            
            if result.results.isEmpty {
                self.isEnd = true
                return
            }
            
            self.searchList.append(contentsOf: result.results)
            
            DispatchQueue.main.async {
                self.collectionView.reloadData()
            }
        }
    }
}

extension SearchViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let text = searchBar.text, !text.isEmpty else { return }

        self.currentPage = 1
        self.currentQuery = text
        self.isEnd = false
        self.searchList.removeAll()
        
        searchBar.resignFirstResponder()
        
        NetworkManager.shared.fetchSearchPhotos(query: text, page: 1) { [weak self] result in
            guard let self = self else { return }
            
            self.searchList = result.results
            
            DispatchQueue.main.async {
                if self.searchList.isEmpty {
                    self.statusLabel.isHidden = false
                    self.statusLabel.text = "검색 결과가 없습니다"
                } else {
                    self.statusLabel.isHidden = true
                }
                
                self.collectionView.reloadData()
            }
        }
    }
}
