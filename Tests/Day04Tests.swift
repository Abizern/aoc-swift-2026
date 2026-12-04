import Testing
@testable import AdventOfCode

@Suite("Day04 Tests")
struct Day04Tests {
  @Suite("Tests on sample inputs")
  struct SolutionsTests {
    @Test
    func `Part1 example`() async throws {
      let result = try await Day04(data: testInput1).part1()
      #expect(result == 16)
    }

    @Test
    func `Part2 example`() async throws {
      let result = try await Day04(data: testInput2).part2()
      #expect(result == 16)
    }
  }
}

private let testInput1 =
  """
  rgbrgbrgbr
  ?rv
  o??v???y
  ??bg?v??
  ??b?????
  ???
  """

private let testInput2 =
  """
  rro??
  ?g
  ?g???
  ??r?????
  ??g?
  ??
  yy?v?o
  ???v
  b?g??
  ?y??v?or
  ????r?o
  ??
  ?????
  ?r??v?r
  """
