//
//  ToursRepository.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import Foundation

struct ToursRepository {
    static let shared = ToursRepository()
    
    func listCategorias() async throws -> [CategoriaTour] {
        try await ApiClient.get(AppConfig.Endpoints.CATEGORIAS)
    }
    
    func fetchAtractivos(idCategoria: Int) async throws -> [Atractivo] {
        var components = URLComponents(string: AppConfig.Endpoints.ATRACTIVOS)
        components?.queryItems = [
            URLQueryItem(name: "idcategoria", value: String(idCategoria))
        ]
        guard let path = components?.string else {
            throw URLError(.badURL)
        }
        return try await ApiClient.get(path)
    }
    
    func fetchAtractivoDetalle(idAtractivo: Int) async throws -> [Atractivo] {
        var components = URLComponents(string: AppConfig.Endpoints.ATRACTIVOS)
        components?.queryItems = [
            URLQueryItem(name: "idatractivo", value: String(idAtractivo))
        ]
        guard let path = components?.string else {
            throw URLError(.badURL)
        }
        return try await ApiClient.get(path)
    }
}
