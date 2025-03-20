// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@MainActor
public class NumbersApiConnector {
    public init() {}

    @available(iOS 15.0, macOS 12.0, *)
    public func getRandomTrivia(for number: Int) async throws -> String {
        guard let url = URL(string: "http://numbersapi.com/\(number)") else {
            throw NumbersApiErrors.invalidUrl
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard response is HTTPURLResponse else {
            throw NumbersApiErrors.invalidResponse
        }

        guard let decodedData = String(data: data, encoding: .utf8) else {
            throw NumbersApiErrors.decodingError
        }

        return decodedData
    }
}

enum NumbersApiErrors: Error {
    case invalidUrl
    case invalidResponse
    case decodingError
}
