module MovieList exposing (movies)

import Genre
import Movie exposing (Movie, WatchState(..), date)


{-| Movie data as written below: genres are plain lowercase strings.
-}
type alias Entry =
    { title : String
    , url : String
    , img : String
    , year : Int
    , runtime : Int
    , genres : List String
    , watched : WatchState
    , nsfw : Bool
    }


toMovie : Entry -> Movie
toMovie e =
    { title = e.title
    , url = e.url
    , img = e.img
    , year = e.year
    , runtime = e.runtime
    , genres = Genre.fromFlatList e.genres
    , watched = e.watched
    , nsfw = e.nsfw
    }


movies : List Movie
movies =
    List.map toMovie entries


entries : List Entry
entries =
    [ { title = "Spring"
      , url = "http://www.imdb.com/title/tt3395184"
      , img = "spring.jpg"
      , year = 2014
      , runtime = 109
      , genres = [ "comedy", "horror", "romance" ]
      , watched = Watched (date 2017 10 5)
      , nsfw = True
      }
    , { title = "Cool Hand Luke"
      , url = "http://www.imdb.com/title/tt0061512"
      , img = "cool-hand-luke.jpg"
      , year = 1967
      , runtime = 126
      , genres = [ "crime", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Hidden"
      , url = "http://www.imdb.com/title/tt0093185/"
      , img = "the-hidden.jpg"
      , year = 1987
      , runtime = 96
      , genres = [ "action", "crime", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Tombstone"
      , url = "http://www.imdb.com/title/tt0108358/"
      , img = "tombstone.jpg"
      , year = 1993
      , runtime = 130
      , genres = [ "action", "drama", "history", "western" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Collateral"
      , url = "http://www.imdb.com/title/tt0369339/"
      , img = "collateral.jpg"
      , year = 2004
      , runtime = 120
      , genres = [ "crime", "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Roman Holiday"
      , url = "http://www.imdb.com/title/tt0046250/"
      , img = "roman-holiday.jpg"
      , year = 1953
      , runtime = 118
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Magnificent Seven"
      , url = "http://www.imdb.com/title/tt0054047/"
      , img = "the-magnificent-seven.jpg"
      , year = 1960
      , runtime = 128
      , genres = [ "action", "adventure", "western" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Sanjuro"
      , url = "http://www.imdb.com/title/tt0056443/"
      , img = "sanjuro.jpg"
      , year = 1962
      , runtime = 96
      , genres = [ "action", "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Birds"
      , url = "http://www.imdb.com/title/tt0056869/"
      , img = "the-birds.jpg"
      , year = 1963
      , runtime = 119
      , genres = [ "horror" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Dr. Strangelove or: How I Learned to Stop Worrying and Love the Bomb"
      , url = "http://www.imdb.com/title/tt0057012/"
      , img = "dr-strangelove.jpg"
      , year = 1964
      , runtime = 95
      , genres = [ "comedy", "war" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "A Clockwork Orange"
      , url = "http://www.imdb.com/title/tt0066921/"
      , img = "clockwork-orange.jpg"
      , year = 1971
      , runtime = 136
      , genres = [ "crime", "drama", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Andromeda Strain"
      , url = "http://www.imdb.com/title/tt0066769/"
      , img = "andromeda-strain.jpg"
      , year = 1971
      , runtime = 131
      , genres = [ "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Enter the Dragon"
      , url = "http://www.imdb.com/title/tt0070034/"
      , img = "enter-the-dragon.jpg"
      , year = 1973
      , runtime = 102
      , genres = [ "action", "crime", "drama" ]
      , watched = Watched (date 2017 11 30)
      , nsfw = False
      }
    , { title = "The Sting"
      , url = "http://www.imdb.com/title/tt0070735/"
      , img = "the-sting.jpg"
      , year = 1973
      , runtime = 129
      , genres = [ "comedy", "crime", "drama" ]
      , watched = Watched (date 2024 5 3)
      , nsfw = False
      }
    , { title = "Westworld"
      , url = "http://www.imdb.com/title/tt0070909/"
      , img = "westworld.jpg"
      , year = 1973
      , runtime = 88
      , genres = [ "action", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Death Race 2000"
      , url = "http://www.imdb.com/title/tt0072856/"
      , img = "death-race-2000.jpg"
      , year = 1975
      , runtime = 80
      , genres = [ "action", "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Monty Python and the Holy Grail"
      , url = "http://www.imdb.com/title/tt0071853/"
      , img = "monty-pythond-holy-grail.jpg"
      , year = 1975
      , runtime = 91
      , genres = [ "adventure", "comedy", "fantasy" ]
      , watched = Watched (date 2026 2 6)
      , nsfw = False
      }
    , { title = "The Jerk"
      , url = "http://www.imdb.com/title/tt0079367/"
      , img = "the-jerk.jpg"
      , year = 1979
      , runtime = 94
      , genres = [ "comedy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Super Fuzz"
      , url = "http://www.imdb.com/title/tt0082924/"
      , img = "super-fuzz.jpg"
      , year = 1980
      , runtime = 97
      , genres = [ "action", "comedy", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Natural"
      , url = "http://www.imdb.com/title/tt0087781/"
      , img = "the-natural.jpg"
      , year = 1984
      , runtime = 138
      , genres = [ "drama", "sport" ]
      , watched = Watched (date 2019 6 10)
      , nsfw = False
      }
    , { title = "The Adventures of Buckaroo Banzai Across the 8th Dimension"
      , url = "http://www.imdb.com/title/tt0086856/"
      , year = 1984
      , img = "buckaroo-banzai.jpg"
      , runtime = 103
      , genres = [ "adventure", "comedy", "romance" ]
      , watched = Watched (date 2015 5 20)
      , nsfw = False
      }
    , { title = "Better Off Dead…"
      , url = "http://www.imdb.com/title/tt0088794/"
      , img = "better-off-dead.jpg"
      , year = 1985
      , runtime = 97
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Brazil"
      , url = "http://www.imdb.com/title/tt0088846/"
      , img = "brazil.jpg"
      , year = 1985
      , runtime = 132
      , genres = [ "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Last Dragon"
      , url = "http://www.imdb.com/title/tt0089461/"
      , img = "the-last-dragon.jpg"
      , year = 1985
      , runtime = 109
      , genres = [ "action", "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Spies Like Us"
      , url = "http://www.imdb.com/title/tt0090056/"
      , img = "spies-like-us.jpg"
      , year = 1985
      , runtime = 102
      , genres = [ "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Big Trouble in Little China"
      , url = "http://www.imdb.com/title/tt0090728/"
      , img = "big-trouble-little-china.jpg"
      , year = 1986
      , runtime = 99
      , genres = [ "action", "adventure", "comedy" ]
      , watched = Watched (date 2019 8 30)
      , nsfw = False
      }
    , { title = "The Golden Child"
      , url = "http://www.imdb.com/title/tt0091129/"
      , img = "the-golden-child.jpg"
      , year = 1986
      , runtime = 94
      , genres = [ "action", "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Evil Dead II"
      , url = "http://www.imdb.com/title/tt0092991/"
      , img = "evil-dead-2.jpg"
      , year = 1987
      , runtime = 84
      , genres = [ "comedy", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Raising Arizona"
      , url = "http://www.imdb.com/title/tt0093822/"
      , img = "raising-arizona.jpg"
      , year = 1987
      , runtime = 94
      , genres = [ "comedy", "crime", "drama" ]
      , watched = Watched (date 2019 7 8)
      , nsfw = False
      }
    , { title = "Akira"
      , url = "http://www.imdb.com/title/tt0094625/"
      , img = "akira.jpg"
      , year = 1988
      , runtime = 124
      , genres = [ "animation", "action", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Serpent and the Rainbow"
      , url = "http://www.imdb.com/title/tt0096071/"
      , img = "serpent-rainbow.jpg"
      , year = 1988
      , runtime = 98
      , genres = [ "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "They Live"
      , url = "http://www.imdb.com/title/tt0096256/"
      , img = "they-live.jpg"
      , year = 1988
      , runtime = 93
      , genres = [ "action", "horror", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Willow"
      , url = "http://www.imdb.com/title/tt0096446/"
      , img = "willow.jpg"
      , year = 1988
      , runtime = 126
      , genres = [ "action", "adventure", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "UHF"
      , url = "http://www.imdb.com/title/tt0098546/"
      , img = "uhf.jpg"
      , year = 1989
      , runtime = 97
      , genres = [ "comedy" ]
      , watched = Watched (date 2016 1 14)
      , nsfw = False
      }
    , { title = "Nothing But Trouble"
      , url = "http://www.imdb.com/title/tt0102558/"
      , img = "nothing-but-trouble.jpg"
      , year = 1991
      , runtime = 94
      , genres = [ "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Army of Darkness"
      , url = "http://www.imdb.com/title/tt0106308/"
      , img = "army-of-darkness.jpg"
      , year = 1992
      , runtime = 81
      , genres = [ "comedy", "fantasy", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Captain Ron"
      , url = "http://www.imdb.com/title/tt0103924/"
      , img = "captain-ron.jpg"
      , year = 1992
      , runtime = 90
      , genres = [ "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Meteor Man"
      , url = "http://www.imdb.com/title/tt0107563/"
      , img = "meteor-man.jpg"
      , year = 1993
      , runtime = 100
      , genres = [ "action", "comedy", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Stargate"
      , url = "http://www.imdb.com/title/tt0111282/"
      , img = "stargate.jpg"
      , year = 1994
      , runtime = 121
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Congo"
      , url = "http://www.imdb.com/title/tt0112715/"
      , img = "congo.jpg"
      , year = 1995
      , runtime = 109
      , genres = [ "action", "adventure", "mystery" ]
      , watched = Watched (date 2016 7 28)
      , nsfw = False
      }
    , { title = "Twelve Monkeys"
      , url = "http://www.imdb.com/title/tt0114746/"
      , img = "12-monkeys.jpg"
      , year = 1995
      , runtime = 129
      , genres = [ "mystery", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Usual Suspects"
      , url = "http://www.imdb.com/title/tt0114814/"
      , img = "usual-suspects.jpg"
      , year = 1995
      , runtime = 106
      , genres = [ "crime", "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Breakdown"
      , url = "http://www.imdb.com/title/tt0118771/"
      , img = "breakdown.jpg"
      , year = 1997
      , runtime = 93
      , genres = [ "crime", "drama", "mystery" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Contact"
      , url = "http://www.imdb.com/title/tt0118884/"
      , img = "contact.jpg"
      , year = 1997
      , runtime = 150
      , genres = [ "drama", "mystery", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "L.A. Confidential"
      , url = "http://www.imdb.com/title/tt0119488/"
      , img = "l-a-confidential.jpg"
      , year = 1997
      , runtime = 138
      , genres = [ "crime", "drama", "mystery" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Suicide Kings"
      , url = "http://www.imdb.com/title/tt0120241/"
      , img = "suicide-kings.jpg"
      , year = 1997
      , runtime = 106
      , genres = [ "comedy", "drama", "mystery" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Dark City"
      , url = "http://www.imdb.com/title/tt0118929/"
      , img = "dark-city.jpg"
      , year = 1998
      , runtime = 100
      , genres = [ "drama", "fantasy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Fallen"
      , url = "http://www.imdb.com/title/tt0119099/"
      , img = "fallen.jpg"
      , year = 1998
      , runtime = 124
      , genres = [ "action", "crime", "drama", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Negotiator"
      , url = "http://www.imdb.com/title/tt0120768/"
      , img = "negotiater.jpg"
      , year = 1998
      , runtime = 140
      , genres = [ "action", "crime", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Ronin"
      , url = "http://www.imdb.com/title/tt0122690/"
      , img = "ronin.jpg"
      , year = 1998
      , runtime = 122
      , genres = [ "action", "adventure", "crime" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Rushmore"
      , url = "http://www.imdb.com/title/tt0128445/"
      , img = "rushmore.jpg"
      , year = 1998
      , runtime = 93
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "What Dreams May Come"
      , url = "http://www.imdb.com/title/tt0120889/"
      , img = "what-dreams-may-come.jpg"
      , year = 1998
      , runtime = 113
      , genres = [ "drama", "fantasy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Who Am I?"
      , url = "http://www.imdb.com/title/tt0127357/"
      , img = "who-am-i.jpg"
      , year = 1998
      , runtime = 108
      , genres = [ "action", "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Being John Malkovich"
      , url = "http://www.imdb.com/title/tt0120601/"
      , img = "malkovich.jpg"
      , year = 1999
      , runtime = 112
      , genres = [ "comedy", "drama", "fantasy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Boondock Saints"
      , url = "http://www.imdb.com/title/tt0144117/"
      , img = "boondock-saints.jpg"
      , year = 1999
      , runtime = 108
      , genres = [ "action", "crime", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Finding Forrester"
      , url = "http://www.imdb.com/title/tt0181536/"
      , img = "finding-forrester.jpg"
      , year = 2000
      , runtime = 136
      , genres = [ "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Men of Honor"
      , url = "http://www.imdb.com/title/tt0203019/"
      , img = "men-of-honor.jpg"
      , year = 2000
      , runtime = 129
      , genres = [ "biography", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Sexy Beast"
      , url = "http://www.imdb.com/title/tt0203119/"
      , year = 2000
      , img = "sexy-beast.jpg"
      , runtime = 89
      , genres = [ "crime", "thriller" ]
      , watched = Watched (date 2015 9 3)
      , nsfw = False
      }
    , { title = "Snatch."
      , url = "http://www.imdb.com/title/tt0208092/"
      , img = "snatch.jpg"
      , year = 2000
      , runtime = 102
      , genres = [ "comedy", "crime" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Frailty"
      , url = "http://www.imdb.com/title/tt0264616/"
      , img = "fraility.jpg"
      , year = 2001
      , runtime = 100
      , genres = [ "crime", "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "K-Pax"
      , url = "http://www.imdb.com/title/tt0272152/"
      , img = "kpax.jpg"
      , year = 2001
      , runtime = 120
      , genres = [ "drama", "sci-fi" ]
      , watched = Watched (date 2016 9 30)
      , nsfw = False
      }
    , { title = "Mulholland Drive"
      , url = "http://www.imdb.com/title/tt0166924/"
      , img = "mulholland-drive.jpg"
      , year = 2001
      , runtime = 147
      , genres = [ "drama", "mystery", "thriller", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Death to Smoochy"
      , url = "http://www.imdb.com/title/tt0266452/"
      , year = 2002
      , img = "death-to-smoochy.jpg"
      , runtime = 109
      , genres = [ "comedy", "crime", "drama" ]
      , watched = Watched (date 2014 10 10)
      , nsfw = False
      }
    , { title = "Equilibrium"
      , url = "http://www.imdb.com/title/tt0238380/"
      , img = "equilibrium.jpg"
      , year = 2002
      , runtime = 107
      , genres = [ "action", "drama", "sci-fi" ]
      , watched = Watched (date 2016 4 27)
      , nsfw = False
      }
    , { title = "Gangs of New York"
      , url = "http://www.imdb.com/title/tt0217505/"
      , img = "gangs-new-york.jpg"
      , year = 2002
      , runtime = 167
      , genres = [ "crime", "drama", "history" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Pianist"
      , url = "http://www.imdb.com/title/tt0253474/"
      , img = "pianist.jpg"
      , year = 2002
      , runtime = 150
      , genres = [ "biography", "drama", "war" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Open Water"
      , url = "http://www.imdb.com/title/tt0374102/"
      , img = "open-water.jpg"
      , year = 2003
      , runtime = 79
      , genres = [ "biography", "drama", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Ong-bak"
      , url = "http://www.imdb.com/title/tt0368909/"
      , year = 2003
      , img = "ong-bak.jpg"
      , runtime = 105
      , genres = [ "action", "thriller" ]
      , watched = Watched (date 2014 12 5)
      , nsfw = False
      }
    , { title = "Primer"
      , url = "http://www.imdb.com/title/tt0390384/"
      , img = "primer.jpg"
      , year = 2004
      , runtime = 77
      , genres = [ "drama", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Æon Flux"
      , url = "http://www.imdb.com/title/tt0402022/"
      , img = "aeon-flux.jpg"
      , year = 2005
      , runtime = 93
      , genres = [ "action", "sci-fi" ]
      , watched = Watched (date 2018 2 22)
      , nsfw = False
      }
    , { title = "The Descent"
      , url = "http://www.imdb.com/title/tt0435625/"
      , img = "descent.jpg"
      , year = 2005
      , runtime = 99
      , genres = [ "adventure", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Derailed"
      , url = "http://www.imdb.com/title/tt0398017/"
      , img = "derailed.jpg"
      , year = 2005
      , runtime = 108
      , genres = [ "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Brick"
      , url = "http://www.imdb.com/title/tt0393109/"
      , img = "brick.jpg"
      , year = 2005
      , runtime = 110
      , genres = [ "crime", "drama", "mystery" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Lucky Number Slevin"
      , url = "http://www.imdb.com/title/tt0425210/"
      , img = "lucky-number-slevin.jpg"
      , year = 2006
      , runtime = 110
      , genres = [ "crime", "drama", "mystery" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Prestige"
      , url = "http://www.imdb.com/title/tt0482571/"
      , img = "prestige.jpg"
      , year = 2006
      , runtime = 130
      , genres = [ "drama", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Stranger Than Fiction"
      , url = "http://www.imdb.com/title/tt0420223/"
      , img = "stranger-than-fiction.jpg"
      , year = 2006
      , runtime = 113
      , genres = [ "comedy", "drama", "fantasy" ]
      , watched = Watched (date 2017 10 26)
      , nsfw = False
      }
    , { title = "Hot Fuzz"
      , url = "http://www.imdb.com/title/tt0425112/"
      , img = "hot-fuzz.jpg"
      , year = 2007
      , runtime = 121
      , genres = [ "action", "comedy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "I Am Legend (Director’s Cut)"
      , url = "http://www.imdb.com/title/tt0480249/"
      , img = "i-am-legend.jpg"
      , year = 2007
      , runtime = 101
      , genres = [ "drama", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Mongol: The Rise of Genghis Khan"
      , url = "http://www.imdb.com/title/tt0416044/"
      , img = "mongol.jpg"
      , year = 2007
      , runtime = 126
      , genres = [ "adventure", "biography", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Timecrimes"
      , url = "http://www.imdb.com/title/tt0480669/"
      , img = "timecrimes.jpg"
      , year = 2007
      , runtime = 92
      , genres = [ "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Shoot 'Em Up"
      , url = "http://www.imdb.com/title/tt0465602/"
      , img = "shoot-em-up.jpg"
      , year = 2007
      , runtime = 86
      , genres = [ "action", "comedy", "crime" ]
      , watched = Watched (date 2014 11 21)
      , nsfw = False
      }
    , { title = "The Brothers Bloom"
      , url = "http://www.imdb.com/title/tt0844286/"
      , img = "brothers-bloom.jpg"
      , year = 2008
      , runtime = 114
      , genres = [ "adventure", "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "In Bruges"
      , url = "http://www.imdb.com/title/tt0780536/"
      , img = "in-bruges.jpg"
      , year = 2008
      , runtime = 107
      , genres = [ "comedy", "crime", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "It Might Get Loud"
      , url = "http://www.imdb.com/title/tt1229360/"
      , img = "it-might-get-loud.jpg"
      , year = 2008
      , runtime = 98
      , genres = [ "documentary", "music" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Let the Right One In"
      , url = "http://www.imdb.com/title/tt1139797/"
      , img = "let-the-right-one-in.jpg"
      , year = 2008
      , runtime = 115
      , genres = [ "drama", "horror", "romance" ]
      , watched = Watched (date 2016 10 27)
      , nsfw = False
      }
    , { title = "Synecdoche New York"
      , url = "http://www.imdb.com/title/tt0383028/"
      , img = "synecdoche-new-york.jpg"
      , year = 2008
      , runtime = 124
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Case 39"
      , url = "http://www.imdb.com/title/tt0795351/"
      , year = 2009
      , img = "case-39.jpg"
      , runtime = 109
      , genres = [ "horror", "mystery", "thriller" ]
      , watched = Watched (date 2014 12 18)
      , nsfw = False
      }
    , { title = "Dead Snow"
      , url = "http://www.imdb.com/title/tt1278340/"
      , img = "dead-snow.jpg"
      , year = 2009
      , runtime = 91
      , genres = [ "comedy", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Wild Hunt"
      , url = "http://www.imdb.com/title/tt1493886"
      , img = "the-wild-hunt.jpg"
      , year = 2009
      , runtime = 96
      , genres = [ "drama", "thriller", "horror" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Zombieland"
      , url = "http://www.imdb.com/title/tt1156398/"
      , year = 2009
      , img = "zombieland.jpg"
      , runtime = 88
      , genres = [ "adventure", "comedy", "horror" ]
      , watched = Watched (date 2014 10 24)
      , nsfw = False
      }
    , { title = "Babies"
      , url = "http://www.imdb.com/title/tt1020938/"
      , img = "babies.jpg"
      , year = 2010
      , runtime = 79
      , genres = [ "documentary" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Tucker and Dale vs. Evil"
      , url = "http://www.imdb.com/title/tt1465522/"
      , img = "tucker-and-dale.jpg"
      , year = 2010
      , runtime = 89
      , genres = [ "comedy", "horror" ]
      , watched = Watched (date 2017 8 31)
      , nsfw = False
      }
    , { title = "Sanctum"
      , url = "http://www.imdb.com/title/tt0881320/"
      , year = 2011
      , img = "sanctum.jpg"
      , runtime = 108
      , genres = [ "adventure", "drama", "thriller" ]
      , watched = Watched (date 2014 11 7)
      , nsfw = False
      }
    , { title = "The Adjustment Bureau"
      , url = "http://www.imdb.com/title/tt1385826/"
      , img = "adjustment-bureau.jpg"
      , year = 2011
      , runtime = 106
      , genres = [ "romance", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Argo"
      , url = "http://www.imdb.com/title/tt1024648/"
      , img = "argo.jpg"
      , year = 2012
      , runtime = 120
      , genres = [ "drama", "history", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Cabin in the Woods"
      , url = "http://www.imdb.com/title/tt1259521/"
      , img = "cabin-in-the-woods.jpg"
      , year = 2012
      , runtime = 95
      , genres = [ "horror", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Iron Sky"
      , url = "http://www.imdb.com/title/tt1034314/"
      , img = "iron-sky.jpg"
      , year = 2012
      , runtime = 93
      , genres = [ "action", "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Life of Pi"
      , url = "http://www.imdb.com/title/tt0454876/"
      , img = "life-of-pi.jpg"
      , year = 2012
      , runtime = 127
      , genres = [ "adventure", "drama", "fantasy" ]
      , watched = Watched (date 2025 11 7)
      , nsfw = False
      }
    , { title = "Safety Not Guaranteed"
      , url = "http://www.imdb.com/title/tt1862079/"
      , year = 2012
      , img = "safety-not-guaranteed.jpg"
      , runtime = 86
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Watched (date 2015 6 18)
      , nsfw = False
      }
    , { title = "Upstream Color"
      , url = "http://www.imdb.com/title/tt2084989/"
      , img = "upstream-color.jpg"
      , year = 2013
      , runtime = 96
      , genres = [ "drama", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Way Way Back"
      , url = "http://www.imdb.com/title/tt1727388/"
      , img = "way-way-back.jpg"
      , year = 2013
      , runtime = 103
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Whiplash"
      , url = "http://www.imdb.com/title/tt2582802/"
      , img = "whiplash.jpg"
      , year = 2014
      , runtime = 107
      , genres = [ "drama", "music" ]
      , watched = Watched (date 2015 9 24)
      , nsfw = False
      }
    , { title = "The Conjuring"
      , url = "http://www.imdb.com/title/tt1457767/"
      , img = "the-conjuring.jpg"
      , year = 2014
      , runtime = 112
      , genres = [ "horror" ]
      , watched = Watched (date 2015 10 22)
      , nsfw = False
      }
    , { title = "Parallels"
      , url = "http://www.imdb.com/title/tt3479316/"
      , img = "Parallels.jpg"
      , year = 2015
      , runtime = 83
      , genres = [ "action", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Repo Man"
      , url = "http://www.imdb.com/title/tt0087995/"
      , img = "repo-man.jpg"
      , year = 1984
      , runtime = 93
      , genres = [ "comedy", "crime", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "It's a Mad, Mad, Mad, Mad World"
      , url = "http://www.imdb.com/title/tt0057193/"
      , img = "mad-mad-world.jpg"
      , year = 1963
      , runtime = 205
      , genres = [ "action", "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "John Wick"
      , url = "http://www.imdb.com/title/tt2911666/"
      , img = "john-wick.jpg"
      , year = 2014
      , runtime = 101
      , genres = [ "action", "crime", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "10 Cloverfield Lane"
      , url = "http://www.imdb.com/title/tt1179933/"
      , img = "10-cloverfield-lane.jpg"
      , year = 2016
      , runtime = 104
      , genres = [ "drama", "horror", "mystery" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Hell or High Water"
      , url = "http://www.imdb.com/title/tt2582782/"
      , img = "hell-or-high-water.jpg"
      , year = 2016
      , runtime = 102
      , genres = [ "drama", "crime", "thriller" ]
      , watched = Watched (date 2021 1 8)
      , nsfw = False
      }
    , { title = "Eternal Sunshine of the Spotless Mind"
      , url = "http://www.imdb.com/title/tt0338013/"
      , img = "eternal-sunshine.jpg"
      , year = 2004
      , runtime = 108
      , genres = [ "drama", "romance", "sci-fi" ]
      , watched = Watched (date 2021 2 5)
      , nsfw = False
      }
    , { title = "Gladiator"
      , url = "http://www.imdb.com/title/tt0172495/"
      , img = "gladiator.jpg"
      , year = 2000
      , runtime = 155
      , genres = [ "drama", "action", "adventure" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Psycho"
      , url = "http://www.imdb.com/title/tt0054215/"
      , img = "psycho.jpg"
      , year = 1960
      , runtime = 109
      , genres = [ "horror", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Earth Girls Are Easy"
      , url = "http://www.imdb.com/title/tt0097257/"
      , img = "earth-girls.jpg"
      , year = 1988
      , runtime = 100
      , genres = [ "comedy", "musical", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Tapeheads"
      , url = "http://www.imdb.com/title/tt0096223/"
      , img = "tapeheads.jpg"
      , year = 1988
      , runtime = 93
      , genres = [ "music", "comedy" ]
      , watched = Watched (date 2018 1 25)
      , nsfw = False
      }
    , { title = "Boyhood"
      , url = "http://www.imdb.com/title/tt1065073/"
      , img = "boyhood.jpg"
      , year = 2014
      , runtime = 165
      , genres = [ "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Road Within"
      , url = "http://www.imdb.com/title/tt2962876/"
      , img = "road-within.jpg"
      , year = 2014
      , runtime = 100
      , genres = [ "drama", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Son of Rambow"
      , url = "http://www.imdb.com/title/tt0845046/"
      , img = "son-of-rambow.jpg"
      , year = 2007
      , runtime = 95
      , genres = [ "comedy", "adventure" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "My Blue Heaven"
      , url = "http://www.imdb.com/title/tt0100212/"
      , img = "my-blue-heaven.jpg"
      , year = 1990
      , runtime = 97
      , genres = [ "comedy", "action" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Dudes & Dragons"
      , url = "http://www.imdb.com/title/tt2170369/"
      , img = "dudes-dragons.jpg"
      , year = 2015
      , runtime = 122
      , genres = [ "comedy", "adventure" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Donnie Darko"
      , url = "http://www.imdb.com/title/tt0246578/"
      , img = "donnie-darko.jpg"
      , year = 2001
      , runtime = 113
      , genres = [ "drama", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Hors De Prix"
      , url = "https://www.imdb.com/title/tt0482088/"
      , img = "horsdeprix.jpg"
      , year = 2006
      , runtime = 106
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Raid"
      , url = "https://www.imdb.com/title/tt1899353/"
      , img = "the-raid.jpg"
      , year = 2011
      , runtime = 101
      , genres = [ "action", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Ip Man"
      , url = "https://www.imdb.com/title/tt1220719/"
      , img = "ip-man.jpg"
      , year = 2008
      , runtime = 106
      , genres = [ "action", "biography", "drama" ]
      , watched = Watched (date 2020 12 4)
      , nsfw = False
      }
    , { title = "Bubba Ho Tep"
      , url = "https://www.imdb.com/title/tt0281686/"
      , img = "bubba-ho-tep.jpg"
      , year = 2002
      , runtime = 92
      , genres = [ "comedy", "fantasy", "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Time Bandits"
      , url = "https://www.imdb.com/title/tt0081633/"
      , img = "time-bandits.jpg"
      , year = 1981
      , runtime = 110
      , genres = [ "comedy", "fantasy", "adventure" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Starsky & Hutch"
      , url = "https://www.imdb.com/title/tt0335438/"
      , img = "starsky-and-hutch.jpg"
      , year = 2004
      , runtime = 101
      , genres = [ "action", "comedy", "crime" ]
      , watched = Watched (date 2021 3 5)
      , nsfw = False
      }
    , { title = "Scott Pilgrim vs. the World"
      , url = "https://www.imdb.com/title/tt0446029/"
      , img = "scott-pilgrim-vs-the-world.jpg"
      , year = 2010
      , runtime = 112
      , genres = [ "action", "comedy", "fantasy" ]
      , watched = Watched (date 2021 4 2)
      , nsfw = False
      }
    , { title = "GoldenEye"
      , url = "https://www.imdb.com/title/tt0113189/"
      , img = "goldeneye.jpg"
      , year = 1995
      , runtime = 130
      , genres = [ "action", "adventure", "thriller" ]
      , watched = Watched (date 2021 5 7)
      , nsfw = False
      }
    , { title = "30 Minutes or Less"
      , url = "https://www.imdb.com/title/tt1622547/"
      , img = "30-minutes-or-less.jpg"
      , year = 2011
      , runtime = 83
      , genres = [ "action", "comedy", "crime" ]
      , watched = Watched (date 2021 6 11)
      , nsfw = False
      }
    , { title = "Midnight Special"
      , url = "https://www.imdb.com/title/tt2649554/"
      , img = "midnight-special.jpg"
      , year = 2016
      , runtime = 112
      , genres = [ "drama", "mystery", "sci-fi" ]
      , watched = Watched (date 2021 7 2)
      , nsfw = False
      }
    , { title = "Moonrise Kingdom"
      , url = "https://www.imdb.com/title/tt1748122/"
      , img = "moonrise-kingdom.jpg"
      , year = 2012
      , runtime = 95
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Watched (date 2021 8 5)
      , nsfw = False
      }
    , { title = "Rango"
      , url = "https://www.imdb.com/title/tt1192628/"
      , img = "rango.jpg"
      , year = 2011
      , runtime = 107
      , genres = [ "animation", "adventure", "comedy" ]
      , watched = Watched (date 2021 9 3)
      , nsfw = False
      }
    , { title = "Talladega Nights: The Ballad of Ricky Bobby"
      , url = "https://www.imdb.com/title/tt0415306/"
      , img = "talladega-nights-the-ballad-of-ricky-bobby.jpg"
      , year = 2006
      , runtime = 110
      , genres = [ "comedy", "sport" ]
      , watched = Watched (date 2021 10 1)
      , nsfw = False
      }
    , { title = "Mystery Men"
      , url = "https://www.imdb.com/title/tt0132347/"
      , img = "mystery-men.jpg"
      , year = 1999
      , runtime = 116
      , genres = [ "action", "comedy", "fantasy" ]
      , watched = Watched (date 2021 11 5)
      , nsfw = False
      }
    , { title = "A Knight's Tale"
      , url = "https://www.imdb.com/title/tt0183790/"
      , img = "a-knight-s-tale.jpg"
      , year = 2001
      , runtime = 132
      , genres = [ "action", "adventure", "romance" ]
      , watched = Watched (date 2021 12 3)
      , nsfw = False
      }
    , { title = "Last Action Hero"
      , url = "https://www.imdb.com/title/tt0107362/"
      , img = "last-action-hero.jpg"
      , year = 1993
      , runtime = 130
      , genres = [ "action", "adventure", "comedy" ]
      , watched = Watched (date 2022 1 7)
      , nsfw = False
      }
    , { title = "Willy Wonka & the Chocolate Factory"
      , url = "https://www.imdb.com/title/tt0067992/"
      , img = "willy-wonka-and-the-chocolate-factory.jpg"
      , year = 1971
      , runtime = 100
      , genres = [ "comedy", "fantasy", "musical" ]
      , watched = Watched (date 2022 2 4)
      , nsfw = False
      }
    , { title = "Big Fish"
      , url = "https://www.imdb.com/title/tt0319061/"
      , img = "big-fish.png"
      , year = 2003
      , runtime = 120
      , genres = [ "adventure", "drama", "fantasy" ]
      , watched = Watched (date 2022 3 4)
      , nsfw = False
      }
    , { title = "Contagion"
      , url = "https://www.imdb.com/title/tt1598778/"
      , img = "contagion.jpg"
      , year = 2011
      , runtime = 106
      , genres = [ "drama", "thriller" ]
      , watched = Watched (date 2022 4 1)
      , nsfw = False
      }
    , { title = "Flightplan"
      , url = "https://www.imdb.com/title/tt0408790/"
      , img = "flightplan.jpg"
      , year = 2005
      , runtime = 94
      , genres = [ "drama", "mystery", "thriller" ]
      , watched = Watched (date 2022 5 6)
      , nsfw = False
      }
    , { title = "Total Recall"
      , url = "https://www.imdb.com/title/tt1386703/"
      , img = "total-recall.jpg"
      , year = 2012
      , runtime = 118
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Watched (date 2022 6 10)
      , nsfw = False
      }
    , { title = "The Imitation Game"
      , url = "https://www.imdb.com/title/tt2084970/"
      , img = "the-imitation-game.png"
      , year = 2014
      , runtime = 114
      , genres = [ "biography", "drama", "thriller" ]
      , watched = Watched (date 2022 7 1)
      , nsfw = False
      }
    , { title = "Star Trek II: The Wrath of Khan"
      , url = "https://www.imdb.com/title/tt0084726/"
      , img = "star-trek-ii-the-wrath-of-khan.png"
      , year = 1982
      , runtime = 113
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Watched (date 2022 8 4)
      , nsfw = False
      }
    , { title = "Men in Black"
      , url = "https://www.imdb.com/title/tt0119654/"
      , img = "men-in-black.jpg"
      , year = 1997
      , runtime = 94
      , genres = [ "action", "comedy", "sci-fi" ]
      , watched = Watched (date 2022 9 2)
      , nsfw = False
      }
    , { title = "The Tomorrow War"
      , url = "https://www.imdb.com/title/tt9777666/"
      , img = "the-tomorrow-war.jpg"
      , year = 2021
      , runtime = 138
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Watched (date 2022 10 7)
      , nsfw = False
      }
    , { title = "Edward Scissorhands"
      , url = "https://www.imdb.com/title/tt0099487/"
      , img = "edward-scissorhands.jpg"
      , year = 1990
      , runtime = 105
      , genres = [ "drama", "fantasy", "romance" ]
      , watched = Watched (date 2022 11 4)
      , nsfw = False
      }
    , { title = "Elf"
      , url = "https://www.imdb.com/title/tt0319343/"
      , img = "elf.jpg"
      , year = 2003
      , runtime = 97
      , genres = [ "comedy", "fantasy" ]
      , watched = Watched (date 2022 12 2)
      , nsfw = False
      }
    , { title = "Hail, Caesar!"
      , url = "https://www.imdb.com/title/tt0475290/"
      , img = "hail-caesar.png"
      , year = 2016
      , runtime = 106
      , genres = [ "comedy", "drama", "mystery" ]
      , watched = Watched (date 2023 1 13)
      , nsfw = False
      }
    , { title = "The Hunt for Red October"
      , url = "https://www.imdb.com/title/tt0099810/"
      , img = "the-hunt-for-red-october.png"
      , year = 1990
      , runtime = 129
      , genres = [ "action", "adventure", "thriller" ]
      , watched = Watched (date 2023 2 3)
      , nsfw = False
      }
    , { title = "Operation Mincemeat"
      , url = "https://www.imdb.com/title/tt1879016/"
      , img = "operation-mincemeat.jpg"
      , year = 2021
      , runtime = 128
      , genres = [ "drama", "history", "war" ]
      , watched = Watched (date 2023 3 3)
      , nsfw = False
      }
    , { title = "The Peanut Butter Falcon"
      , url = "https://www.imdb.com/title/tt4364194/"
      , img = "the-peanut-butter-falcon.jpg"
      , year = 2019
      , runtime = 97
      , genres = [ "adventure", "comedy", "drama" ]
      , watched = Watched (date 2023 4 7)
      , nsfw = False
      }
    , { title = "R.I.P.D."
      , url = "https://www.imdb.com/title/tt0790736/"
      , img = "r-i-p-d.jpg"
      , year = 2013
      , runtime = 96
      , genres = [ "action", "comedy", "fantasy" ]
      , watched = Watched (date 2023 5 5)
      , nsfw = False
      }
    , { title = "The World's Fastest Indian"
      , url = "https://www.imdb.com/title/tt0412080/"
      , img = "the-world-s-fastest-indian.jpg"
      , year = 2005
      , runtime = 127
      , genres = [ "biography", "drama", "sport" ]
      , watched = Watched (date 2023 6 9)
      , nsfw = False
      }
    , { title = "RV"
      , url = "https://www.imdb.com/title/tt0449089/"
      , img = "rv.jpg"
      , year = 2006
      , runtime = 99
      , genres = [ "adventure", "comedy" ]
      , watched = Watched (date 2023 7 14)
      , nsfw = False
      }
    , { title = "Rush Hour"
      , url = "https://www.imdb.com/title/tt0120812/"
      , img = "rush-hour.png"
      , year = 1998
      , runtime = 97
      , genres = [ "action", "comedy", "crime" ]
      , watched = Watched (date 2023 8 3)
      , nsfw = False
      }
    , { title = "A League of Their Own"
      , url = "https://www.imdb.com/title/tt0104694/"
      , img = "a-league-of-their-own.jpg"
      , year = 1992
      , runtime = 122
      , genres = [ "comedy", "drama", "sport" ]
      , watched = Watched (date 2023 9 1)
      , nsfw = False
      }
    , { title = "Arrival"
      , url = "https://www.imdb.com/title/tt2543164/"
      , img = "arrival.jpg"
      , year = 2016
      , runtime = 116
      , genres = [ "drama", "mystery", "sci-fi" ]
      , watched = Watched (date 2023 10 6)
      , nsfw = False
      }
    , { title = "Eurovision Song Contest: The Story of Fire Saga"
      , url = "https://www.imdb.com/title/tt8580274/"
      , img = "eurovision-song-contest-the-story-of-fire-saga.jpg"
      , year = 2020
      , runtime = 121
      , genres = [ "comedy", "music" ]
      , watched = Watched (date 2023 11 3)
      , nsfw = False
      }
    , { title = "How the Grinch Stole Christmas"
      , url = "https://www.imdb.com/title/tt0170016/"
      , img = "how-the-grinch-stole-christmas.jpg"
      , year = 2000
      , runtime = 105
      , genres = [ "comedy", "fantasy" ]
      , watched = Watched (date 2023 12 1)
      , nsfw = False
      }
    , { title = "The Lego Movie"
      , url = "https://www.imdb.com/title/tt1490017/"
      , img = "the-lego-movie.jpg"
      , year = 2014
      , runtime = 101
      , genres = [ "animation", "action", "adventure", "comedy" ]
      , watched = Watched (date 2024 1 12)
      , nsfw = False
      }
    , { title = "Nimona"
      , url = "https://www.imdb.com/title/tt19500164/"
      , img = "nimona.png"
      , year = 2023
      , runtime = 102
      , genres = [ "animation", "action", "adventure" ]
      , watched = Watched (date 2024 2 2)
      , nsfw = False
      }
    , { title = "Best in Show"
      , url = "https://www.imdb.com/title/tt0218839/"
      , img = "best-in-show.jpg"
      , year = 2000
      , runtime = 90
      , genres = [ "comedy" ]
      , watched = Watched (date 2024 3 1)
      , nsfw = False
      }
    , { title = "Galaxy Quest"
      , url = "https://www.imdb.com/title/tt0177789/"
      , img = "galaxy-quest.jpg"
      , year = 1999
      , runtime = 102
      , genres = [ "adventure", "comedy", "sci-fi" ]
      , watched = Watched (date 2024 4 5)
      , nsfw = False
      }
    , { title = "Beverly Hills Ninja"
      , url = "https://www.imdb.com/title/tt0118708/"
      , img = "beverly-hills-ninja.jpg"
      , year = 1997
      , runtime = 85
      , genres = [ "action", "comedy" ]
      , watched = Watched (date 2024 6 7)
      , nsfw = False
      }
    , { title = "Ferris Bueller's Day Off"
      , url = "https://www.imdb.com/title/tt0091042/"
      , img = "ferris-bueller-s-day-off.jpg"
      , year = 1986
      , runtime = 103
      , genres = [ "comedy" ]
      , watched = Watched (date 2024 8 1)
      , nsfw = False
      }
    , { title = "Nyad"
      , url = "https://www.imdb.com/title/tt5302918/"
      , img = "nyad.jpg"
      , year = 2023
      , runtime = 121
      , genres = [ "biography", "drama", "sport" ]
      , watched = Watched (date 2024 9 13)
      , nsfw = False
      }
    , { title = "Crazy Rich Asians"
      , url = "https://www.imdb.com/title/tt3104988/"
      , img = "crazy-rich-asians.png"
      , year = 2018
      , runtime = 116
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Watched (date 2024 10 4)
      , nsfw = False
      }
    , { title = "Beetlejuice"
      , url = "https://www.imdb.com/title/tt0094721/"
      , img = "beetlejuice.png"
      , year = 1988
      , runtime = 92
      , genres = [ "comedy", "fantasy" ]
      , watched = Watched (date 2024 11 1)
      , nsfw = False
      }
    , { title = "Enola Holmes"
      , url = "https://www.imdb.com/title/tt7846844/"
      , img = "enola-holmes.jpg"
      , year = 2020
      , runtime = 123
      , genres = [ "action", "adventure", "crime" ]
      , watched = Watched (date 2024 12 6)
      , nsfw = False
      }
    , { title = "Innerspace"
      , url = "https://www.imdb.com/title/tt0093260/"
      , img = "innerspace.jpg"
      , year = 1987
      , runtime = 120
      , genres = [ "action", "adventure", "comedy", "sci-fi" ]
      , watched = Watched (date 2025 1 10)
      , nsfw = False
      }
    , { title = "The Age of Adaline"
      , url = "https://www.imdb.com/title/tt1655441/"
      , img = "the-age-of-adaline.png"
      , year = 2015
      , runtime = 112
      , genres = [ "drama", "fantasy", "romance" ]
      , watched = Watched (date 2025 2 7)
      , nsfw = False
      }
    , { title = "Labyrinth"
      , url = "https://www.imdb.com/title/tt0091369/"
      , img = "labyrinth.jpg"
      , year = 1986
      , runtime = 97
      , genres = [ "adventure", "fantasy", "musical" ]
      , watched = Watched (date 2025 3 7)
      , nsfw = False
      }
    , { title = "Groundhog Day"
      , url = "https://www.imdb.com/title/tt0107048/"
      , img = "groundhog-day.jpg"
      , year = 1993
      , runtime = 101
      , genres = [ "comedy", "drama", "fantasy" ]
      , watched = Watched (date 2025 4 4)
      , nsfw = False
      }
    , { title = "Dirty Rotten Scoundrels"
      , url = "https://www.imdb.com/title/tt0095031/"
      , img = "dirty-rotten-scoundrels.jpg"
      , year = 1988
      , runtime = 110
      , genres = [ "comedy", "crime" ]
      , watched = Watched (date 2025 5 2)
      , nsfw = False
      }
    , { title = "The Princess Bride"
      , url = "https://www.imdb.com/title/tt0093779/"
      , img = "the-princess-bride.jpg"
      , year = 1987
      , runtime = 94
      , genres = [ "adventure", "fantasy", "romance" ]
      , watched = Watched (date 2025 6 6)
      , nsfw = False
      }
    , { title = "Independence Day"
      , url = "https://www.imdb.com/title/tt0116629/"
      , img = "independence-day.jpg"
      , year = 1996
      , runtime = 144
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Watched (date 2025 7 11)
      , nsfw = False
      }
    , { title = "IF"
      , url = "https://www.imdb.com/title/tt11152168/"
      , img = "if.jpg"
      , year = 2024
      , runtime = 104
      , genres = [ "comedy", "drama", "fantasy" ]
      , watched = Watched (date 2025 8 7)
      , nsfw = False
      }
    , { title = "Dungeons & Dragons: Honor Among Thieves"
      , url = "https://www.imdb.com/title/tt2906216/"
      , img = "dungeons-and-dragons-honor-among-thieves.jpg"
      , year = 2023
      , runtime = 108
      , genres = [ "action", "adventure", "comedy", "fantasy" ]
      , watched = Watched (date 2025 9 12)
      , nsfw = False
      }
    , { title = "The Martian"
      , url = "https://www.imdb.com/title/tt3659388/"
      , img = "the-martian.jpg"
      , year = 2015
      , runtime = 141
      , genres = [ "adventure", "drama", "sci-fi" ]
      , watched = Watched (date 2025 10 3)
      , nsfw = False
      }
    , { title = "Super 8"
      , url = "https://www.imdb.com/title/tt1650062/"
      , img = "super-8.jpg"
      , year = 2011
      , runtime = 112
      , genres = [ "mystery", "sci-fi", "thriller" ]
      , watched = Watched (date 2025 12 5)
      , nsfw = False
      }
    , { title = "The Adam Project"
      , url = "https://www.imdb.com/title/tt2463208/"
      , img = "the-adam-project.png"
      , year = 2022
      , runtime = 106
      , genres = [ "action", "adventure", "comedy", "sci-fi" ]
      , watched = Watched (date 2026 1 9)
      , nsfw = False
      }
    , { title = "Spider-Man: Into the Spider-Verse"
      , url = "https://www.imdb.com/title/tt4633694/"
      , img = "spider-man-into-the-spider-verse.png"
      , year = 2018
      , runtime = 116
      , genres = [ "animation", "action", "adventure" ]
      , watched = Watched (date 2026 3 6)
      , nsfw = False
      }
    , { title = "Beetlejuice Beetlejuice"
      , url = "https://www.imdb.com/title/tt2049403/"
      , img = "beetlejuice-beetlejuice.jpg"
      , year = 2024
      , runtime = 104
      , genres = [ "comedy", "fantasy", "horror" ]
      , watched = Watched (date 2026 4 3)
      , nsfw = False
      }
    , { title = "The Mummy"
      , url = "https://www.imdb.com/title/tt0120616/"
      , img = "the-mummy.jpg"
      , year = 1999
      , runtime = 124
      , genres = [ "action", "adventure", "fantasy" ]
      , watched = Watched (date 2026 5 1)
      , nsfw = False
      }
    , { title = "The Devil Wears Prada"
      , url = "https://www.imdb.com/title/tt0458352/"
      , img = "the-devil-wears-prada.jpg"
      , year = 2006
      , runtime = 109
      , genres = [ "comedy", "drama" ]
      , watched = Watched (date 2026 6 5)
      , nsfw = False
      }
    , { title = "The Karate Kid"
      , url = "https://www.imdb.com/title/tt0087538/"
      , img = "the-karate-kid.jpg"
      , year = 1984
      , runtime = 126
      , genres = [ "action", "drama", "sport" ]
      , watched = Watched (date 2026 7 10)
      , nsfw = False
      }
    , { title = "Harold and Maude"
      , url = "https://www.imdb.com/title/tt0067185/"
      , img = "harold-and-maude.jpg"
      , year = 1971
      , runtime = 91
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Watched (date 2026 8 6)
      , nsfw = False
      }
    , { title = "The Greatest Showman"
      , url = "https://www.imdb.com/title/tt1485796/"
      , img = "the-greatest-showman.png"
      , year = 2017
      , runtime = 105
      , genres = [ "biography", "drama", "musical" ]
      , watched = Watched (date 2026 9 4)
      , nsfw = False
      }
    , { title = "The Goonies"
      , url = "https://www.imdb.com/title/tt0089218/"
      , img = "the-goonies.jpg"
      , year = 1985
      , runtime = 114
      , genres = [ "adventure", "comedy" ]
      , watched = Watched (date 2026 10 2)
      , nsfw = False
      }
    , { title = "Napoleon Dynamite"
      , url = "https://www.imdb.com/title/tt0374900/"
      , img = "napoleon-dynamite.jpg"
      , year = 2004
      , runtime = 82
      , genres = [ "comedy" ]
      , watched = Watched (date 2026 11 6)
      , nsfw = False
      }
    , { title = "National Lampoon's Christmas Vacation"
      , url = "https://www.imdb.com/title/tt0097958/"
      , img = "national-lampoon-s-christmas-vacation.jpg"
      , year = 1989
      , runtime = 93
      , genres = [ "comedy" ]
      , watched = Watched (date 2026 12 4)
      , nsfw = False
      }
    , { title = "Ace Ventura: Pet Detective"
      , url = "https://www.imdb.com/title/tt0109040/"
      , img = "ace-ventura-pet-detective.jpg"
      , year = 1994
      , runtime = 83
      , genres = [ "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Tell No One"
      , url = "https://www.imdb.com/title/tt0362225/"
      , img = "tell-no-one.jpg"
      , year = 2006
      , runtime = 131
      , genres = [ "crime", "drama", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Social Dilemma"
      , url = "https://www.imdb.com/title/tt11464826/"
      , img = "the-social-dilemma.jpg"
      , year = 2020
      , runtime = 94
      , genres = [ "documentary" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Drunk Parents"
      , url = "https://www.imdb.com/title/tt5037840/"
      , img = "drunk-parents.jpg"
      , year = 2019
      , runtime = 97
      , genres = [ "comedy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Matrix Reloaded"
      , url = "https://www.imdb.com/title/tt0234215/"
      , img = "the-matrix-reloaded.jpg"
      , year = 2003
      , runtime = 138
      , genres = [ "action", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Casino Royale"
      , url = "https://www.imdb.com/title/tt0381061/"
      , img = "casino-royale.jpg"
      , year = 2006
      , runtime = 144
      , genres = [ "action", "adventure", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "V for Vendetta"
      , url = "https://www.imdb.com/title/tt0434409/"
      , img = "v-for-vendetta.jpg"
      , year = 2005
      , runtime = 132
      , genres = [ "action", "drama", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Outside the Wire"
      , url = "https://www.imdb.com/title/tt10451914/"
      , img = "outside-the-wire.jpg"
      , year = 2021
      , runtime = 115
      , genres = [ "action", "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Shutter Island"
      , url = "https://www.imdb.com/title/tt1130884/"
      , img = "shutter-island.jpg"
      , year = 2010
      , runtime = 138
      , genres = [ "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Outlaw King"
      , url = "https://www.imdb.com/title/tt6679794/"
      , img = "outlaw-king.jpg"
      , year = 2018
      , runtime = 121
      , genres = [ "action", "biography", "drama", "history", "war" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Silver Linings Playbook"
      , url = "https://www.imdb.com/title/tt1045658/"
      , img = "silver-linings-playbook.jpg"
      , year = 2012
      , runtime = 122
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Miami Connection"
      , url = "https://www.imdb.com/title/tt0092549/"
      , img = "miami-connection.jpg"
      , year = 1987
      , runtime = 84
      , genres = [ "action", "crime" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Murder Mystery"
      , url = "https://www.imdb.com/title/tt1618434/"
      , img = "murder-mystery.png"
      , year = 2019
      , runtime = 97
      , genres = [ "action", "comedy", "crime", "mystery" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Family"
      , url = "https://www.imdb.com/title/tt2404311/"
      , img = "the-family.jpg"
      , year = 2013
      , runtime = 111
      , genres = [ "action", "comedy", "crime" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Chef"
      , url = "https://www.imdb.com/title/tt2883512/"
      , img = "chef.jpg"
      , year = 2014
      , runtime = 114
      , genres = [ "adventure", "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Pan's Labyrinth"
      , url = "https://www.imdb.com/title/tt0457430/"
      , img = "pan-s-labyrinth.jpg"
      , year = 2006
      , runtime = 119
      , genres = [ "drama", "fantasy", "war" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Back to the Future"
      , url = "https://www.imdb.com/title/tt0088763/"
      , img = "back-to-the-future.jpg"
      , year = 1985
      , runtime = 115
      , genres = [ "adventure", "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Highlander"
      , url = "https://www.imdb.com/title/tt0091203/"
      , img = "highlander.jpg"
      , year = 1986
      , runtime = 111
      , genres = [ "action", "adventure", "fantasy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "E.T. the Extra-Terrestrial"
      , url = "https://www.imdb.com/title/tt0083866/"
      , img = "e-t-the-extra-terrestrial.jpg"
      , year = 1982
      , runtime = 115
      , genres = [ "adventure", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Our Idiot Brother"
      , url = "https://www.imdb.com/title/tt1637706/"
      , img = "our-idiot-brother.jpg"
      , year = 2011
      , runtime = 91
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "StreetDance 3D"
      , url = "https://www.imdb.com/title/tt1447972/"
      , img = "streetdance-3d.jpg"
      , year = 2010
      , runtime = 98
      , genres = [ "drama", "music", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Honey"
      , url = "https://www.imdb.com/title/tt0322589/"
      , img = "honey.jpg"
      , year = 2003
      , runtime = 94
      , genres = [ "drama", "music", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Net"
      , url = "https://www.imdb.com/title/tt0113957/"
      , img = "the-net.jpg"
      , year = 1995
      , runtime = 109
      , genres = [ "action", "crime", "drama", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "I Spy"
      , url = "https://www.imdb.com/title/tt0297181/"
      , img = "i-spy.jpg"
      , year = 2002
      , runtime = 96
      , genres = [ "action", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Human Centipede"
      , url = "https://www.imdb.com/title/tt1467304/"
      , img = "the-human-centipede.jpg"
      , year = 2009
      , runtime = 92
      , genres = [ "horror" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Little Miss Sunshine"
      , url = "https://www.imdb.com/title/tt0449059/"
      , img = "little-miss-sunshine.jpg"
      , year = 2006
      , runtime = 98
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Looper"
      , url = "https://www.imdb.com/title/tt1276104/"
      , img = "looper.jpg"
      , year = 2012
      , runtime = 119
      , genres = [ "action", "crime", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Top Gun"
      , url = "https://www.imdb.com/title/tt0092099/"
      , img = "top-gun.jpg"
      , year = 1986
      , runtime = 109
      , genres = [ "action", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Midnight in Paris"
      , url = "https://www.imdb.com/title/tt1605783/"
      , img = "midnight-in-paris.jpg"
      , year = 2011
      , runtime = 94
      , genres = [ "comedy", "fantasy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Attack of the Killer Tomatoes"
      , url = "https://www.imdb.com/title/tt0080391/"
      , img = "attack-of-the-killer-tomatoes.jpg"
      , year = 1978
      , runtime = 87
      , genres = [ "comedy", "horror", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Amélie"
      , url = "https://www.imdb.com/title/tt0211915/"
      , img = "amelie.jpg"
      , year = 2001
      , runtime = 122
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Rocky Horror Picture Show"
      , url = "https://www.imdb.com/title/tt0073629/"
      , img = "the-rocky-horror-picture-show.jpg"
      , year = 1975
      , runtime = 100
      , genres = [ "comedy", "horror", "musical" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Clue"
      , url = "https://www.imdb.com/title/tt0088930/"
      , img = "clue.jpg"
      , year = 1985
      , runtime = 94
      , genres = [ "comedy", "crime", "mystery" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Over the Garden Wall"
      , url = "https://www.imdb.com/title/tt3718778/"
      , img = "over-the-garden-wall.jpg"
      , year = 2014
      , runtime = 110
      , genres = [ "animation", "adventure", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Gremlins"
      , url = "https://www.imdb.com/title/tt0087363/"
      , img = "gremlins.jpg"
      , year = 1984
      , runtime = 106
      , genres = [ "comedy", "fantasy", "horror" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Evolution"
      , url = "https://www.imdb.com/title/tt0251075/"
      , img = "evolution.jpg"
      , year = 2001
      , runtime = 97
      , genres = [ "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Short Circuit"
      , url = "https://www.imdb.com/title/tt0091949/"
      , img = "short-circuit.jpg"
      , year = 1986
      , runtime = 94
      , genres = [ "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Batteries Not Included"
      , url = "https://www.imdb.com/title/tt0092494/"
      , img = "batteries-not-included.jpg"
      , year = 1987
      , runtime = 102
      , genres = [ "comedy", "fantasy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Where the Crawdads Sing"
      , url = "https://www.imdb.com/title/tt9411972/"
      , img = "where-the-crawdads-sing.jpg"
      , year = 2022
      , runtime = 125
      , genres = [ "drama", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Return to Me"
      , url = "https://www.imdb.com/title/tt0122459/"
      , img = "return-to-me.jpg"
      , year = 2000
      , runtime = 116
      , genres = [ "comedy", "drama", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Poltergeist"
      , url = "https://www.imdb.com/title/tt0084516/"
      , img = "poltergeist.png"
      , year = 1982
      , runtime = 110
      , genres = [ "horror", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Lift"
      , url = "https://www.imdb.com/title/tt14371878/"
      , img = "lift.webp"
      , year = 2024
      , runtime = 104
      , genres = [ "action", "comedy", "crime" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Muppet Christmas Carol"
      , url = "https://www.imdb.com/title/tt0104940/"
      , img = "the-muppet-christmas-carol.jpg"
      , year = 1992
      , runtime = 82
      , genres = [ "comedy", "fantasy", "musical" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The King of Kong"
      , url = "https://www.imdb.com/title/tt0923752/"
      , img = "the-king-of-kong.jpg"
      , year = 2007
      , runtime = 79
      , genres = [ "documentary" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Legend"
      , url = "https://www.imdb.com/title/tt0089469/"
      , img = "legend.png"
      , year = 1985
      , runtime = 114
      , genres = [ "adventure", "fantasy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Deathtrap"
      , url = "https://www.imdb.com/title/tt0083806/"
      , img = "deathtrap.jpg"
      , year = 1982
      , runtime = 116
      , genres = [ "comedy", "crime", "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Hercules in New York"
      , url = "https://www.imdb.com/title/tt0065832/"
      , img = "hercules-in-new-york.jpg"
      , year = 1970
      , runtime = 89
      , genres = [ "comedy", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Clueless"
      , url = "https://www.imdb.com/title/tt0112697/"
      , img = "clueless.png"
      , year = 1995
      , runtime = 97
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Iron Giant"
      , url = "https://www.imdb.com/title/tt0129167/"
      , img = "the-iron-giant.jpg"
      , year = 1999
      , runtime = 86
      , genres = [ "animation", "action", "adventure", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "My Neighbor Totoro"
      , url = "https://www.imdb.com/title/tt0096283/"
      , img = "my-neighbor-totoro.jpg"
      , year = 1988
      , runtime = 86
      , genres = [ "animation", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The NeverEnding Story"
      , url = "https://www.imdb.com/title/tt0088323/"
      , img = "the-neverending-story.jpg"
      , year = 1984
      , runtime = 94
      , genres = [ "adventure", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Pee-wee's Big Adventure"
      , url = "https://www.imdb.com/title/tt0089791/"
      , img = "pee-wee-s-big-adventure.jpg"
      , year = 1985
      , runtime = 91
      , genres = [ "adventure", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Rear Window"
      , url = "https://www.imdb.com/title/tt0047396/"
      , img = "rear-window.jpg"
      , year = 1954
      , runtime = 112
      , genres = [ "mystery", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "12 Angry Men"
      , url = "https://www.imdb.com/title/tt0050083/"
      , img = "12-angry-men.jpg"
      , year = 1957
      , runtime = 95
      , genres = [ "crime", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Apollo 13"
      , url = "https://www.imdb.com/title/tt0112384/"
      , img = "apollo-13.jpg"
      , year = 1995
      , runtime = 134
      , genres = [ "adventure", "drama", "history" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Rocky"
      , url = "https://www.imdb.com/title/tt0075148/"
      , img = "rocky.jpg"
      , year = 1976
      , runtime = 119
      , genres = [ "drama", "sport" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "WarGames"
      , url = "https://www.imdb.com/title/tt0086567/"
      , img = "wargames.jpg"
      , year = 1983
      , runtime = 108
      , genres = [ "sci-fi", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Casper"
      , url = "https://www.imdb.com/title/tt0112642/"
      , img = "casper.jpg"
      , year = 1995
      , runtime = 100
      , genres = [ "comedy", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Anaconda"
      , url = "https://www.imdb.com/title/tt33244668/"
      , img = "anaconda.jpg"
      , year = 2025
      , runtime = 99
      , genres = [ "action", "adventure", "comedy", "horror" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Forrest Gump"
      , url = "https://www.imdb.com/title/tt0109830/"
      , img = "forrest-gump.jpg"
      , year = 1994
      , runtime = 142
      , genres = [ "drama", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Hook"
      , url = "https://www.imdb.com/title/tt0102057/"
      , img = "hook.png"
      , year = 1991
      , runtime = 141
      , genres = [ "adventure", "comedy", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Pink Panther"
      , url = "https://www.imdb.com/title/tt0383216/"
      , img = "the-pink-panther.jpg"
      , year = 2006
      , runtime = 93
      , genres = [ "comedy", "crime", "mystery" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Secondhand Lions"
      , url = "https://www.imdb.com/title/tt0327137/"
      , img = "secondhand-lions.jpg"
      , year = 2003
      , runtime = 111
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Being There"
      , url = "https://www.imdb.com/title/tt0078841/"
      , img = "being-there.jpg"
      , year = 1979
      , runtime = 130
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Sneakers"
      , url = "https://www.imdb.com/title/tt0105435/"
      , img = "sneakers.jpg"
      , year = 1992
      , runtime = 126
      , genres = [ "comedy", "crime", "thriller" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Casablanca"
      , url = "https://www.imdb.com/title/tt0034583/"
      , img = "casablanca.jpg"
      , year = 1942
      , runtime = 102
      , genres = [ "drama", "romance", "war" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Matinee"
      , url = "https://www.imdb.com/title/tt0107529/"
      , img = "matinee.jpg"
      , year = 1993
      , runtime = 94
      , genres = [ "comedy", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "While You Were Sleeping"
      , url = "https://www.imdb.com/title/tt0114924/"
      , img = "while-you-were-sleeping.jpg"
      , year = 1995
      , runtime = 103
      , genres = [ "comedy", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Molly's Game"
      , url = "https://www.imdb.com/title/tt4209788/"
      , img = "molly-s-game.png"
      , year = 2017
      , runtime = 140
      , genres = [ "biography", "crime", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Nacho Libre"
      , url = "https://www.imdb.com/title/tt0457510/"
      , img = "nacho-libre.jpg"
      , year = 2006
      , runtime = 92
      , genres = [ "comedy", "sport" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Jurassic Park"
      , url = "https://www.imdb.com/title/tt0107290/"
      , img = "jurassic-park.jpg"
      , year = 1993
      , runtime = 127
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Snowpiercer"
      , url = "https://www.imdb.com/title/tt1706620/"
      , img = "snowpiercer.jpg"
      , year = 2013
      , runtime = 126
      , genres = [ "action", "drama", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Matrix"
      , url = "https://www.imdb.com/title/tt0133093/"
      , img = "the-matrix.png"
      , year = 1999
      , runtime = 136
      , genres = [ "action", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "About Time"
      , url = "https://www.imdb.com/title/tt2194499/"
      , img = "about-time.jpg"
      , year = 2013
      , runtime = 123
      , genres = [ "comedy", "drama", "fantasy", "romance" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Social Network"
      , url = "https://www.imdb.com/title/tt1285016/"
      , img = "the-social-network.png"
      , year = 2010
      , runtime = 121
      , genres = [ "biography", "drama" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Spaceballs"
      , url = "https://www.imdb.com/title/tt0094012/"
      , img = "spaceballs.jpg"
      , year = 1987
      , runtime = 96
      , genres = [ "adventure", "comedy", "sci-fi" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Spotlight"
      , url = "https://www.imdb.com/title/tt1895587/"
      , img = "spotlight.jpg"
      , year = 2015
      , runtime = 128
      , genres = [ "biography", "crime", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Raiders of the Lost Ark"
      , url = "https://www.imdb.com/title/tt0082971/"
      , img = "raiders-of-the-lost-ark.jpg"
      , year = 1981
      , runtime = 115
      , genres = [ "action", "adventure" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Remember Me"
      , url = "https://www.imdb.com/title/tt1403981/"
      , img = "remember-me.jpg"
      , year = 2010
      , runtime = 113
      , genres = [ "drama", "romance" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Highwaymen"
      , url = "https://www.imdb.com/title/tt1860242/"
      , img = "the-highwaymen.jpg"
      , year = 2019
      , runtime = 131
      , genres = [ "biography", "crime", "drama" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "The Replacements"
      , url = "https://www.imdb.com/title/tt0191397/"
      , img = "the-replacements.jpg"
      , year = 2000
      , runtime = 118
      , genres = [ "comedy", "sport" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Masters of the Universe"
      , url = "https://www.imdb.com/title/tt0093507/"
      , img = "masters-of-the-universe.jpg"
      , year = 1987
      , runtime = 101
      , genres = [ "action", "adventure", "fantasy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "The Package"
      , url = "https://www.imdb.com/title/tt7525778/"
      , img = "the-package.png"
      , year = 2018
      , runtime = 94
      , genres = [ "comedy" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Mad Max: Fury Road"
      , url = "https://www.imdb.com/title/tt1392190/"
      , img = "mad-max-fury-road.jpg"
      , year = 2015
      , runtime = 120
      , genres = [ "action", "adventure", "sci-fi" ]
      , watched = Unwatched
      , nsfw = True
      }
    , { title = "Thelma"
      , url = "https://www.imdb.com/title/tt23778968/"
      , img = "thelma.jpg"
      , year = 2024
      , runtime = 97
      , genres = [ "action", "comedy" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Red Dawn"
      , url = "https://www.imdb.com/title/tt0087985/"
      , img = "red-dawn.jpg"
      , year = 1984
      , runtime = 114
      , genres = [ "action", "drama", "war" ]
      , watched = Unwatched
      , nsfw = False
      }
    , { title = "Young Frankenstein"
      , url = "https://www.imdb.com/title/tt0072431/"
      , img = "young-frankenstein.jpg"
      , year = 1974
      , runtime = 106
      , genres = [ "comedy", "horror" ]
      , watched = Unwatched
      , nsfw = False
      }
    ]
