//
//  Randomizer.swift
//  InterestingNumbersCore
//
//  Created by a.drobot on 19.03.2025.
//

import Foundation

public class Randomizer {
    public init() {}

    public func getRandomNumber() -> Int {
        return Int.random(in: 1...1000)
    }

    public func getRandomNumber(range: ClosedRange<Int>) -> Int {
        return Int.random(in: range)
    }
}
