//
//  NetworkManager.swift
//  UnsplashProject
//
//  Created by jsrudy on 1/26/26.
//

import Foundation
import Alamofire

class NetworkManager {

    static let shared = NetworkManager()
    private init() { }
    
    private let headers: HTTPHeaders = [
        "Authorization": "Client-ID \(APIKey.unsplashAccessKey)"
    ]
    
    func fetchSearchPhotos(query: String, page: Int, order: String = "relevant", completion: @escaping (PhotoSearch) -> Void) {
        let url = "https://api.unsplash.com/search/photos"
        let parameters: Parameters = [
            "query": query,
            "page": page,
            "per_page": 20,
            "order_by": order
        ]
        
        AF.request(url, method: .get, parameters: parameters, headers: headers).responseDecodable(of: PhotoSearch.self) { res in
            switch res.result {
            case .success(let value):
                completion(value)
            case .failure(let err):
                print("검색 에러: \(err)")
            }
        }
    }
    
    func fetchTopicPhotos(topicID: String, completion: @escaping ([Photo]) -> Void) {
        let url = "https://api.unsplash.com/topics/\(topicID)/photos"
        
        AF.request(url, method: .get, headers: headers).responseDecodable(of: [Photo].self) { res in
            switch res.result {
            case .success(let value):
                completion(value)
            case .failure(let err):
                print("토픽 에러: \(err)")
            }
        }
    }
    
    func fetchStatistics(id: String, completion: @escaping (PhotoStatistics) -> Void) {
        let url = "https://api.unsplash.com/photos/\(id)/statistics"
        
        AF.request(url, method: .get, headers: headers).responseDecodable(of: PhotoStatistics.self) { res in
                switch res.result {
                case .success(let value):
                    completion(value)
                case .failure(let err):
                    print("사진상세 에러: \(err)")
                }
            }
    }
}
