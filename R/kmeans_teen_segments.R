# ==============================================================================
# Teen market segmentation with k-means clustering
# ==============================================================================
# Purpose  : Segment teenage social media users into groups based on the
#            interests expressed in their profiles.
# Input    : data/snsdata.csv  (see data/README.md for how to obtain it)
# Outputs  : output/cluster_centers.csv, output/cluster_profiles.csv
# Run from : the project root (open the folder as an RStudio project, or
#            setwd() to it before sourcing this script)
# Packages : base R only
# Based on : Lantz, B. "Machine Learning with R", Chapter 9 (Packt),
#            adapted and reorganized for this repository.
# ==============================================================================

# ---- 1. Load data ------------------------------------------------------------
data_path <- file.path("data", "snsdata.csv")
if (!file.exists(data_path)) {
  stop("Data file not found at '", data_path, "'. See data/README.md.")
}
dir.create("output", showWarnings = FALSE)

teens <- read.csv(data_path)
str(teens)

# ---- 2. Explore and prepare the data -----------------------------------------

## 2a. Missing values in gender and age
table(teens$gender, useNA = "ifany")
summary(teens$age)

## 2b. Treat implausible ages as missing (keep teens aged 13-19)
teens$age <- ifelse(teens$age >= 13 & teens$age < 20, teens$age, NA)
summary(teens$age)

## 2c. Dummy-code gender; missing gender gets its own indicator
teens$female    <- ifelse(teens$gender == "F" & !is.na(teens$gender), 1, 0)
teens$no_gender <- ifelse(is.na(teens$gender), 1, 0)

# Check the recoding
table(teens$gender, useNA = "ifany")
table(teens$female, useNA = "ifany")
table(teens$no_gender, useNA = "ifany")

## 2d. Impute missing ages with the mean age of each graduation cohort
aggregate(data = teens, age ~ gradyear, mean, na.rm = TRUE)

ave_age <- ave(teens$age, teens$gradyear,
               FUN = function(x) mean(x, na.rm = TRUE))
teens$age <- ifelse(is.na(teens$age), ave_age, teens$age)

# Confirm no missing ages remain
summary(teens$age)

# ---- 3. Train the model ------------------------------------------------------
# Columns 5:40 are the 36 interest keywords. Standardize them so that no single
# term dominates the distance calculation.
interests   <- teens[, 5:40]
interests_z <- as.data.frame(lapply(interests, scale))

set.seed(2345)
teen_clusters <- kmeans(interests_z, centers = 5)

# ---- 4. Evaluate the clusters ------------------------------------------------
# Cluster sizes
print(teen_clusters$size)

# Cluster centers (in standardized units)
print(teen_clusters$centers)
write.csv(teen_clusters$centers,
          file.path("output", "cluster_centers.csv"))

# ---- 5. Profile the clusters -------------------------------------------------
# Attach cluster IDs to the original data
teens$cluster <- teen_clusters$cluster
teens[1:5, c("cluster", "gender", "age", "friends")]

# Mean age, proportion female, and mean friend count per cluster
cluster_profiles <- aggregate(cbind(age, female, friends) ~ cluster,
                              data = teens, FUN = mean)
cluster_profiles$size <- teen_clusters$size
print(cluster_profiles)
write.csv(cluster_profiles,
          file.path("output", "cluster_profiles.csv"),
          row.names = FALSE)
