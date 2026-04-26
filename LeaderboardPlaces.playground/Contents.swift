import XCTest

/// Playground entry point.
/// Sets up a custom XCTest observer for checking the leaderboard places calculation
/// with readable console output and runs the full test suite.
let observer = LeaderboardPlacesTestObserver()
XCTestObservationCenter.shared.addTestObserver(observer)
LeaderboardPlacesTests.defaultTestSuite.run()
