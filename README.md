# Teen Market Segmentation with k-means (R)

Unsupervised learning project that groups teenage social media users into
market segments based on the interests listed in their profiles, using
k-means clustering in R.

## Overview

Given 30,000 teen profiles with 36 interest keywords, the script:

1. Cleans the data (removes implausible ages, dummy-codes gender, and imputes
   missing ages using the mean age of each graduation cohort)
2. Standardizes the interest variables with z-scores
3. Fits a k-means model with 5 clusters
4. Profiles each cluster by size, average age, proportion female, and average
   number of friends

## Project structure

```
.
├── R/
│   └── kmeans_teen_segments.R   # full analysis script
├── data/
│   └── README.md                # how to obtain snsdata.csv
├── output/                      # generated cluster tables
├── .gitignore
└── README.md
```

## Getting started

**Requirements:** R (4.0 or later recommended). No additional packages are
needed; the analysis uses base R only.

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/teen-market-segmentation-kmeans.git
   cd teen-market-segmentation-kmeans
   ```
2. Download `snsdata.csv` and place it in `data/` (see [data/README.md](data/README.md)).
3. Run the script from the project root:
   ```r
   source("R/kmeans_teen_segments.R")
   ```

## Outputs

| File | Contents |
|------|----------|
| `output/cluster_centers.csv` | Standardized center of each cluster across the 36 interest terms |
| `output/cluster_profiles.csv` | Cluster size, mean age, proportion female, mean friend count |

## Results

<!-- TODO: add 3-5 sentences describing what each cluster represents, based on
     the cluster centers and profiles from your run. -->

## Possible extensions

- Choose k more rigorously (elbow method, silhouette width) instead of fixing it at 5
- Use `nstart` in `kmeans()` to reduce sensitivity to random initialization
- Visualize cluster centers as a heatmap or with PCA

## Acknowledgements

This analysis is adapted from Chapter 9 of *Machine Learning with R* by
Brett Lantz (Packt Publishing). The dataset comes from the book's companion
materials.
