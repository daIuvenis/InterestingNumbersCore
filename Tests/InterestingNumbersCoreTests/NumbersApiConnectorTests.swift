//
//  NumbersApiConnectorTests.swift
//  InterestingNumbersCore
//
//  Created by a.drobot on 19.03.2025.
//

import XCTest
@testable import InterestingNumbersCore

final class NumbersApiConnectorTests: XCTestCase {
    
    private var numbersApiConnector: NumbersApiConnector!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        numbersApiConnector = NumbersApiConnector()
    }
    
    override func tearDownWithError() throws {
        numbersApiConnector = nil
        try super.tearDownWithError()
    }
    
    func testGetRandomTriviaValidNumber() async throws {
        let number = 42
        do {
            let trivia = try await numbersApiConnector.getRandomTrivia(for: number)
            XCTAssertFalse(trivia.isEmpty, "Trivia should not be empty")
        } catch {
            XCTFail("Failed to fetch trivia: \(error)")
        }
    }
    
    func testGetRandomTriviaResponseContainsSelectedNumber() async throws {
        let number = 24
        let trivia = try await numbersApiConnector.getRandomTrivia(for: number)
        
        XCTAssertTrue(
            trivia.contains("\(number)"),
            "Selected number \(number) should be in the response \n'\(trivia)'"
        )
    }
    
}
