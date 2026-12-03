import Foundation
import AoCCommon

let Tree = Character("#")

struct Day03: AdventDay, Sendable {
  let grid: Grid<Character>
  let trees: Set<Cell>
  let day = 3
  let puzzleName: String = "--- Day 3: Foggy Forest ---"

  init(data: String) {
    let grid = try! Grid(rows: (data.trimmingCharacters(in: .newlines))
      .characterLines())
    self.grid = grid
    trees = grid.cells { $0 == Tree }
  }

  // => 283
  func part1() async throws -> Int {
    countArrangements()
  }

  // => 947
  func part2() async throws -> Int {
    countArrangements(rotated: true)
  }
}

extension Cell {
  fileprivate func sameRow(_ other: Cell) -> Bool {
    // filters out self
    self.row == other.row && self.col < other.col
  }

  fileprivate func inSquare(_ other: Cell) -> Bool {
    // filters out self
    other.row >= self.row && other.col > self.col
  }
}

extension Day03 {
  func isTree(cell: Cell) -> Bool {
    grid.element(cell) == Tree
  }

  func isValid(tl: Cell, tr: Cell) -> Bool {
    let dr = tr.row - tl.row
    let dc = tr.col - tl.col
    let bl = Cell((tl.row + dc), (tl.col - dr))
    let br = Cell(bl.row + dr, bl.col + dc)

    return isTree(cell: bl) && isTree(cell: br)
  }

  func candidateCorners(rotated: Bool = false) -> [(Cell, Cell)] {
    let test: (Cell, Cell) -> Bool = rotated ? { $0.inSquare($1) } : { $0.sameRow($1) }
    return trees.flatMap { tl in
      trees.filter { test(tl, $0) && isValid(tl: tl, tr: $0) }.map { (tl, $0) }
    }
  }

  func countArrangements(rotated: Bool = false) -> Int {
    candidateCorners(rotated: rotated).count
  }
}
