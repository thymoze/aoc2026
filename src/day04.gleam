import gleam/bool
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

type Color {
  R
  O
  Y
  G
  B
  V
}

type Colors =
  List(#(Int, Color))

type Equiv =
  dict.Dict(Int, Color)

fn calc_equivalence_groups(stride: Int, colors: Colors) -> Result(Equiv, Nil) {
  colors
  |> list.try_fold(dict.new(), fn(equiv, color) {
    let group = color.0 % stride
    case dict.get(equiv, group) {
      Ok(c) ->
        case c == color.1 {
          True -> Ok(equiv)
          False -> Error(Nil)
        }
      Error(Nil) -> Ok(dict.insert(equiv, group, color.1))
    }
  })
}

fn calc_instructions(
  current: Int,
  max: Int,
  colors: Colors,
) -> Result(#(Int, Equiv), Nil) {
  use <- bool.guard(when: current > max, return: Error(Nil))

  case calc_equivalence_groups(current, colors) {
    Ok(equiv) -> Ok(#(current, equiv))
    Error(Nil) -> calc_instructions(current + 1, max, colors)
  }
}

fn parse(barcode: List(String)) -> Colors {
  barcode
  |> list.index_map(fn(x, i) { #(i + 1, x) })
  |> list.filter(fn(x) { x.1 != "?" })
  |> list.map(fn(x) {
    #(x.0, case x.1 {
      "r" -> R
      "o" -> O
      "y" -> Y
      "g" -> G
      "b" -> B
      "v" -> V
      c -> panic as { "Unknown color " <> c }
    })
  })
}

fn part01(barcodes: List(List(String))) -> Int {
  barcodes
  |> list.map(fn(barcode) {
    let colors = parse(barcode)
    let assert Ok(#(result, _)) =
      calc_instructions(1, list.length(barcode), colors)
    result
  })
  |> int.sum
}

fn part02(barcode: List(String)) -> Int {
  let colors = parse(barcode)
  let assert Ok(#(result, _)) =
    calc_instructions(1, list.length(barcode), colors)
  result
}

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "input/day04.txt")

  let barcodes =
    input |> string.trim |> string.split("\n") |> list.map(string.split(_, ""))
  let barcode = list.flatten(barcodes)

  part01(barcodes) |> int.to_string |> io.println
  part02(barcode) |> int.to_string |> io.println
}
