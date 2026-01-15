//
//  UIImageView+Loader.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 15/01/26.
//

import Foundation
import UIKit

private let loaderTag = 9999

extension UIImageView {

    func addLoader() {
        let loader = UIActivityIndicatorView(style: .medium)
        loader.tag = loaderTag
        loader.translatesAutoresizingMaskIntoConstraints = false
        loader.startAnimating()

        addSubview(loader)

        NSLayoutConstraint.activate([
            loader.centerXAnchor.constraint(equalTo: centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    func removeLoader() {
        subviews
            .filter { $0.tag == loaderTag }
            .forEach { $0.removeFromSuperview() }
    }
}
