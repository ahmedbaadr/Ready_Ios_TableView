import Foundation

// MARK: - Movie Model
struct Movie {
    let id: Int
    let title: String
    let year: Int
    let genre: String
    let director: String
    let description: String
}

// MARK: - Movies Data Source
struct MoviesDataSource {
    
    /// استخدم هذه القائمة في الـ TableView
    static let allMovies: [Movie] = [
        // Action Movies
        Movie(
            id: 1,
            title: "The Dark Knight",
            year: 2008,
            genre: "Action",
            director: "Christopher Nolan",
            description: "Batman raises the stakes in his war on crime."
        ),
        Movie(
            id: 2,
            title: "Mad Max: Fury Road",
            year: 2015,
            genre: "Action",
            director: "George Miller",
            description: "A post-apocalyptic action adventure."
        ),
        Movie(
            id: 3,
            title: "John Wick",
            year: 2014,
            genre: "Action",
            director: "Chad Stahelski",
            description: "An ex-hitman comes out of retirement."
        ),
        
        // Drama Movies
        Movie(
            id: 4,
            title: "The Shawshank Redemption",
            year: 1994,
            genre: "Drama",
            director: "Frank Darabont",
            description: "Two imprisoned men bond over a number of years."
        ),
        Movie(
            id: 5,
            title: "Forrest Gump",
            year: 1994,
            genre: "Drama",
            director: "Robert Zemeckis",
            description: "The presidencies of Kennedy and Johnson unfold through the perspective of an Alabama man."
        ),
        Movie(
            id: 6,
            title: "The Godfather",
            year: 1972,
            genre: "Drama",
            director: "Francis Ford Coppola",
            description: "The aging patriarch of an organized crime dynasty transfers control to his reluctant son."
        ),
        
        // Comedy Movies
        Movie(
            id: 7,
            title: "The Grand Budapest Hotel",
            year: 2014,
            genre: "Comedy",
            director: "Wes Anderson",
            description: "A writer encounters the owner of an aging high-class hotel."
        ),
        Movie(
            id: 8,
            title: "Superbad",
            year: 2007,
            genre: "Comedy",
            director: "Greg Mottola",
            description: "Two co-dependent high school seniors are forced to deal with separation anxiety."
        ),
        Movie(
            id: 9,
            title: "The Hangover",
            year: 2009,
            genre: "Comedy",
            director: "Todd Phillips",
            description: "Three buddies wake up from a bachelor party in Las Vegas."
        ),
        
        // Sci-Fi Movies
        Movie(
            id: 10,
            title: "Inception",
            year: 2010,
            genre: "Sci-Fi",
            director: "Christopher Nolan",
            description: "A thief who steals corporate secrets through dream-sharing technology."
        ),
        Movie(
            id: 11,
            title: "Interstellar",
            year: 2014,
            genre: "Sci-Fi",
            director: "Christopher Nolan",
            description: "A team of explorers travel through a wormhole in space."
        ),
        Movie(
            id: 12,
            title: "The Matrix",
            year: 1999,
            genre: "Sci-Fi",
            director: "The Wachowskis",
            description: "A computer hacker learns about the true nature of his reality."
        ),
        
        // Horror Movies
        Movie(
            id: 13,
            title: "Get Out",
            year: 2017,
            genre: "Horror",
            director: "Jordan Peele",
            description: "A young African-American visits his white girlfriend's parents."
        ),
        Movie(
            id: 14,
            title: "A Quiet Place",
            year: 2018,
            genre: "Horror",
            director: "John Krasinski",
            description: "A family is forced to live in silence while hiding from creatures."
        ),
        Movie(
            id: 15,
            title: "The Conjuring",
            year: 2013,
            genre: "Horror",
            director: "James Wan",
            description: "Paranormal investigators help a family terrorized by a dark presence."
        ),
        
        // Animation Movies
        Movie(
            id: 16,
            title: "Toy Story",
            year: 1995,
            genre: "Animation",
            director: "John Lasseter",
            description: "A cowboy doll is profoundly threatened when a new spaceman figure arrives."
        ),
        Movie(
            id: 17,
            title: "Inside Out",
            year: 2015,
            genre: "Animation",
            director: "Pete Docter",
            description: "After young Riley is uprooted from her Midwest life, her emotions conflict."
        ),
        Movie(
            id: 18,
            title: "Spider-Man: Into the Spider-Verse",
            year: 2018,
            genre: "Animation",
            director: "Bob Persichetti",
            description: "Teen Miles Morales becomes Spider-Man of his reality."
        ),
        
        // Romance Movies
        Movie(
            id: 19,
            title: "The Notebook",
            year: 2004,
            genre: "Romance",
            director: "Nick Cassavetes",
            description: "A poor yet passionate young man falls in love with a rich young woman."
        ),
        Movie(
            id: 20,
            title: "La La Land",
            year: 2016,
            genre: "Romance",
            director: "Damien Chazelle",
            description: "While navigating their careers in Los Angeles, a pianist and an actress fall in love."
        )
    ]
    
    /// احصل على الأفلام حسب النوع
    static func movies(ofGenre genre: String) -> [Movie] {
        return allMovies.filter { $0.genre == genre }
    }
    
    /// احصل على كل الأنواع المتاحة
    static var allGenres: [String] {
        return Array(Set(allMovies.map { $0.genre })).sorted()
    }
}
