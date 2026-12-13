# Expected results

Row counts and values below were produced by running `sql/postgresql/04_analysis_queries.sql` and `sql/postgresql/05_bonus_analysis.sql` and checked against an independent pandas calculation (all 17 queries match).
Long results show the first rows only.

## Q1. What are the average IMDb scores for each genre of Netflix Originals?

Rows returned: **19**

| Genre | avg_imdb_score |
|---|---|
| Concert Film | 7.63 |
| Historical | 7.05 |
| Documentary | 6.94 |
| Interviews | 6.88 |
| Anime | 6.67 |
| Biopic | 6.44 |
| Drama | 6.38 |
| Variety Show | 6.1 |
| Romance | 6.09 |
| Musical | 5.92 |
| Rom-Com | 5.84 |
| Satire | 5.83 |
| Action | 5.75 |
| Comedy | 5.74 |
| Thriller | 5.7 |
| Science Fiction | 5.61 |
| Supernatural | 5.4 |
| Horror | 5.36 |
| Mystery | 5.13 |

## Q2. Which genres have an average IMDb score higher than 7.5?

Rows returned: **1**

| Genre | avg_imdb_score |
|---|---|
| Concert Film | 7.63 |

## Q3. List Netflix Original titles in descending order of their IMDb scores.

Rows returned: **584** (first 12 shown)

| Title | IMDBScore |
|---|---|
| David Attenborough: A Life on Our Planet | 9.0 |
| Emicida: AmarElo - It's All For Yesterday | 8.6 |
| Springsteen on Broadway | 8.5 |
| Ben Platt: Live from Radio City Music Hall | 8.4 |
| Taylor Swift: Reputation Stadium Tour | 8.4 |
| Winter on Fire: Ukraine's Fight for Freedom | 8.4 |
| Cuba and the Cameraman | 8.3 |
| Dancing with the Birds | 8.3 |
| 13th | 8.2 |
| Disclosure: Trans Lives on Screen | 8.2 |
| Klaus | 8.2 |
| Seaspiracy | 8.2 |

## Q4. Retrieve the top 10 longest Netflix Originals by runtime.

Rows returned: **10**

| Title | runtime_minutes |
|---|---|
| The Irishman | 209 |
| Da 5 Bloods | 155 |
| Springsteen on Broadway | 153 |
| Citation | 151 |
| The Forest of Love | 151 |
| Ludo | 149 |
| Raat Akeli Hai | 149 |
| The Last Days of American Crime | 149 |
| Army of the Dead | 148 |
| Drive | 147 |

## Q5. Retrieve the titles of Netflix Originals along with their respective genres.

Rows returned: **584** (first 12 shown)

| Title | Genre |
|---|---|
| 6 Underground | Action |
| All Because of You | Action |
| Drive | Action |
| Earth and Blood | Action |
| Extraction | Action |
| Game Over, Man! | Action |
| How It Ends | Action |
| Mowgli: Legend of the Jungle | Action |
| Okja | Action |
| Point Blank | Action |
| Polar | Action |
| Sand Castle | Action |

## Q6. Rank Netflix Originals based on their IMDb scores within each genre.

Rows returned: **584** (first 10 shown, Documentary and Drama)

| Genre | Title | IMDBScore | rank_in_genre |
|---|---|---|---|
| Documentary | David Attenborough: A Life on Our Planet | 9.0 | 1 |
| Documentary | Emicida: AmarElo - It's All For Yesterday | 8.6 | 2 |
| Documentary | Winter on Fire: Ukraine's Fight for Freedom | 8.4 | 3 |
| Documentary | Cuba and the Cameraman | 8.3 | 4 |
| Documentary | Dancing with the Birds | 8.3 | 4 |
| Drama | Marriage Story | 7.9 | 1 |
| Drama | The Irishman | 7.8 | 2 |
| Drama | The Trial of the Chicago 7 | 7.8 | 2 |
| Drama | Beasts of No Nation | 7.7 | 4 |
| Drama | Roma | 7.7 | 4 |

