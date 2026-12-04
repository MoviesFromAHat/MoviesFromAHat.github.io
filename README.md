# Movies From a Hat

> Movies From a Hat happens roughly once a month. It's a gathering of Genesys in
> the RTP area to watch a movie selected at random and hangout after office
> hours. There is an open invitation for all employees to attend.

## The Rules

### Selecting the Movie

1. About a week before Movies from a Hat, the presenter pulls a movie from the
   hat.
2. The presenter announces the movie in the Movies from a Hat group, with its
   rating and content information, so people can decide whether they want to
   watch. Vetoes can be discussed there.
3. A movie can be removed from the list by a majority vote (but see #4)
4. You can only vote to remove a movie if you have seen it
5. A movie can be tabled to be watched later by a majority vote.
6. Anyone can vote to table a movie.
7. A vote to remove also counts as a vote to table.
8. Review the rating & content warnings for the movie. Anyone can veto a movie
   for content. <sup>\*</sup>
9. If the movie is vetoed, removed or tabled, the presenter pulls another one
   and announces it.

<sup>\*</sup>If a movie is vetoed for content, even if it was your favorite
movie ever, please keep your disappointment to yourself. Even in jest, this can
make people feel like they're not welcome because they're "spoiling the fun"

### Adding movies to the list

1. Anyone can add movies to the list.
2. Recommend a movie with the
   [recommendation form](https://forms.gle/PQUW1Z4B9fcgwMUK6), or open a PR
   against the
   [git repo](https://github.com/MoviesFromAHat/MoviesFromAHat.github.io/)
3. We're looking for movies that flew under the radar, not blockbusters. (Think
   "Krull", not "Lord of the Rings")
4. Use common sense. You'll be watching this with your co-workers. Be mindful of
   them and the power differentials that exist in the workspace.
5. No Troma Films. (The Cheely Rule)

## Development

The site is an [Elm 0.19](https://elm-lang.org) app. You need Node.js 20 or newer.

```sh
npm install
npm start       # live-reloading dev server
npm run build   # optimized build to elm.js
```

To add a movie, append an entry to `src/MovieList.elm` and put its poster in
`posters/`. To mark one watched, set `watched = Watched (date YYYY M D)`.

`scripts/fetch_movies.py "The Goonies" "Elf (film)"` looks films up by their
English Wikipedia article title. It downloads each poster into `posters/` and
prints the year, runtime, IMDb URL and image filename for the entry. Genres are
filled in by hand.

Pushing to `master` builds the site with GitHub Actions and publishes it to
GitHub Pages. Pull requests get a build check only. `elm.js` is a build output
and is not committed.
