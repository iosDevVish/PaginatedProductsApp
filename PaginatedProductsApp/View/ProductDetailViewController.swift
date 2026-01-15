//
//  ProductDetailViewController.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import UIKit

final class ProductDetailViewController: UIViewController {

    @IBOutlet weak var productDescription: UILabel!
    
    var product: product!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        productDescription.text = product.title
    }
    
    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
}
