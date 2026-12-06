use std::fs;

const SEARCH_MAX: bool = false;

fn main() {
    let input = fs::read_to_string("./input.txt").unwrap();
    let mut input = Vec::from_iter(input.lines().map(|val| val.parse::<usize>().unwrap()));
    let mut results: Vec<usize> = vec![];

    for i in 0..3 {
        let local_input = input.clone();

        let local_input = local_input
            .iter()
            .map(|val| local_input.iter().filter(|f| *f == val).count());

        let pos = local_input
            .clone()
            .position(|val| {
                val == if SEARCH_MAX {
                    local_input.clone().max().unwrap()
                } else {
                    local_input.clone().min().unwrap()
                }
            })
            .unwrap();

        let id = input[pos];
        input.retain(|val| *val != id);

        println!("most/least common id {i}: {id}");
        results.push(id);
    }

    println!(
        "result: {}",
        results.into_iter().reduce(|r, id| r * id).unwrap()
    );
}
