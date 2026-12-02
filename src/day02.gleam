import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

const waypoints = "oygbvr"

fn index(x: String) -> Int {
  let assert Ok(#(split, _)) = string.split_once(waypoints, x)
  string.length(split)
}

fn part01(input: List(String)) -> Int {
  input
  |> list.fold(0, fn(d, x) {
    let idx = index(x)
    let assert Ok(dist) = int.modulo(idx - d, string.length(waypoints))
    d + dist + 1
  })
}

fn part02(input: List(String)) -> Int {
  input
  |> list.sort(fn(a, b) { int.compare(index(b), index(a)) })
  |> part01
}

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "input/day02.txt")
  let input = input |> string.split("")
  part01(input) |> int.to_string |> io.println
  part02(input) |> int.to_string |> io.println
}
