import Testing
@testable import AdventOfCode

@Suite("Day01 Tests")
struct Day01Tests {
  @Suite("Tests on sample inputs")
  struct SolutionsTests {
    let day = Day01(data: testInput)

    @Test
    func `Part1 example`() async throws {
      let result = try await day.part1()
      #expect(result == 186_276)
    }

    @Test
    func `Part2 example`() async throws {
      let result = try await day.part2()
      #expect(result == 193_050)
    }
  }
}

private let testInput =
  """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """
