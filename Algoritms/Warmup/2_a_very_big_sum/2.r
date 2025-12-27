suppressMessages(library(bit64))

#
# Complete the 'aVeryBigSum' function below.
#
# The function is expected to return a LONG_INTEGER.
# The function accepts LONG_INTEGER_ARRAY ar as parameter.
#

aVeryBigSum <- function(ar) {
    ar <- as.numeric(ar);
    sum <- 0;
    for (x in ar) {
        sum <- sum + x;
    }
    return (sum);
}
##   return(sum(as.numeric(ar))) also works

stdin <- file('stdin')
open(stdin)

fptr <- file(Sys.getenv("OUTPUT_PATH"))
open(fptr, open = "w")

arCount <- as.integer(trimws(readLines(stdin, n = 1, warn = FALSE), which = "both"))
ar <- strsplit(trimws(readLines(stdin, n = 1, warn = FALSE), which = "right"), " ")[[1]]
ar <- as.integer64(ar)

result <- aVeryBigSum(ar)

writeLines(as.character(result), con = fptr)

close(stdin)
close(fptr)
