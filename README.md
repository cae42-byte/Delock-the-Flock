# Delock the Flock

A database design project on automated license plate readers (ALPRs) in California, built from real public data.

**CS 325: Database Design, Cal Poly Humboldt, Fall 2026**

Team project with Kathleen Quinn and Brynna Robbins. Carla Esparza led the project's data work: built the full pipeline in this repo (cleaning, geolocation, county analysis, search-record review) and the populate script.

## The question

Flock Safety license plate cameras are spreading fast, and they're run by police, private businesses and HOAs alike. Our scenario is a civic-accountability platform where people can see which cameras exist, who operates them, and who has searched the data. We designed the Oracle database for that platform and filled it with real data wherever real data exists.

## What we found

- **21,402 mapped ALPR cameras in California, 76% of them Flock Safety.** About 77% have no operator listed.
- **Public records lag behind what's on the street.** Seven rural counties have mapped cameras but no ALPR record in the EFF Atlas of Surveillance. Riverside County has 2,383 mapped cameras against 12 documented ALPR agencies.
- **Private cameras feed a police-facing network.** About 460 cameras are run by big-box stores, mostly Home Depot and Lowe's, many in cities where police also use Flock.
- **"1,612 immigration searches" shrinks to 21.** After reading every stated reason, most California searches in the audit-log file were logged under Operation Stonegarden (a DHS grant) or only mention DHS, and 26 were Home Depot theft cases hidden behind the typo "Home Deport." Only 21 plausibly relate to immigration enforcement; 8 were connected to protests.

## What's in this repo

| File | What it is |
|---|---|
| `deflock_pipeline.ipynb` | The whole pipeline, start to finish: clean → locate → combine → findings → database tables → checks → SQL |
| `data/raw/` | The two public inputs (Atlas export, camera map) |
| `data/reference/domain_dictionary.csv` | Our column domains (physical and logical type, source for each column) |
| `data/reviewed/query_real_fields.csv` | The 20 real search reasons we used, each read by hand |
| `output/325populate.sql` | Insert script for all 19 tables (created when you run the notebook) |
| `output/tables/` | Every cleaned and database-shaped table as CSV |

## Pipeline

1. **Clean the Atlas:** filter to California, fix typos, split multi-vendor cells (1NF), reshape source links from columns to rows, build normalized tables with key checks
2. **Clean the camera map:** standardize manufacturers, merge operator spellings, group operators (law enforcement, private business, HOA…)
3. **Locate every camera:** spatial join against Census county and city boundaries
4. **County findings:** compare documented agencies to mapped cameras; big-box store cameras
5. **Search records:** label stated reasons; officer names dropped on load
6. **Build the database tables:** 3 sample counties (Riverside, Orange, Humboldt), 15 locations, 20 cameras, plus made-up rows for what has no public data
7. **Check:** every primary and foreign key, plus each real value against its column's domain
8. **Write `325populate.sql`**

## Running it

```bash
pip install -r requirements.txt
jupyter lab deflock_pipeline.ipynb   # then Kernel → Restart Kernel and Run All Cells
```

Step 3 downloads Census boundary files, so it needs an internet connection. Every random choice uses a fixed seed, so the tables come out the same each run.

## Data sources

- [EFF Atlas of Surveillance](https://atlasofsurveillance.org), export of September 24, 2026
- [DeFlock](https://deflock.me) / OpenStreetMap ALPR camera locations
- [U.S. Census Bureau cartographic boundary files](https://www.census.gov/geographies/mapping-files/time-series/geo/cartographic-boundary.html), 2023
- Flock audit-log search records (October 16, 2026). **Not included:** the raw file contains officer names. The notebook drops those columns on load, and without the file it uses the 20 reviewed reasons in `data/reviewed/`.

## Privacy

Everything about clients, subscriptions, plate scans, employees and sightings is made up. Phone numbers use the fictional 555-01xx range and emails use reserved example domains. Organization clients are real groups working on surveillance issues, used for realism only.
