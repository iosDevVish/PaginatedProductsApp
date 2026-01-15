//
//  ProductDetailViewController.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import UIKit

final class ProductDetailViewController: UIViewController {

    var product: product!

    @IBOutlet weak var productDescription: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        productDescription.text = product.title
    }
    
    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
}
