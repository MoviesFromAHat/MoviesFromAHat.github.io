module Movie exposing
    ( Date
    , Movie
    , WatchState(..)
    , date
    , isWatched
    , matchGenres
    , movieCard
    , movieModal
    , watchDateKey
    )

import Genre exposing (Genre)
import Html exposing (Html, a, button, div, h2, img, text)
import Html.Attributes exposing (autofocus, class, classList, href, src, target, type_)
import Html.Events exposing (onClick)
import Set exposing (Set)



-- Types


type alias Movie =
    { title : String
    , url : String
    , img : String
    , year : Int
    , runtime : Int
    , genres : Set Genre
    , watched : WatchState
    , nsfw : Bool
    }


type alias Date =
    { year : Int
    , month : Int
    , day : Int
    }


type WatchState
    = Unwatched
    | Watched Date


date : Int -> Int -> Int -> Date
date y m d =
    { year = y, month = m, day = d }



-- Helpers


isWatched : Movie -> Bool
isWatched movie =
    case movie.watched of
        Unwatched ->
            False

        Watched _ ->
            True


{-| A comparable key for sorting by watch date. Unwatched movies sort first.
-}
watchDateKey : Movie -> ( Int, Int, Int )
watchDateKey movie =
    case movie.watched of
        Unwatched ->
            ( 0, 0, 0 )

        Watched d ->
            ( d.year, d.month, d.day )


matchGenres : Set Genre -> Movie -> Bool
matchGenres genres movie =
    Set.isEmpty genres || not (Set.isEmpty (Set.intersect genres movie.genres))



-- Views


moviePoster : Movie -> Html msg
moviePoster movie =
    img
        [ class "Poster"
        , src ("posters/" ++ movie.img)
        , Html.Attributes.alt movie.title
        ]
        []


movieCard : (Movie -> msg) -> Set Genre -> Movie -> Html msg
movieCard focusMovie selectedGenres movie =
    button
        [ classList
            [ ( "MovieCard", True )
            , ( "Filterable", True )
            , ( "Filtered", not (matchGenres selectedGenres movie) )
            ]
        , onClick (focusMovie movie)
        , type_ "button"
        ]
        [ moviePoster movie
        , div [ class "Title" ] [ text movie.title ]
        , notesView movie
        ]


movieModal : Movie -> msg -> Html msg
movieModal movie closeModal =
    div [ class "MovieModal" ]
        [ button
            [ class "CloseButton"
            , onClick closeModal
            , autofocus True
            , type_ "button"
            , Html.Attributes.attribute "aria-label" "Close"
            ]
            [ text "❌" ]
        , div [ class "LeftBar" ]
            [ moviePoster movie ]
        , div [ class "RightBar", class "InfoBlock" ]
            [ h2 []
                [ a [ href movie.url, target "_blank" ] [ text movie.title ]
                , text (" - " ++ String.fromInt movie.year ++ " - " ++ String.fromInt movie.runtime ++ " min")
                ]
            , div []
                (movie.genres
                    |> Set.toList
                    |> List.map (\( g, t ) -> a [ href ("?genres=" ++ g) ] [ text t ])
                )
            ]
        ]


notesView : Movie -> Html msg
notesView movie =
    div [ class "Notes" ]
        [ text <|
            case movie.watched of
                Unwatched ->
                    String.fromInt movie.year ++ ", " ++ String.fromInt movie.runtime ++ " min"

                Watched d ->
                    String.fromInt d.month ++ "." ++ String.fromInt d.day ++ "." ++ String.fromInt d.year
        ]
