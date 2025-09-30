//
//  NetworkError.swift
//  PeopleListSwiftUI
//
//  Created by Bhushan Abhyankar on 17/09/2025.
//

import Foundation

enum NetworkError: Error{
    case invlaidURL
    case noDataReceived
    case decodingError
    case invalidResponse
}
