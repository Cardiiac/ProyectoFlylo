//
//  RutasRepository.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import Foundation

struct RutasRepository {
    func listRutas() async throws -> [Ruta] {
        try await ApiClient.get(AppConfig.Endpoints.RUTAS)
    }
    
    static func insertarRuta(nombre: String, destino: String, duracion: String, guia: String) async throws {
        try await ApiClient.postForm(
            AppConfig.Endpoints.RUTAS_INSERT,
            params: [
                "nombre": nombre,
                "destino": destino,
                "duracion": duracion,
                "guia": guia
            ]
        )
    }
    
    static func actualizarRuta(id: Int, nombre: String, destino: String, duracion: String, guia: String) async throws {
        try await ApiClient.postForm(
            AppConfig.Endpoints.RUTAS_UPDATE,
            params: [
                "idruta": "\(id)",
                "nombre": nombre,
                "destino": destino,
                "duracion": duracion,
                "guia": guia
            ]
        )
    }
    
    static func eliminarRuta(id: Int) async throws {
        try await ApiClient.postForm(
            AppConfig.Endpoints.RUTAS_DELETE,
            params: ["idruta": "\(id)"]
        )
    }
}
