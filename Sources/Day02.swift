import AoCCommon
import Foundation

struct Day02: AdventDay, Sendable {
  // Save your data in a corresponding text file in the `Data` directory.
  let waypoints: [Int]
  let day = 2
  let cycleLength = 6
  let puzzleName: String = "--- Day 2: Fulminating Farmland ---"

  init(data: String) {
    let line = data.trimmingCharacters(in: .newlines)
    waypoints = line.map(Self.waypointIdx)
  }

  /// => 3268
  func part1() async throws -> Int {
    var current = 0
    var accum = 0

    for next in waypoints {
      accum += distance(current, next)
      current = next
    }

    return accum
  }

  /// => 5575
  func part2() async throws -> Int {
    var current = 0
    var accum = 0

    for (idx, count) in sortedWaypoints(waypoints: waypoints) {
      accum += distance(current, idx)
      accum += (count - 1) * cycleLength
      current = idx
    }

    return accum
  }
}

extension Day02 {
  /// Transform a character waypoint into it's position index.
  static func waypointIdx(_ c: Character) -> Int {
    switch c {
    case "r": 0
    case "o": 1
    case "y": 2
    case "g": 3
    case "b": 4
    case "v": 5
    default: fatalError("Unknown character \(c)")
    }
  }

  /// Distance between waypoint indices
  func distance(_ start: Int, _ end: Int) -> Int {
    guard start != end else { return cycleLength }
    return mod(end - start, cycleLength)
  }

  func sortedWaypoints(waypoints: [Int]) -> [(Int, Int)] {
    let pairs = waypoints.frequencyPairs()
    let red = pairs.first(where: { $0.0 == 0 })
    let rest = pairs.filter { $0.0 != 0 }.sorted { $0.0 > $1.0 }

    if let red {
      return [red] + rest
    } else {
      return rest
    }
  }
}