## Q7. Which Netflix Originals have IMDb scores higher than the average IMDb score of all titles?

Rows returned: **322** (first 12 shown)

| Title | IMDBScore |
|---|---|
| David Attenborough: A Life on Our Planet | 9.0 |
| Emicida: AmarElo - It's All For Yesterday | 8.6 |
| Springsteen on Broadway | 8.5 |
| Ben Platt: Live from Radio City Music Hall | 8.4 |
| Taylor Swift: Reputation Stadium Tour | 8.4 |
| Winter on Fire: Ukraine's Fight for Freedom | 8.4 |
| Cuba and the Cameraman | 8.3 |
| Dancing with the Birds | 8.3 |
| 13th | 8.2 |
| Disclosure: Trans Lives on Screen | 8.2 |
| Klaus | 8.2 |
| Seaspiracy | 8.2 |

## Q8. How many Netflix Originals are there in each genre?

Rows returned: **19**

| Genre | total_titles |
|---|---|
| Documentary | 159 |
| Drama | 105 |
| Comedy | 86 |
| Thriller | 48 |
| Rom-Com | 43 |
| Anime | 24 |
| Action | 20 |
| Horror | 19 |
| Science Fiction | 17 |
| Romance | 14 |
| Biopic | 10 |
| Interviews | 9 |
| Musical | 9 |
| Concert Film | 6 |
| Variety Show | 5 |
| Satire | 4 |
| Mystery | 3 |
| Historical | 2 |
| Supernatural | 1 |

## Q9. Which genres have more than 5 Netflix Originals with an IMDb score higher than 8?

Rows returned: **1**

| Genre | titles_above_8 |
|---|---|
| Documentary | 12 |

## Q10. What are the top 3 genres with the highest average IMDb scores, and how many Netflix Originals do they have?

Rows returned: **3**

| Genre | avg_imdb_score | total_titles |
|---|---|---|
| Concert Film | 7.63 | 6 |
| Historical | 7.05 | 2 |
| Documentary | 6.94 | 159 |

## B1. Fairer version of Q10: top 3 genres by average score, but only genres with at least 10 titles.

Rows returned: **3**

| Genre | avg_imdb_score | total_titles |
|---|---|---|
| Documentary | 6.94 | 159 |
| Anime | 6.67 | 24 |
| Biopic | 6.44 | 10 |

## B2. One summary table per genre: titles, average score, best score, average runtime.

Rows returned: **19**

| Genre | total_titles | avg_imdb_score | best_score | avg_runtime_min |
|---|---|---|---|---|
| Documentary | 159 | 6.94 | 9.0 | 79 |
| Drama | 105 | 6.38 | 7.9 | 107 |
| Comedy | 86 | 5.74 | 7.6 | 97 |
| Thriller | 48 | 5.7 | 7.3 | 109 |
| Rom-Com | 43 | 5.84 | 7.2 | 101 |
| Anime | 24 | 6.67 | 8.2 | 59 |
| Action | 20 | 5.75 | 7.3 | 108 |
| Horror | 19 | 5.36 | 6.6 | 104 |
| Science Fiction | 17 | 5.61 | 6.6 | 103 |
| Romance | 14 | 6.09 | 6.9 | 102 |
| Biopic | 10 | 6.44 | 7.3 | 107 |
| Interviews | 9 | 6.88 | 8.5 | 49 |
| Musical | 9 | 5.92 | 7.7 | 97 |
| Concert Film | 6 | 7.63 | 8.4 | 99 |
| Variety Show | 5 | 6.1 | 7.5 | 59 |
| Satire | 4 | 5.83 | 5.9 | 80 |
| Mystery | 3 | 5.13 | 6.1 | 97 |
| Historical | 2 | 7.05 | 7.2 | 131 |
| Supernatural | 1 | 5.4 | 5.4 | 92 |

