//
//  ViewController.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import UIKit

final class ProductListViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    private let spinner = UIActivityIndicatorView(style: .large)
    
    private let viewModel = ProductListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        setupTable()
        bind()
        
        viewModel.loadInitial()
    }
    
    private func setupTable() {
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(
            UINib(nibName: "ProductTableViewCell", bundle: nil),
            forCellReuseIdentifier: "ProductTableViewCell"
        )
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 130
        
        view.addSubview(tableView)
        view.addSubview(spinner)
        
        spinner.center = view.center
    }
    
    private func bind() {
        viewModel.onStateChange = { [weak self] state in
            guard let self = self else { return }
            
            switch state {
                
            case .loading:
                self.spinner.startAnimating()
                
            case .loaded:
                self.spinner.stopAnimating()
                self.tableView.backgroundView = nil
                self.tableView.reloadData()
                
            case .empty:
                self.spinner.stopAnimating()
                self.showMessage("No products found")
                
            case .offline:
                self.spinner.stopAnimating()
                self.showRetry("No Internet connection")
                
            case .error(let msg):
                self.spinner.stopAnimating()
                self.showRetry(msg)
            }
        }
    }
    
    private func showMessage(_ text: String) {
        let label = UILabel(frame: view.bounds)
        label.textAlignment = .center
        label.text = text
        tableView.backgroundView = label
    }
    
    private func showRetry(_ text: String) {
        let button = UIButton(type: .system)
        button.setTitle("\(text)\nTap to Retry", for: .normal)
        button.titleLabel?.numberOfLines = 2
        button.addTarget(self, action: #selector(retry), for: .touchUpInside)
        tableView.backgroundView = button
    }
    
    @objc private func retry() {
        viewModel.loadInitial()
    }
}

extension ProductListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell",
                                                 for: indexPath) as! ProductTableViewCell
        
        let product = viewModel.products[indexPath.row]
        cell.configure(with: product)
        
        viewModel.fetchNextPageIfNeeded(index: indexPath.row)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let product = viewModel.products[indexPath.row]
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let detailVC = storyboard.instantiateViewController(
            withIdentifier: "ProductDetailViewController"
        ) as! ProductDetailViewController
        
        detailVC.product = product
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
}
