# Makes data/messy/walking_study.xlsx for the page "Clean a Messy File".
# The people and the numbers are made up. In the simulation, walking lowers
# the resting heart rate by 5 beats per minute on average.
# Run it from the project folder. It needs the package openxlsx.

library(openxlsx)
set.seed(2026)

n <- 64
group <- sample(rep(c("Walking", "Control"), each = n / 2))
birth <- as.Date("1950-01-01") + sample(0:16000, n)
before <- round(rnorm(n, mean = 74, sd = 8))
after <- round(74 + 0.7 * (before - 74) + rnorm(n, sd = 5.5) - 5 * (group == "Walking"))

# --- Clean values, as text or numbers, one list for each column
id <- sprintf("P%02d", 1:n)
group_typed <- group
walking <- which(group == "Walking")
control <- which(group == "Control")
group_typed[walking[c(3, 9, 17, 25)]] <- "walking"
group_typed[walking[c(6, 21)]] <- "WALKING"
group_typed[walking[c(12, 28)]] <- "Walk"
group_typed[control[c(2, 8, 15, 30)]] <- "control"
group_typed[control[c(11, 19)]] <- "CONTROL"
group_typed[control[23]] <- "Contol"

birth_typed <- as.list(birth)
text_dates <- c(5, 14, 22, 23, 24, 37, 48, 59)
birth_typed[text_dates] <- format(birth[text_dates], "%d/%m/%Y")
birth_typed[[41]] <- as.Date("2062-08-19")

before_typed <- as.list(before)
after_typed <- as.list(after)
before_typed[[10]] <- paste(before[10], "bpm")
before_typed[[33]] <- paste(before[33], "bpm")
after_typed[[18]] <- paste0(after[18], "bpm")
after_typed[[45]] <- after[45] * 10
before_typed[[52]] <- "?"
after_typed[c(7, 29)] <- list(NULL)
after_typed[[36]] <- 999
after_typed[[50]] <- 999
after_typed[[61]] <- "-"

comment <- rep("", n)
comment[7] <- "moved to another city"
comment[29] <- "didn't come"
comment[36] <- "ill on the day"
comment[52] <- "machine didn't work"

# --- Order of the rows, with two people typed twice and an empty row (NA)
rows <- c(1:20, 20, 21:40, NA, 41:55, 55, 56:n)

wb <- createWorkbook()
addWorksheet(wb, "Data")
writeData(wb, 1, "Walking study, resting heart rate (beats per minute)", startRow = 1)
writeData(wb, 1, "Typed by two people, spring 2026", startRow = 2)
header <- c("Person ID", "Group", "Birth date", "Heart rate BEFORE",
            "Heart rate after 12 weeks", "Comments")
writeData(wb, 1, as.data.frame(t(header)), startRow = 4, colNames = FALSE)

put <- function(x, row, col) {
  if (!is.null(x) && !identical(x, "")) writeData(wb, 1, x, startRow = row, startCol = col)
}
for (k in seq_along(rows)) {
  i <- rows[k]
  if (is.na(i)) next
  put(id[i], k + 4, 1)
  put(group_typed[i], k + 4, 2)
  put(birth_typed[[i]], k + 4, 3)
  put(before_typed[[i]], k + 4, 4)
  put(after_typed[[i]], k + 4, 5)
  put(comment[i], k + 4, 6)
}

last <- length(rows) + 4
put("Mean", last + 1, 1)
put(round(mean(before), 1), last + 1, 4)
put(round(mean(after), 1), last + 1, 5)
setColWidths(wb, 1, 1:6, c(11, 11, 13, 19, 26, 24))

dir.create("data/messy", showWarnings = FALSE)
saveWorkbook(wb, "data/messy/walking_study.xlsx", overwrite = TRUE)