## B3. Best title in every genre (ROW_NUMBER picks exactly one per genre; Title breaks ties).

Rows returned: **19**

| Genre | best_title | IMDBScore |
|---|---|---|
| Documentary | David Attenborough: A Life on Our Planet | 9.0 |
| Interviews | Springsteen on Broadway | 8.5 |
| Concert Film | Ben Platt: Live from Radio City Music Hall | 8.4 |
| Anime | Klaus | 8.2 |
| Drama | Marriage Story | 7.9 |
| Musical | Anima | 7.7 |
| Comedy | Ludo | 7.6 |
| Variety Show | John Mulaney & the Sack Lunch Bunch | 7.5 |
| Action | Okja | 7.3 |
| Biopic | Dolemite Is My Name | 7.3 |
| Thriller | Raat Akeli Hai | 7.3 |
| Historical | The King | 7.2 |
| Rom-Com | Love per Square Foot | 7.2 |
| Romance | Our Souls at Night | 6.9 |
| Horror | Bulbbul | 6.6 |
| Science Fiction | Space Sweepers | 6.6 |
| Mystery | Lost Girls | 6.1 |
| Satire | Frankenstein's Monster's Monster, Frankenstein | 5.9 |
| Supernatural | Freaks: You're One of Us | 5.4 |

## B4. Titles released per year and the change from the year before (LAG looks at the previous row).

Rows returned: **8**

| release_year | titles | change_vs_previous_year |
|---|---|---|
| 2014 | 1 |  |
| 2015 | 8 | 7.0 |
| 2016 | 30 | 22.0 |
| 2017 | 67 | 37.0 |
| 2018 | 98 | 31.0 |
| 2019 | 125 | 27.0 |
| 2020 | 183 | 58.0 |
| 2021 | 72 | -111.0 |

## B5. Languages with at least 10 titles: how many titles and average score.

Rows returned: **6**

| Language | total_titles | avg_imdb_score |
|---|---|---|
| English | 420 | 6.39 |
| Spanish | 34 | 6.31 |
| Hindi | 33 | 5.98 |
| French | 20 | 5.77 |
| Italian | 14 | 5.54 |
| Portuguese | 12 | 6.22 |

## B6. Score bands with CASE, and the share of all titles in each band.

Rows returned: **4**

| score_band | titles | pct_of_all_titles |
|---|---|---|
| 1. Below 5 | 54 | 9.2 |
| 2. 5.0 to 6.9 | 378 | 64.7 |
| 3. 7.0 to 7.9 | 135 | 23.1 |
| 4. 8.0 and above | 17 | 2.9 |

## B7. Titles that are both above the overall average score AND longer than the average runtime of their own genre.

Rows returned: **15**

| Genre | Title | IMDBScore | Runtime |
|---|---|---|---|
| Documentary | David Attenborough: A Life on Our Planet | 9.0 | 83 |
| Documentary | Emicida: AmarElo - It's All For Yesterday | 8.6 | 89 |
| Interviews | Springsteen on Broadway | 8.5 | 153 |
| Concert Film | Taylor Swift: Reputation Stadium Tour | 8.4 | 125 |
| Documentary | Winter on Fire: Ukraine's Fight for Freedom | 8.4 | 91 |
| Documentary | Cuba and the Cameraman | 8.3 | 114 |
| Documentary | 13th | 8.2 | 100 |
| Documentary | Disclosure: Trans Lives on Screen | 8.2 | 107 |
| Anime | Klaus | 8.2 | 97 |
| Documentary | Seaspiracy | 8.2 | 89 |
| Documentary | The Three Deaths of Marisela Escobedo | 8.2 | 109 |
| Documentary | Chasing Coral | 8.1 | 89 |
| Documentary | My Octopus Teacher | 8.1 | 85 |
| Documentary | Rising Phoenix | 8.1 | 106 |
| Documentary | Struggle: The Life and Lost Art of Szukaiski | 8.0 | 105 |
