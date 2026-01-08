#!/bin/python3

import math
import os
import random
import re
import sys

#
# Complete the 'staircase' function below.
#
# The function accepts INTEGER n as parameter.
#

def staircase(n):
    # Write your code here
    for i in range(n, 0, -1):
        spaces = i - 1
        blocks = n - spaces
        for j in range(spaces):
            print(" ", end="")
        for z in range(blocks):
            print("#", end="")
        if (i > 1):
            print("")
       

if __name__ == '__main__':
    n = int(input().strip())

    staircase(n)
