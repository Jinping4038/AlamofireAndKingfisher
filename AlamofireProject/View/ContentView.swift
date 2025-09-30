//
//  ContentView.swift
//  AlamofireProject
//
//  Created by Jin Zhang on 9/29/25.
//

import SwiftUI
import Kingfisher

struct ContentView: View {
    @StateObject var productViewModel = ProductViewModel()

    var body: some View {
   
            List(productViewModel.products) { product in
                HStack {
//                    AsyncImage(url: URL(string: product.image)) { phase in
//                        if let image = phase.image {
//                            image
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: 60, height: 60)
//                        } else if phase.error != nil {
//                            Image(systemName: "exclamationmark.triangle")
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: 60, height: 60)
//                                .foregroundColor(.red)
//                            
//                        } else {
//                            ProgressView()
//                                .frame(width: 60, height: 60)
//                        }
//                            
//                    }
//
                    KFImage(URL(string: product.image))
                        .placeholder {
                            ProgressView()
                                .frame(width: 60, height: 60)
                        }
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .onAppear {
                            print("Started loading")
                        }
                        .overlay {
                            // If URL is invalid → show fallback
                            if product.image.isEmpty {
                                Image(systemName: "exclamationmark.triangle")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .foregroundColor(.red)
                            }
                        }

                    VStack(alignment: .leading) {
                        Text(product.title)
                            .lineLimit(2)
                            .font(.title3)
                            .bold()
                        Text(product.description)
                            .lineLimit(2)
                    }
                }
            }.onAppear{
                productViewModel.getProducts()
        }
        }
    }


#Preview {
    ContentView()
}
