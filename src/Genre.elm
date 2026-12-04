module Genre exposing (Genre, fromFlatList, fromUrl, selectionView, toQueryString)

import Html exposing (Html, button, div, text)
import Html.Attributes exposing (attribute, class, classList, type_)
import Html.Events exposing (onClick)
import Set exposing (Set)
import Url exposing (Url)
import Url.Parser as Parser
import Url.Parser.Query as Query


{-| A (value, label) pair, e.g. ( "sci-fi", "Sci-fi" ).
This is a tuple rather than a custom type so it can live in a Set.
-}
type alias Genre =
    ( String, String )


toCapital : String -> String
toCapital str =
    String.toUpper (String.left 1 str) ++ String.dropLeft 1 str


fromFlatList : List String -> Set Genre
fromFlatList genres =
    genres
        |> List.map (\g -> ( g, toCapital g ))
        |> Set.fromList


{-| Read selected genres from a url like ?genres=horror+sci-fi
-}
fromUrl : Url -> Set Genre
fromUrl url =
    -- Ignore the path so this works for both / and /index.html
    Parser.parse (Parser.query (Query.string "genres")) { url | path = "/" }
        |> Maybe.withDefault Nothing
        |> Maybe.withDefault ""
        |> String.split "+"
        |> List.filter (not << String.isEmpty)
        |> fromFlatList


toQueryString : Set Genre -> String
toQueryString selected =
    if Set.isEmpty selected then
        ""

    else
        selected
            |> Set.toList
            |> List.map Tuple.first
            |> String.join "+"
            |> (++) "?genres="


selectionView : (Genre -> msg) -> msg -> Set Genre -> Set Genre -> Html msg
selectionView toggle clear available selected =
    div [ class "GenreSelection" ]
        (List.map (chip toggle selected) (Set.toList available)
            ++ (if Set.isEmpty selected then
                    []

                else
                    [ button [ class "GenreClear", type_ "button", onClick clear ] [ text "Clear" ] ]
               )
        )


chip : (Genre -> msg) -> Set Genre -> Genre -> Html msg
chip toggle selected genre =
    let
        isSelected =
            Set.member genre selected
    in
    button
        [ classList [ ( "GenreChip", True ), ( "Selected", isSelected ) ]
        , type_ "button"
        , attribute "aria-pressed"
            (if isSelected then
                "true"

             else
                "false"
            )
        , onClick (toggle genre)
        ]
        [ text (Tuple.second genre) ]
