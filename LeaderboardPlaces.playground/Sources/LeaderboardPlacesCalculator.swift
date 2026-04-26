//
//  LeaderboardPlacesCalculator.swift
//  
//
//  Created by Yauheni Levin on 26/04/2026.
//

/// Computes leaderboard placements from user scores and top-place score thresholds.
///
/// The algorithm sorts users by score in descending order, then tries to fill places `1...3`
/// one by one using the corresponding minimum score thresholds. For each top place, it assigns
/// the highest-scoring remaining user whose score meets that place's threshold.
///
/// If no user qualifies for a given top place, that place remains empty. All remaining users are
/// then assigned sequential places starting from `4`, preserving score-descending order.
///
/// In case of equal scores, ordering between tied users follows the original input order.
///
enum LeaderboardPlacesCalculator {

  /// Calculates leaderboard places for the provided users.
  ///
  /// - Parameters:
  ///   - users: Users with their scores.
  ///   - minScores: Minimum scores required for places 1, 2, and 3.
  /// - Returns: An array of assigned places where each user appears at most once.
  static func calculateLeaderboardPlaces(
      users: [UserScore],
      minScores: MinScores
  ) -> [LeaderboardPlace] {

      // Sorted users based on their scores
      var remainingUsers = users.sorted { $0.score > $1.score }
      var result: [LeaderboardPlace] = []
      
      // Sorted minimal scores
      let topPlacesMins = [
          minScores.firstPlaceMinScore,
          minScores.secondPlaceMinScore,
          minScores.thirdPlaceMinScore
      ]
      
      // Top 3 places assignment
      for (index, minScore) in topPlacesMins.enumerated() {
          let place = index + 1

          if let winnerIndex = remainingUsers.firstIndex(where: { $0.score >= minScore }) {
              let winner = remainingUsers.remove(at: winnerIndex)
              result.append(.init(userId: winner.userId, place: place))
          }
      }
      
      // Assignment for other places
      for (index, user) in remainingUsers.enumerated() {
          result.append(.init(userId: user.userId, place: 4 + index))
      }

      return result
  }
}
