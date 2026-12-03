import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string
import simplifile

fn count_squares(trees: set.Set(#(Int, Int)), start: #(Int, Int), offset: Int) {
  case offset {
    0 -> 0
    _ -> {
      let is_square =
        [
          #(start.0 - offset, start.1),
          #(start.0 - offset, start.1 - offset),
          #(start.0, start.1 - offset),
        ]
        |> list.all(set.contains(trees, _))

      case is_square {
        True -> 1 + count_squares(trees, start, offset - 1)
        False -> count_squares(trees, start, offset - 1)
      }
    }
  }
}

fn part01(trees: List(#(Int, Int))) -> Int {
  let trees_set = set.from_list(trees)
  list.fold(trees, 0, fn(squares, tree) {
    let max = int.min(tree.0, tree.1)
    squares + count_squares(trees_set, tree, max)
  })
}

fn count_rotated_squares(
  trees: set.Set(#(Int, Int)),
  start: #(Int, Int),
  offset: Int,
  max_offset: Int,
  rotation: Int,
) {
  case offset {
    0 ->
      case rotation {
        0 -> 0
        _ ->
          count_rotated_squares(
            trees,
            start,
            max_offset,
            max_offset,
            rotation - 1,
          )
      }
    _ -> {
      let is_square =
        [
          #(start.0 - offset, start.1 + rotation),
          #(start.0 - offset - rotation, start.1 - offset + rotation),
          #(start.0 - rotation, start.1 - offset),
        ]
        |> list.all(set.contains(trees, _))

      case is_square {
        True ->
          1
          + count_rotated_squares(
            trees,
            start,
            offset - 1,
            max_offset,
            rotation,
          )
        False ->
          count_rotated_squares(trees, start, offset - 1, max_offset, rotation)
      }
    }
  }
}

fn part02(trees: List(#(Int, Int)), size: Int) -> Int {
  let trees_set = set.from_list(trees)
  list.fold(trees, 0, fn(squares, tree) {
    let max = int.min(tree.0, tree.1)
    let max_rotation = size - tree.1 - 1
    squares + count_rotated_squares(trees_set, tree, max, max, max_rotation)
  })
}

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "input/day03.txt")

  let input =
    input
    |> string.trim
    |> string.split("\n")
    |> list.map(string.split(_, ""))
  let size = list.length(input)
  let trees =
    input
    |> list.index_fold([], fn(trees, line, i) {
      list.index_fold(line, trees, fn(trees, x, j) {
        case x {
          "#" -> [#(i, j), ..trees]
          _ -> trees
        }
      })
    })
  part01(trees) |> int.to_string |> io.println
  part02(trees, size) |> int.to_string |> io.println
}
