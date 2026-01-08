<?php

/*
 * Complete the 'staircase' function below.
 *
 * The function accepts INTEGER n as parameter.
 */

function staircase($n) {
    // Write your code here
    
    
    for ($i = $n; $i > 0; $i--) {
        $spaces = $i - 1;
        $blocks = $n - $spaces;
        for ($j = 0; $j < $spaces; $j++) {
            echo " ";
        }
        for ($z = 0; $z < $blocks; $z++) {
            echo "#";
        }
        if ($i > 1) {
            echo PHP_EOL;
        }
        
    }
}

$n = intval(trim(fgets(STDIN)));

staircase($n);
