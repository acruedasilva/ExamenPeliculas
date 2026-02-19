//
//  DetailViewController.swift
//  examen
//
//  Created by Tardes on 17/2/26.
//

import UIKit

class DetailViewController: UIViewController {

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var tituloLabel: UILabel!
    @IBOutlet weak var plotLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var runtimeLabel: UILabel!
    @IBOutlet weak var countryLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var directorLabel: UILabel!
    
    var movie: Movie!
    var movieDetail: MovieDetail!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        navigationItem.title = movie.title
        
        Task {
            movieDetail = await ApiProvider.getMovieByTitle(imdbID: movie.imdbID)
            DispatchQueue.main.async {
                self.configureView()
            }
        }
    }
    
    func configureView() {
        posterImageView.loadFrom(url: movie.poster)
        tituloLabel.text = movieDetail.title
        plotLabel.text = movieDetail.plot
        yearLabel.text = movieDetail.year
        countryLabel.text = movieDetail.country
        runtimeLabel.text = movieDetail.runtime
        genreLabel.text = movieDetail.genre
        directorLabel.text = movieDetail.director
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
