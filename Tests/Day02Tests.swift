import Testing
@testable import AdventOfCode

@Suite("Day02 Tests")
struct Day02Tests {
  @Suite("Parser Tests")
  struct ParserTests {
    @Test
    func `parser implementation`() throws {
      let day = try Day02(data: #require(testInputs1.first))
      #expect(day.waypoints == [1, 4, 4, 5, 4])
    }
  }

  @Suite("Tests on sample inputs")
  struct SolutionsTests {
    let day = Day02(data: testInputs1.first!)

    @Test(arguments: zip(testInputs1, part1Expected))
    func `Part1 example`(input: String, expected: Int) async throws {
      let result = try await Day02(data: input).part1()
      #expect(result == expected)
    }

    @Test(arguments: zip(testInputs2, part2Expected))
    func `Part2 example`(input: String, expected: Int) async throws {
      let result = try await Day02(data: input).part2()
      #expect(result == expected)
    }
  }
}

private let testInputs1 = ["obbvb", "roygbv", "vbgyor", "vvvvvv"]
private let part1Expected = [16, 11, 30, 35]

private let testInputs2 = ["rybryb", "vrvbvg", "groovyyoyo", "roygbvroygbvroygbv"]
private let part2Expected = [32, 33, 55, 103]
