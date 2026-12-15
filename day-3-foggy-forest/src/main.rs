use std::fs;

const TREE: char = '#';

fn main() {
    let input = fs::read_to_string("./input.txt").unwrap();
    let lines = Vec::from_iter(input.lines().map(|i| Vec::from_iter(i.chars())));

    let mut square_count = 0;

    for (lno, l) in lines.clone().into_iter().enumerate() {
        for (cno, c) in l.clone().into_iter().enumerate() {
            if c != TREE {
                continue;
            };

            for i in cno + 1..l.len() {
                if l[i] != TREE {
                    continue;
                }

                if let Some(x) = lines.get(lno + (i - cno)) {
                    if x[cno] == TREE && x[i] == TREE {
                        square_count += 1
                    }
                }
            }
        }
    }

    println!("The amount of squares is {square_count}")
}
