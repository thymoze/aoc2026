import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/pair
import gleam/string
import simplifile

fn occurrences(input: List(Int)) -> List(Int) {
  input
  |> list.fold(from: dict.new(), with: fn(d, x) {
    dict.upsert(d, x, fn(i) {
      case i {
        Some(i) -> i + 1
        None -> 1
      }
    })
  })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.map(pair.first)
}

fn part01(input: List(Int)) {
  occurrences(input)
  |> list.take(3)
  |> int.product
}

fn part02(input: List(Int)) {
  occurrences(input)
  |> list.reverse
  |> list.take(3)
  |> int.product
}

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "input/day01.txt")
  let assert Ok(input) = input |> string.split("\n") |> list.try_map(int.parse)
  part01(input) |> int.to_string |> io.println
  part02(input) |> int.to_string |> io.println
}
