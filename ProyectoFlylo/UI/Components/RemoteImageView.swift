//
//  RemoteImageView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import SwiftUI
import Kingfisher

struct RemoteImageView: View {
    let urlString: String
    var contentMode: SwiftUI.ContentMode = .fill
    
    var body: some View {
        if let url = URL(string: urlString) {
            KFImage(url)
                .placeholder {
                    ZStack {
                        Color.gray.opacity(0.15)
                        ProgressView()
                            .scaleEffect(0.9)
                    }
                }
                .fade(duration: 0.25)
                .resizable()
                .aspectRatio(contentMode: contentMode)
        } else {
            ZStack {
                Color.gray.opacity(0.2)
                Image(systemName: "photo")
                    .foregroundColor(.gray)
            }
        }
    }
}
