users <- read.csv("data/raw/users.csv", stringsAsFactors = FALSE)
rentals <- read.csv("data/raw/rentals.csv", stringsAsFactors = FALSE)
listings <- read.csv("data/raw/listings.csv", stringsAsFactors = FALSE)

cat("Initial user rows:", nrow(users), "\n")

renter_users <- users[users$type %in% c("student", "professional"), c("user_id", "type")]
cat("Users with student or professional type:", nrow(renter_users), "\n")

cat("Initial rental rows:", nrow(rentals), "\n")

completed <- rentals[rentals$status == "completed", ]
cat("Completed rental rows:", nrow(completed), "\n")

# Join only to renters' types. No listing join is performed, so completed
# rentals whose listings were deleted remain eligible.
listed_ids <- unique(listings$listing_id)
completed_deleted <- completed[!completed$listing_id %in% listed_ids, ]
eligible <- merge(
  completed,
  renter_users,
  by.x = "renter_id",
  by.y = "user_id",
  all.x = FALSE,
  sort = FALSE
)

eligible_rental_ids <- eligible$rental_id
deleted_completed_eligible <- completed_deleted[
  completed_deleted$renter_id %in% renter_users$user_id,
]
deleted_completed_retained <- sum(
  deleted_completed_eligible$rental_id %in% eligible_rental_ids
)

missing_deleted_completed <- deleted_completed_eligible$rental_id[
  !deleted_completed_eligible$rental_id %in% eligible_rental_ids
]
if (length(missing_deleted_completed) > 0) {
  stop("Validation failed: completed rental(s) for deleted listings were lost.")
}
cat("Completed rentals for deleted listings:", nrow(completed_deleted), "\n")
cat("Deleted-listing completed rentals retained:", deleted_completed_retained, "\n")

cat("Eligible completed rental rows after joining users:", nrow(eligible), "\n")

duplicate_rental_ids <- eligible$rental_id[duplicated(eligible$rental_id)]
if (length(duplicate_rental_ids) > 0) {
  stop("Validation failed: join created duplicate rental IDs.")
}
cat("Rental ID duplicate validation: PASS (0 duplicate rental IDs)\n")

if (nrow(eligible) != length(unique(eligible$rental_id))) {
  stop("Validation failed: eligible rental rows do not match unique rental IDs.")
}
cat("One-row-per-rental validation: PASS\n")

eligible$amount_euros <- eligible$amount / 100

student_count <- sum(eligible$type == "student")
professional_count <- sum(eligible$type == "professional")
cat("Final eligible student rentals:", student_count, "\n")
cat("Final eligible professional rentals:", professional_count, "\n")

professional_mean <- mean(
  eligible$amount_euros[eligible$type == "professional"]
)
student_mean <- mean(
  eligible$amount_euros[eligible$type == "student"]
)

cat("Final average student rental amount (EUR):",
    sprintf("%.1f", round(student_mean, 1)), "\n")
cat("Final average professional rental amount (EUR):",
    sprintf("%.1f", round(professional_mean, 1)), "\n")

answer <- data.frame(
  key = c("question", "professional", "student", "produced_by"),
  value = c(
    "Q2",
    sprintf("%.1f", round(professional_mean, 1)),
    sprintf("%.1f", round(student_mean, 1)),
    "analysis/answer.R"
  )
)

write.csv(
  answer,
  "outputs/answer.csv",
  row.names = FALSE,
  quote = FALSE
)
