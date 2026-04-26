//
//  LeaderboardPlacesTests.swift
//
//
//  Created by Yauheni Levin on 26/04/2026.
//

import XCTest

/// Verifies leaderboard place assignment for different threshold scenarios.
final public class LeaderboardPlacesTests: XCTestCase {
  /// Logger for Input-output
  enum LeaderboardVisualLogger {
    static func logTest(
      name: String,
      users: [UserScore],
      minScores: MinScores,
      results: [LeaderboardPlace]
    ) {
      print("\n" + String(repeating: "=", count: 50))
      print("TEST CASE: \(name)")
      print(String(repeating: "-", count: 50))
  
      print("INPUT CONDITIONS:")
      print("Thresholds: 🥇 \(minScores.firstPlaceMinScore) | 🥈 \(minScores.secondPlaceMinScore) | 🥉 \(minScores.thirdPlaceMinScore)")
      print("Users: " + users.map { "\($0.userId)(\($0.score))" }.joined(separator: ", "))

      print("\nRESULTING LEADERBOARD:")
      if results.isEmpty {
        print("   (Leaderboard is empty)")
      } else {
        for res in results {
          let score = users.first(where: { $0.userId == res.userId })?.score ?? 0
          print(" Place \(res.place): User \(res.userId) (Score: \(score))")
        }
      }
      print(String(repeating: "=", count: 50) + "\n")
    }
  }
  
  // MARK: - Test Cases

  // Ensures no top places are assigned when nobody meets top-3 thresholds.
  func testNoOneQualifiesForTop3Case() {
    assertLeaderboard(
      users: [
        .init(userId: "id1", score: 3),
        .init(userId: "id2", score: 2),
        .init(userId: "id3", score: 1)
      ],
      minScores: .init(firstPlaceMinScore: 100, secondPlaceMinScore: 50, thirdPlaceMinScore: 10),
      expected: [
        ("id1", 4),
        ("id2", 5),
        ("id3", 6)
      ]
    )
  }
  
  // Ensures first place is assigned while second and third remain empty.
  func testOnlyFirstPlaceQualifiesCase() {
    assertLeaderboard(
      users: [
        .init(userId: "id1", score: 100),
        .init(userId: "id2", score: 3),
        .init(userId: "id3", score: 2),
        .init(userId: "id4", score: 1)
      ],
      minScores: .init(firstPlaceMinScore: 100, secondPlaceMinScore: 50, thirdPlaceMinScore: 10),
      expected: [
        ("id1", 1),
        ("id2", 4),
        ("id3", 5),
        ("id4", 6)
      ]
    )
  }

  // Ensures second place can be assigned even if first place is empty.
  func testOnlySecondPlaceQualifiesCase() {
    assertLeaderboard(
      users: [.init(userId: "id1", score: 55)],
      minScores: .init(firstPlaceMinScore: 100, secondPlaceMinScore: 50, thirdPlaceMinScore: 10),
      expected: [("id1", 2)]
    )
  }

  // Ensures places 1 through 4 are assigned when all thresholds are met.
  func testAllPlacesFilledCase() {
    assertLeaderboard(
      users: [
        .init(userId: "id1", score: 110),
        .init(userId: "id2", score: 60),
        .init(userId: "id3", score: 15),
        .init(userId: "id4", score: 5)
      ],
      minScores: .init(firstPlaceMinScore: 100, secondPlaceMinScore: 50, thirdPlaceMinScore: 10),
      expected: [
        ("id1", 1),
        ("id2", 2),
        ("id3", 3),
        ("id4", 4)
      ]
    )
  }

  // Ensures leaderboard gaps are allowed when a middle top place is unfilled.
  func testGapsInLeaderboardCase() {
    assertLeaderboard(
      users: [
        .init(userId: "winner", score: 100),
        .init(userId: "third", score: 15),
        .init(userId: "regular", score: 5)
      ],
      minScores: .init(firstPlaceMinScore: 100, secondPlaceMinScore: 50, thirdPlaceMinScore: 10),
      expected: [
        ("winner", 1),
        ("third", 3),
        ("regular", 4)
      ]
    )
  }
}

// MARK: - Helper Assert Function

private extension LeaderboardPlacesTests {
  func assertLeaderboard(
    users: [UserScore],
    minScores: MinScores,
    expected: [(id: String, place: Int)],
    isEnabledLogger: Bool = true
  ) {
    let result = LeaderboardPlacesCalculator.calculateLeaderboardPlaces(users: users, minScores: minScores)

    if isEnabledLogger {
      LeaderboardVisualLogger.logTest(
        name: self.name,
        users: users,
        minScores: minScores,
        results: result
      )
    }

    XCTAssertEqual(result.count, expected.count, "Result count is not equal to expected")

    for expectedItem in expected {
      guard let actualPlace = result.first(where: { $0.userId == expectedItem.id })?.place else {
        XCTFail("User \(expectedItem.id) is not found")
        return
      }
      XCTAssertEqual(actualPlace, expectedItem.place, "Incorrect place for: \(expectedItem.id)")
    }
  }
}
