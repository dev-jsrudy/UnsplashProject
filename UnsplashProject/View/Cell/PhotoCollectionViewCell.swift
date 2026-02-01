//
//  TopicCollectionViewCell.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/26/26.
//

import UIKit
import SnapKit
import Kingfisher

class PhotoCollectionViewCell: UICollectionViewCell {
    
    let photoImageView = UIImageView()
    let starLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureHierarchy()
        configureLayout()
        configureView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureHierarchy() {
        contentView.addSubview(photoImageView)
        contentView.addSubview(starLabel)
    }
    
    private func configureLayout() {
        photoImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        starLabel.snp.makeConstraints { make in
            make.leading.bottom.equalToSuperview().inset(8)
            make.height.equalTo(20)
        }
    }
    
    private func configureView() {
        photoImageView.contentMode = .scaleAspectFill
        photoImageView.clipsToBounds = true
        
        starLabel.backgroundColor = .darkGray
        starLabel.textColor = .systemYellow
        starLabel.font = .systemFont(ofSize: 12)
        starLabel.layer.cornerRadius = 10
        starLabel.clipsToBounds = true
    }
    
    func configureCornerRadius(with photo: Photo, isRounded: Bool) {
        photoImageView.layer.cornerRadius = isRounded ? 12 : 0
    }
}
