import AoCCommon
import Foundation

struct Day01: AdventDay, Sendable {
  let sortedIds: [(Int, Int)]
  let day = 1
  let puzzleName: String = "--- Day 1: Dusty Shed ---"

  init(data: String) {
    let counts = try! Dictionary(
      NumberList()
        .parse(data.trimmingCharacters(in: .newlines))
        .map { ($0, 1) },
      uniquingKeysWith: +,
    )
    sortedIds = counts.sorted { $0.value > $1.value }
  }

  /// => 558775350
  func part1() async throws -> Int {
    sortedIds.prefix(3).map(\.0).reduce(1, *)
  }

  /// => 85599756
  func part2() async throws -> Int {
    sortedIds.suffix(3).map(\.0).reduce(1, *)
  }
}
