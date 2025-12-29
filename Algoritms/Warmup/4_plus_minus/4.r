

#
# Complete the 'plusMinus' function below.
#
# The function accepts INTEGER_ARRAY arr as parameter.
#

plusMinus <- function(arr) {
    counters <- c(0, 0, 0)
    len <- length(arr)
    
    for (i in arr) {
        # r does NOT have nore ++ neither +=
        if (i > 0) {
           counters[1] <- counters[1] + 1
        } else if (i == 0) {
           counters[3] <- counters[3] + 1
        } else {
           counters[2] <- counters[2] + 1
        }
    }
    
    for (i in counters) {
        result <- i / len
        # sprintf("%.6f", result) or format(result, nsmall = 6)
        # result <- sprintf("%.6f", result)
        result <- format(result, nsmall = 6)
        cat(result, "\n")
         
    }
}

stdin <- file('stdin')
open(stdin)

n <- as.integer(trimws(readLines(stdin, n = 1, warn = FALSE), which = "both"))

arr <- strsplit(trimws(readLines(stdin, n = 1, warn = FALSE), which = "right"), " ")[[1]]
arr <- as.integer(arr)

plusMinus(arr)

close(stdin)
