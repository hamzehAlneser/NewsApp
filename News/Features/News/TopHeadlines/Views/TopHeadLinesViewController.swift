//
//  TopHeadLinesViewController.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import UIKit

final class TopHeadLinesViewController: BaseViewController {
    
    // MARK: - Properties
    private let viewModel: HeadLinesViewModel
    
    //MARK: - Views
    private let tableView = UITableView()
    private let refreshControl = UIRefreshControl()
    
    // MARK: - Init
    init(viewModel: HeadLinesViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Top Headlines"
        view.backgroundColor = .background
        setupTableViewUI()
        setupTableViewConstraints()
        setupRefreshControl()
        bindViewModel()
        viewModel.fetchTopHeadlines()
    }
}

// MARK: - Setup UI
private extension TopHeadLinesViewController {
    
    func setupTableViewUI() {
        tableView.register(TopHeadlinesTableViewCell.self,
                           forCellReuseIdentifier: TopHeadlinesTableViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 300
        view.addSubview(tableView)
    }
    
    func setupRefreshControl() {
        refreshControl.addTarget(self, action: #selector(didPullToRefresh), for: .valueChanged)
        tableView.refreshControl = refreshControl
    }
    
    @objc func didPullToRefresh() {
        viewModel.fetchTopHeadlines()
    }
}

// MARK: - Setup Constraints
private extension TopHeadLinesViewController {
    
    func setupTableViewConstraints() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
}

// MARK: - Bindings
private extension TopHeadLinesViewController {
    
    func bindViewModel() {
        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                guard let self else { return }
                if isLoading && !self.refreshControl.isRefreshing {
                    self.showLoader()
                } else {
                    self.hideLoader()
                    if self.refreshControl.isRefreshing {
                        self.refreshControl.endRefreshing()
                    }
                }
            }
            .store(in: &cancellables)
        
        viewModel.$articles
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self else { return }
                self.tableView.reloadData()
            }
            .store(in: &cancellables)
        
        viewModel.$errorMessage
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                guard let self,
                      let error,
                      !error.isEmpty else { return }
                self.showErrorAlert(message: error)
            }
            .store(in: &cancellables)
    }
}

// MARK: - TableView Delegate/DataSource
extension TopHeadLinesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.articles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: TopHeadlinesTableViewCell.identifier,
            for: indexPath) as? TopHeadlinesTableViewCell else { return UITableViewCell() }
        let article = viewModel.articles[indexPath.row]
        cell.configure(with: article)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        viewModel.didSelectArticle(index: indexPath.row)
    }
}
