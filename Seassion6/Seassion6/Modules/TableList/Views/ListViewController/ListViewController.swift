import UIKit

class ListViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!

    private var movies: [Movie] = []
    private var tableHandler: MoviesTableHandler!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        loadData()
        setupTableView()
    }

    private func setupNavigationBar() {
        title = "Movies List"
    }

    private func loadData() {
        movies = MoviesDataSource.allMovies
    }

    private func setupTableView() {

        tableHandler = MoviesTableHandler(
            movies: movies,
            viewController: self
        )

        tableView.dataSource = tableHandler
        tableView.delegate = tableHandler

        tableView.register(
            UINib(nibName: "ListTableViewCell", bundle: nil),
            forCellReuseIdentifier: "ListTableViewCell"
        )

        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
    }
}
