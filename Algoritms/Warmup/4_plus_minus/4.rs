use std::io::{self, BufRead};

/*
 * Complete the 'plusMinus' function below.
 *
 * The function accepts INTEGER_ARRAY arr as parameter.
 */

fn plusMinus(arr: &[i32]) {
    let mut counters = vec![0, 0, 0];
    let len = arr.len();
    for &i in arr.iter() {
        if i > 0 {
            counters[0] += 1;
        } else if i == 0 {
            counters[2] += 1;
        } else {
            counters[1] += 1;
        }
    }
    
    for &i in counters.iter() {
        let  result =  (i as f32 / len as f32);
        println!("{:6}", result);
    }
}

fn main() {
    let stdin = io::stdin();
    let mut stdin_iterator = stdin.lock().lines();

    let n = stdin_iterator.next().unwrap().unwrap().trim().parse::<i32>().unwrap();

    let arr: Vec<i32> = stdin_iterator.next().unwrap().unwrap()
        .trim_end()
        .split(' ')
        .map(|s| s.to_string().parse::<i32>().unwrap())
        .collect();

    plusMinus(&arr);
}
