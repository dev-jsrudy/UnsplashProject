//
//  PhotoDetailViewController.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/31/26.
//

import UIKit
import SnapKit
import Kingfisher

class PhotoDetailViewController: UIViewController {
    
    var photo: Photo?
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let photoImageView = UIImageView()
    
    private let infoTitleLabel = UILabel()
    private let sizeTitleLabel = UILabel()
    private let sizeValueLabel = UILabel()
    private let viewsTitleLabel = UILabel()
    private let viewsValueLabel = UILabel()
    private let downloadTitleLabel = UILabel()
    private let downloadValueLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureData()
        fetchStatistics()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        [photoImageView, infoTitleLabel, sizeTitleLabel, sizeValueLabel,
         viewsTitleLabel, viewsValueLabel, downloadTitleLabel, downloadValueLabel].forEach {
            contentView.addSubview($0)
        }
        
        scrollView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        
        contentView.snp.makeConstraints { make in
            make.edges.equalTo(scrollView.contentLayoutGuide)
            make.width.equalTo(scrollView.frameLayoutGuide)
        }
        
        photoImageView.contentMode = .scaleAspectFill
        photoImageView.clipsToBounds = true
        photoImageView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview()
            make.height.equalTo(view.snp.width).multipliedBy(0.7)
        }
        
        infoTitleLabel.text = "정보"
        infoTitleLabel.font = .boldSystemFont(ofSize: 18)
        infoTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(photoImageView.snp.bottom).offset(20)
            make.leading.equalToSuperview().inset(16)
            make.width.equalTo(60)
        }
        
        setupInfoRow(title: sizeTitleLabel, value: sizeValueLabel, topTarget: photoImageView.snp.bottom, titleText: "크기")
        setupInfoRow(title: viewsTitleLabel, value: viewsValueLabel, topTarget: sizeValueLabel.snp.bottom, titleText: "조회수")
        setupInfoRow(title: downloadTitleLabel, value: downloadValueLabel, topTarget: viewsValueLabel.snp.bottom, titleText: "다운로드")
        
        downloadValueLabel.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-40)
        }
    }
    
    private func setupInfoRow(title: UILabel, value: UILabel, topTarget: ConstraintRelatableTarget, titleText: String) {
        title.text = titleText
        title.font = .boldSystemFont(ofSize: 15)
        title.snp.makeConstraints { make in
            make.top.equalTo(topTarget).offset(20)
            make.leading.equalToSuperview().inset(80)
        }
        
        value.font = .systemFont(ofSize: 15)
        value.snp.makeConstraints { make in
            make.centerY.equalTo(title)
            make.trailing.equalToSuperview().inset(16)
        }
    }
}

extension PhotoDetailViewController {
    private func configureData() {
        guard let photo = photo else { return }
        
        if let url = URL(string: photo.urls.small) {
            photoImageView.kf.setImage(with: url)
        }
        
        sizeValueLabel.text = "\(photo.width) x \(photo.height)"
    }
    
    private func fetchStatistics() {
        guard let id = photo?.id else { return }
        
        NetworkManager.shared.fetchStatistics(id: id) { [weak self] stats in
            DispatchQueue.main.async {
                self?.viewsValueLabel.text = "\(stats.views.total.formattedWithComma)"
                self?.downloadValueLabel.text = "\(stats.downloads.total.formattedWithComma)"
            }
        }
    }
}
