//
//  NetworkManager.swift
//  UserListApp
//
//  Created by vijay on 06/02/26.
//

import Foundation


enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}


struct NetworkManager {

    static let shared = NetworkManager()
    private init() {}

    func request<T: Decodable>(
        url: URL,
        method: HTTPMethod = .get,
        body: Data? = nil
    ) async throws -> T {

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.httpBody = body

        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        

        if let rawJSON = String(data: data, encoding: .utf8) {
            print("raw response:", rawJSON)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
