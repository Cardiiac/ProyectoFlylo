//
//  ApiClient.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import Foundation

enum ApiClient {
    static func get<T: Decodable>(_ recurso: String) async throws -> [T] {
        guard let url = URL(string: AppConfig.API_URL + recurso) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([T].self, from: data)
    }
    
    static func postForm(_ recurso: String, params: [String: String]) async throws {
        guard let url = URL(string: AppConfig.API_URL + recurso) else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded; charset=utf-8", forHTTPHeaderField: "Content-Type")
        request.httpBody = params.map {
            "\($0.key)=\($0.value.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
        }.joined(separator: "&").data(using: .utf8)
        _ = try await URLSession.shared.data(for: request)
    }
}
