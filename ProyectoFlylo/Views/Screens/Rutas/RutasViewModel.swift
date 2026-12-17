//
//  RutasViewModel.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import Foundation

@Observable
class RutasViewModel {
    var estaGrabando = false
    var errorMessage: String?
    private let repository: RutasRepository
    private(set) var estado: LoadState<[Ruta]> = .loading
    
    init(repository: RutasRepository = RutasRepository()) {
        self.repository = repository
    }
    
    func getRutas() async {
        estado = .loading
        do {
            estado = .loaded(try await repository.listRutas())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar las rutas: \(error.localizedDescription)")
        }
    }
    
    func insertRutas(nombre: String, destino: String, duracion: String, guia: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            try await RutasRepository.insertarRuta(nombre: nombre, destino: destino, duracion: duracion, guia: guia)
            await getRutas()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    
    func updateRutas(id: Int, nombre: String, destino: String, duracion: String, guia: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            try await RutasRepository.actualizarRuta(id: id, nombre: nombre, destino: destino, duracion: duracion, guia: guia)
            await getRutas()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    
    func deleteRutas(id: Int) async {
        do {
            try await RutasRepository.eliminarRuta(id: id)
            await getRutas()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
