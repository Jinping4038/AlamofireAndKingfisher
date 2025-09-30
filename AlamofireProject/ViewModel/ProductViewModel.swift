//
//  ProductViewModel.swift
//  AlamofireProject
//
//  Created by Jin Zhang on 9/29/25.
//

import Foundation
class ProductViewModel: ObservableObject {
    
    @Published var products: [Product] = []
    private let apiService = ApiService()
    @Published var apiError: NetworkError? = nil
    
    func getProducts() {
        apiService.fetchdataFromUrl{ result in
            DispatchQueue.main.async{
                switch result {
                case .success(let posts):
                    self.products = posts
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                    switch error {
                        
                    case is DecodingError:
                        self.apiError = .decodingError
                        
                    case is URLError:
                        self.apiError = .invlaidURL
                        
                    case NetworkError.noDataReceived:
                        self.apiError = .noDataReceived
                        
                    case NetworkError.invlaidURL:
                        self.apiError = .invlaidURL
                        
                    case NetworkError.invalidResponse:
                        self.apiError = .invalidResponse
                       
                    case NetworkError.decodingError:
                        self.apiError = .decodingError
                    default:
                        self.apiError = .noDataReceived
                    }
                }
            }
            
        }
    }
    
}
