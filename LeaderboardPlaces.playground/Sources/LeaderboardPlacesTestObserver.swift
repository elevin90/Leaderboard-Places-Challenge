//
//  LeaderboardPlacesTestObserver.swift
//
//
//  Created by Yauheni Levin on 26/04/2026.
//

import XCTest

/// Observes test execution and prints concise test result logs.
public final class LeaderboardPlacesTestObserver: NSObject, XCTestObservation {
  public func testCase(
    _ testCase: XCTestCase,
    didFailWithDescription description: String,
    inFile filePath: String?,
    atLine lineNumber: Int
  ) {
    print("❌ [\(testCase.name)] \(description) at line \(lineNumber)")
  }

  public func testSuiteDidFinish(_ testSuite: XCTestSuite) {
    print("✅ Finished tests: \(testSuite.name)")
  }
}
