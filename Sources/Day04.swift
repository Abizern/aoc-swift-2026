import Foundation

private let wildcard: UInt8 = UInt8(ascii: "?")

struct Day04: AdventDay, Sendable {
  let barcodes: [String]
  let day = 4
  let puzzleName: String = "--- Day 4: Perilous Pier ---"

  init(data: String) {
    self.barcodes = try! data.trimmingCharacters(in: .newlines).lines()
  }

  /// => 8041
  func part1() async throws -> Int {
    barcodes.reduce(0) { sum, line in
      sum + minInstructions(Array(line.utf8))
    }
  }

  /// => 1601
  func part2() async throws -> Int {
    minInstructions(Array(barcodes.joined().utf8))
  }
}

extension Day04 {
  func validLength(_ barcode: [UInt8], length: Int, scratch: inout [UInt8]) -> Bool {
    for (i, ch) in barcode.enumerated() where ch != wildcard {
      let j = i % length
      let existing = scratch[j]
      if existing == 0 {
        scratch[j] = ch
      } else if existing != ch {
        return false
      }
    }
    return true
  }

  func minInstructions(_ barcode: [UInt8]) -> Int {
    let count = barcode.count
    var scratch = [UInt8](repeating: 0, count: count)

    for l in 1...count {
      for k in 0..<l {
        scratch[k] = 0
      }
      if validLength(barcode, length: l, scratch: &scratch) {
        return l
      }
    }
    return count
  }
}
