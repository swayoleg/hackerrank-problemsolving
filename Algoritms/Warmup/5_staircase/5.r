

#
# Complete the 'staircase' function below.
#
# The function accepts INTEGER n as parameter.
#

staircase <- function(n) {
    for(i in n:1) {
        spaces <- i - 1;
        blocks <- n - spaces;
        
        if (spaces > 0) {
            for (j in 1:spaces) {
                cat(" ");
            }
        }
        
        for (z in 1:blocks) {
            cat("#");
        }
        if ( i > 0) {
            cat("\n");
        }
    }
}

stdin <- file('stdin')
open(stdin)

n <- as.integer(trimws(readLines(stdin, n = 1, warn = FALSE), which = "both"))

staircase(n)

close(stdin)
