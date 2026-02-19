//
//  ViewController.swift
//  examen
//
//  Created by Tardes on 16/2/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UISearchBarDelegate {

    
    var apiData: Array<Movie> = []
    @IBOutlet weak var apiTableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        apiTableView.dataSource = self
        
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.delegate = self
        navigationItem.searchController = searchController
        
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        apiData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = apiTableView.dequeueReusableCell(withIdentifier: "Api Cell", for: indexPath) as! ApiTableViewCell
        let data = apiData[indexPath.row]
        cell.configure(with: data)
        return cell
    }

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
        } else if searchText.count > 5 {
            cargarPeliculas(title: searchText)
        }
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        apiData = []
        apiTableView.reloadData()
    }
    
    private func cargarPeliculas(title: String) {
        Task {
            apiData = await ApiProvider.getMovies(title: title)
            DispatchQueue.main.async {
                self.apiTableView.reloadData()
            }
        }
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let detailVC = segue.destination as! DetailViewController
        let indexPath = apiTableView.indexPathForSelectedRow!
        let movie = apiData[indexPath.row]
        detailVC.movie = movie
    }
    
}

