//
//  LeaderboardPlacesModels.swift
//  
//
//  Created by Yauheni Levin on 26/04/2026.
//

///Models for the leaderboard logic

struct UserScore {
  let userId: String
  let score: Int
}

struct MinScores {
  let firstPlaceMinScore: Int
  let secondPlaceMinScore: Int
  let thirdPlaceMinScore: Int
}
 
struct LeaderboardPlace {
  let userId: String
  let place: Int
}
