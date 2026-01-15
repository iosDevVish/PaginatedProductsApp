//
//  ProductTableViewCell.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import UIKit

final class ProductTableViewCell: UITableViewCell {
    
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var descripition: UILabel!
    @IBOutlet weak var containerView: UIView!
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        containerView.layer.cornerRadius = 12
        containerView.clipsToBounds = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        productImage.image = nil
        productImage.removeLoader()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        containerView.frame = containerView.frame.inset(
            by: UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16)
        )
    }
    
    func configure(with product: product) {
        titleLabel.text = product.title
        priceLabel.text = "₹\(product.price)"
        descripition.text = product.description
        ImageLoader.shared.load(product.image, into: productImage)
    }
}

