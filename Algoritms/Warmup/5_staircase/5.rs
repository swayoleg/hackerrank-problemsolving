use std::io::{self, BufRead};

/*
 * Complete the 'staircase' function below.
 *
 * The function accepts INTEGER n as parameter.
 */

fn staircase(n: i32) {
    for i in (1..=n).rev() {
        let spaces: i32 = i - 1;
        let blocks: i32 = n - spaces;
        
        for j in 0..spaces {
            print!(" ");
        }
        for z in 0..blocks {
            print!("#");
        }
        if i > 1 {
            print!("\n");
        }
    }
}

fn main() {
    let stdin = io::stdin();
    let mut stdin_iterator = stdin.lock().lines();

    let n = stdin_iterator.next().unwrap().unwrap().trim().parse::<i32>().unwrap();

    staircase(n);
}
