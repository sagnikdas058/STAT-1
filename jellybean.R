## Find out your working directory
getwd()
setwd("C:\\Users\\R O G\\OneDrive\\Desktop\\STATISTICS-1\\Jellybean")
getwd()

jelly <- read.csv("jelly.csv")

library(readxl)

colnames(jelly)

 dev.off()   # clears the current plotting device

# Rename column
colnames(jelly)[colnames(jelly) == "X219"] <- "jellybean"

x11(width=7, height=5)



# Reset margins
par(mar = c(5, 5, 4, 2) + 0.1)

# Strip chart
stripchart(log10(jelly$jellybean),
           method = "jitter",
           pch = 25,
           cex=.4,
           col = "red",
           main = "(a) Stripchart of Jelly Bean Guesses",
           cex.main=.8,
           cex.lab=0.5,
           cex.axis=0.5,
           xlab = "Guess at number of beans in jar")


# Boxplot (part b)
boxplot(log10(jelly$jellybean),
        horizontal = TRUE,
        col = "lightgray",
        main = "(b) Boxplot of Jelly Bean Guesses",
        xlab = "Guess at number of beans in jar")
mean(jelly$jellybean)
 mode(jelly$jellybean)
# Histogram (part c)
hist(jelly$jellybean,
     breaks = 30,         # number of bins (you can adjust)
     col = "lightgray",   # fill color
     border = "black",    # outline color
     main = "(c) Histogram of Jelly Bean Guesses",
     xlab = "Guess at number of beans in jar",
     ylab = "Frequency")


stripchart(log10(jelly$jellybean),
           method = "jitter",
           pch = 19,
           col = "black",
           main = "(a) Stripchart of Jelly Bean Guesses (log scale)",
           xlab = "log10(Guess at number of beans in jar)")


boxplot(log10(jelly$jellybean),
        horizontal = TRUE,
        main = "(b) Boxplot of Jelly Bean Guesses (log scale)",
        xlab = "log10(Guess at number of beans in jar)")


hist(log10(jelly$jellybean),
     breaks = 30,
     col = "black",
     main = "(c) Histogram of Jelly Bean Guesses (log scale)",
     xlab = "log10(Guess at number of beans in jar)")

rm(list = ls())

# Load the jellybean data from the CSV file
jelly <- read.csv("jelly.csv", header = FALSE)
colnames(jelly) <- "jellybean"

# True number of jellybeans
true_value <- 1616

# Calculate how many guesses are below the true value
count_below_true <- sum(jelly$jellybean < true_value)

# Calculate percentage of guesses below true value
percentage_below_true <- (count_below_true / nrow(jelly)) * 100

# Calculate median, mean, and mode
median_guess <- median(jelly$jellybean)
mean_guess <- mean(jelly$jellybean)

# Function to calculate the mode
get_mode <- function(v) {
  uniqv <- unique(v)
  uniqv[which.max(tabulate(match(v, uniqv)))]
}
mode_guess <- get_mode(jelly$jellybean)

# Calculate absolute and percentage difference from true value for median, mode, and mean
median_diff_abs <- median_guess - true_value
median_diff_pct <- (median_diff_abs / true_value) * 100

mode_diff_abs <- mode_guess - true_value
mode_diff_pct <- (mode_diff_abs / true_value) * 100

mean_diff_abs <- mean_guess - true_value
mean_diff_pct <- (mean_diff_abs / true_value) * 100

# Print all results
cat("Number of guesses below true value:", count_below_true, "\n")
cat("Percentage of guesses below true value:", percentage_below_true, "%\n\n")

cat("Median guess:", median_guess, "\n")
cat("Median difference (absolute):", median_diff_abs, "\n")
cat("Median difference (percentage):", median_diff_pct, "%\n\n")

cat("Mode guess:", mode_guess, "\n")
cat("Mode difference (absolute):", mode_diff_abs, "\n")
cat("Mode difference (percentage):", mode_diff_pct, "%\n\n")

cat("Mean guess:", mean_guess, "\n")
cat("Mean difference (absolute):", mean_diff_abs, "\n")
cat("Mean difference (percentage):", mean_diff_pct, "%\n")



