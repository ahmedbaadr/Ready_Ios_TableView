//
//  MoviesTableHandle.swift
//  Seassion6
//
//  Created by ahmed badr on 29/12/2025.
//

import UIKit

final class MoviesTableHandler: NSObject {

    private var movies: [Movie]
    private weak var viewController: UIViewController?

    init(
        movies: [Movie],
        viewController: UIViewController
    ) {
        self.movies = movies
        self.viewController = viewController
    }

    func updateMovies(_ movies: [Movie]) {
        self.movies = movies
    }
}

extension MoviesTableHandler: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return movies.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "ListTableViewCell",
            for: indexPath
        ) as? ListTableViewCell else {
            return UITableViewCell()
        }

        let movie = movies[indexPath.row]
        cell.configure(movie: movie)

        return cell
    }
}

extension MoviesTableHandler: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        let movie = movies[indexPath.row]

        let alert = UIAlertController(
            title: "Selected Movie",
            message: movie.title,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))

        viewController?.present(alert, animated: true)

        tableView.deselectRow(at: indexPath, animated: true)
    }
}
