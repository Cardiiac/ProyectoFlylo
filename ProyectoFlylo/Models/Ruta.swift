//
//  Ruta.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import Foundation

struct Ruta: Identifiable, Codable, Hashable {
    let id: Int
    let nombre: String
    let destino: String
    let duracion: String
    let guia: String
    
    enum CodingKeys: String, CodingKey {
        case id = "idruta"
        case nombre, destino, duracion, guia
    }
}
