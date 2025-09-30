//
//  ApiService.swift
//  AlamofireProject
//
//  Created by Jin Zhang on 9/29/25.
//

import Foundation
import Alamofire

class ApiService {
    func fetchdataFromUrl(completion: @escaping (Result<[Product], Error>)-> Void) {
        let url = APIConstant.url
        AF.request(url)
        //Uses Alamofire (AF) to start an HTTP GET request to that URL.
            .validate()
        //Makes Alamofire check that the response has a status code 200–299.
            .responseDecodable(of: [Product].self) { response in switch response.result {
            case .success(let product):
                completion(.success(product))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
