import Testing
@testable import AdventOfCode

@Suite("Day03 Tests")
struct Day03Tests {
  @Suite("Parser Tests")
  struct ParserTests {
    @Test
    func `parser implementation`() {
      let day = Day03(data: testInput1)
      #expect(day.grid.height == 5)
      #expect(day.grid.width == 5)
      #expect(day.trees.count == 10)
    }
  }

  @Suite("Tests on sample inputs")
  struct SolutionsTests {
    let day = Day03(data: testInput1)

    @Test
    func `Part1 example`() async throws {
      let result = try await day.part1()
      #expect(result == 2)
    }

    @Test
    func `Part2 example`() async throws {
      let result = try await Day03(data: testInput2).part2()
      #expect(result == 5)
    }
  }
}

private let testInput1 =
  """
  .##..
  .##.#
  .....
  #.##.
  ..##.
  """

private let testInput2 =
  """
  #.###
  .##.#
  ##.##
  .#.#.
  .##.#
  """
