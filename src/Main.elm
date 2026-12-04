module Main exposing (main)

import Browser
import Browser.Navigation as Nav
import Genre exposing (Genre)
import Html exposing (Html, a, button, div, h2, text)
import Html.Attributes exposing (class, href, id, rel, target, type_)
import Html.Events exposing (onClick)
import Markdown
import Movie exposing (Movie)
import MovieList
import Random
import Random.List
import Set exposing (Set)
import Url exposing (Url)


main : Program () Model Msg
main =
    Browser.application
        { init = init
        , view = view
        , update = update
        , subscriptions = \_ -> Sub.none
        , onUrlRequest = LinkClicked
        , onUrlChange = UrlChanged
        }



-- Model


type alias Model =
    { key : Nav.Key
    , url : Url
    , unwatched : List Movie
    , watched : List Movie
    , nsfw : List Movie
    , focusedMovie : Maybe Movie
    , genres : Set Genre
    , selectedGenres : Set Genre
    }


init : () -> Url -> Nav.Key -> ( Model, Cmd Msg )
init _ url key =
    ( { key = key
      , url = url
      , unwatched =
            MovieList.movies
                |> List.filter (not << Movie.isWatched)
                |> List.filter (not << .nsfw)
                |> List.sortBy .year
      , watched =
            MovieList.movies
                |> List.filter Movie.isWatched
                |> List.sortBy Movie.watchDateKey
      , nsfw = List.filter .nsfw MovieList.movies
      , focusedMovie = Nothing
      , genres =
            MovieList.movies
                |> List.map .genres
                |> List.foldl Set.union Set.empty
      , selectedGenres = Genre.fromUrl url
      }
    , Cmd.none
    )



-- Update


type Msg
    = SelectMovie
    | MovieSelected ( Maybe Movie, List Movie )
    | FocusMovie Movie
    | CloseModal
    | ToggleGenre Genre
    | ClearGenres
    | LinkClicked Browser.UrlRequest
    | UrlChanged Url


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        SelectMovie ->
            ( model
            , model.unwatched
                |> List.filter (Movie.matchGenres model.selectedGenres)
                |> Random.List.choose
                |> Random.generate MovieSelected
            )

        MovieSelected ( selection, _ ) ->
            case selection of
                Just movie ->
                    -- The pulled movie leaves the hat; everything else stays.
                    ( { model
                        | unwatched = List.filter ((/=) movie) model.unwatched
                        , focusedMovie = Just movie
                      }
                    , Cmd.none
                    )

                Nothing ->
                    ( model, Cmd.none )

        FocusMovie movie ->
            ( { model | focusedMovie = Just movie }, Cmd.none )

        CloseModal ->
            ( { model | focusedMovie = Nothing }, Cmd.none )

        ToggleGenre genre ->
            let
                selected =
                    if Set.member genre model.selectedGenres then
                        Set.remove genre model.selectedGenres

                    else
                        Set.insert genre model.selectedGenres
            in
            setGenres selected model

        ClearGenres ->
            setGenres Set.empty model

        LinkClicked (Browser.Internal url) ->
            -- A plain browser navigation keeps #anchor scrolling and ?genres= links working.
            ( model, Nav.load (Url.toString url) )

        LinkClicked (Browser.External href) ->
            ( model, Nav.load href )

        UrlChanged url ->
            ( { model | url = url, selectedGenres = Genre.fromUrl url }, Cmd.none )


setGenres : Set Genre -> Model -> ( Model, Cmd Msg )
setGenres selected model =
    let
        url =
            model.url

        query =
            Genre.toQueryString selected

        newUrl =
            { url
                | query =
                    if String.isEmpty query then
                        Nothing

                    else
                        Just (String.dropLeft 1 query)
                , fragment = Nothing
            }
    in
    ( { model | selectedGenres = selected, url = newUrl }
    , Nav.replaceUrl model.key (Url.toString newUrl)
    )



-- View


view : Model -> Browser.Document Msg
view model =
    { title = "Movies From a Hat"
    , body =
        [ a [ id "movies" ] []
        , appHeader model
        , case model.focusedMovie of
            Just movie ->
                Movie.movieModal movie CloseModal

            Nothing ->
                text ""
        , div []
            [ section "Unwatched Films" model model.unwatched
            , section "Watched" model model.watched
            , section "Not Safe For Work" model model.nsfw
            ]
        , rulesView
        ]
    }


section : String -> Model -> List Movie -> Html Msg
section title model movies =
    div []
        [ h2 [] [ text title ]
        , div [ class "Movies" ]
            (List.map (Movie.movieCard FocusMovie model.selectedGenres) movies)
        ]


recommendUrl : String
recommendUrl =
    "https://forms.gle/PQUW1Z4B9fcgwMUK6"


appHeader : Model -> Html Msg
appHeader model =
    div [ class "Header" ]
        [ div [ class "Navigation" ]
            [ a [ href "#movies" ] [ text "The Movies" ]
            , a [ href "#rules" ] [ text "The Rules" ]
            , a [ href recommendUrl, target "_blank", rel "noopener" ] [ text "Recommend a Movie" ]
            ]
        , div [ class "SelectionControls" ]
            [ button [ onClick SelectMovie, type_ "button" ]
                [ text "Pull a movie from the hat" ]
            ]
        , Genre.selectionView ToggleGenre ClearGenres model.genres model.selectedGenres
        ]


rulesView : Html Msg
rulesView =
    div []
        [ a [ id "rules" ] []
        , h2 [] [ text "The Rules" ]
        , -- Trusted, hardcoded text: allow inline HTML such as <sup>.
          Markdown.toHtmlWith
            { githubFlavored = Just { tables = False, breaks = False }
            , defaultHighlighting = Nothing
            , sanitize = False
            , smartypants = False
            }
            []
            """

### Selecting the Movie

1. About a week before Movies from a Hat, the presenter pulls a movie from the hat.
2. The presenter announces the movie in the Movies from a Hat group, with its rating and content information, so people can decide whether they want to watch. Vetoes can be discussed there.
3. A movie can be removed from the list by a majority vote (but see #4)
4. You can only vote to remove a movie if you have seen it
5. A movie can be tabled to be watched later by a majority vote.
6. Anyone can vote to table a movie.
7. A vote to remove also counts as a vote to table.
8. Review the rating & content warnings for the movie. Anyone can veto a movie for content. <sup>*</sup>
9. If the movie is vetoed, removed or tabled, the presenter pulls another one and announces it.

<sup>*</sup>If a movie is vetoed for content, even if it was your favorite movie ever, please keep your disappointment to yourself.
    Even in jest, this can make people feel like they're not welcome because they're "spoiling the fun"

### Adding movies to the list

1. Anyone can add movies to the list.
2. Recommend a movie with the [recommendation form](https://forms.gle/PQUW1Z4B9fcgwMUK6), or open a PR against the [git repo](https://github.com/MoviesFromAHat/MoviesFromAHat.github.io/)
3. We're looking for movies that flew under the radar, not blockbusters. (Think "Krull", not "Lord of the Rings")
4. Use common sense. You'll be watching this with your co-workers. Be mindful of them and the power differentials that exist in the workspace.
5. Movies with nudity, sexual content, sexual assault, excessive violence or other factors might be quality films, but not appropriate for a workplace viewing. These can be listed to allow sharing of recommended movies, but should tagged as NSFW and will not be chosen to be viewed at work.
6. No Troma Films. (The Cheely Rule)
"""
        ]
