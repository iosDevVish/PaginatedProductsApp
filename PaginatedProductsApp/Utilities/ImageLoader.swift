//
//  ImageLoader.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import UIKit

final class ImageLoader {

    static let shared = ImageLoader()

    private let cache = NSCache<NSURL, UIImage>()
    private let fallbackImage = UIImage(named: "photo")

    func load(_ urlString: String?, into imageView: UIImageView) {

        imageView.removeLoader()
        imageView.image = nil

        guard let urlString = urlString,
              let url = NSURL(string: urlString) else {
            imageView.image = fallbackImage
            return
        }

        if let cached = cache.object(forKey: url) {
            imageView.image = cached
            return
        }

        // Show loader
        imageView.addLoader()

        URLSession.shared.dataTask(with: url as URL) { [weak self, weak imageView] data, _, error in
            DispatchQueue.main.async {
                imageView?.removeLoader()

                guard
                    let self = self,
                    let data = data,
                    let image = UIImage(data: data),
                    error == nil
                else {
                    imageView?.image = self?.fallbackImage
                    return
                }

                self.cache.setObject(image, forKey: url)
                imageView?.image = image
            }
        }.resume()
    }
}
