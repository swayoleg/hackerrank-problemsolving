

#
# Complete the 'simpleArraySum' function below.
#
# The function is expected to return an INTEGER.
# The function accepts INTEGER_ARRAY ar as parameter.
#

simpleArraySum <- function(ar) {
    sum = 0;
    for (x in ar) {
        sum <- sum + x;
    }
    return (sum);
}

stdin <- file('stdin')
open(stdin)

fptr <- file(Sys.getenv("OUTPUT_PATH"))
open(fptr, open = "w")

arCount <- as.integer(trimws(readLines(stdin, n = 1, warn = FALSE), which = "both"))
ar <- strsplit(trimws(readLines(stdin, n = 1, warn = FALSE), which = "right"), " ")[[1]]
ar <- as.integer(ar)

result <- simpleArraySum(ar)

writeLines(as.character(result), con = fptr)

close(stdin)
close(fptr)
