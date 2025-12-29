#!/bin/python3

import math
import os
import random
import re
import sys

#
# Complete the 'plusMinus' function below.
#
# The function accepts INTEGER_ARRAY arr as parameter.
#

def plusMinus(arr):
    counters = [0, 0, 0]
    lentgh = len(arr)
    
    for i in arr:
        if (i > 0):
            counters[0] += 1
        elif (i == 0):
            counters[2] += 1
        else:
            counters[1] += 1
    
    for i in range(3):
        result = counters[i] / lentgh
        print ("%.6f" % result)

if __name__ == '__main__':
    n = int(input().strip())

    arr = list(map(int, input().rstrip().split()))

    plusMinus(arr)
