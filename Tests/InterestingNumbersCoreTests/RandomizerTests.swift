import XCTest
@testable import InterestingNumbersCore

final class RandomizerTests: XCTestCase {

    func testGetRandomNumberDefaultRange() {
        let randomizer = Randomizer()
        let number = randomizer.getRandomNumber()
        XCTAssertTrue((1...1000).contains(number), "Number \(number) is out of default range")
    }
        
    func testGetRandomNumberCustomRange() {
        let randomizer = Randomizer()
        let range = 10...20
        let number = randomizer.getRandomNumber(range: range)
        XCTAssertTrue(range.contains(number), "Number \(number) is out of custom range \(range)")
    }

}

