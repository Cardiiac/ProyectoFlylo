//
//  RutasView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import SwiftUI

struct RutasView: View {
    @State private var viewModel = RutasViewModel()
    @State private var mostrarFormularioCrear: Bool = false
    @State private var rutaEditar: Ruta?
    @State private var rutaEliminar: Ruta?
    
    var body: some View {
        contenidoPrincipal
            .background(AppColors.background.ignoresSafeArea())
            .navigationTitle("Rutas Turísticas")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        mostrarFormularioCrear = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $mostrarFormularioCrear) {
                RutaFormView { nombre, destino, duracion, guia in
                    await viewModel.insertRutas(
                        nombre: nombre,
                        destino: destino,
                        duracion: duracion,
                        guia: guia
                    )
                }
            }
            .sheet(item: $rutaEditar) { ruta in
                RutaFormView(ruta: ruta) { nombre, destino, duracion, guia in
                    await viewModel.updateRutas(
                        id: ruta.id,
                        nombre: nombre,
                        destino: destino,
                        duracion: duracion,
                        guia: guia
                    )
                }
            }
            .alert(
                "Eliminar Ruta",
                isPresented: Binding(
                    get: { rutaEliminar != nil },
                    set: { if !$0 { rutaEliminar = nil } }
                ),
                presenting: rutaEliminar
            ) { ruta in
                Button("Cancelar", role: .cancel) {
                    rutaEliminar = nil
                }
                Button("Eliminar", role: .destructive) {
                    Task {
                        await viewModel.deleteRutas(id: ruta.id)
                        rutaEliminar = nil
                    }
                }
            } message: { ruta in
                Text("¿Desea eliminar la ruta \(ruta.nombre)?")
            }
            .task {
                await viewModel.getRutas()
            }
    }
    
    @ViewBuilder
    private var contenidoPrincipal: some View {
        switch viewModel.estado {
        case .loading:
            ProgressView("Cargando rutas turísticas...")
                .scaleEffect(1.3)
                .tint(AppColors.primary)
        case .failed(let mensaje):
            ContentUnavailableView(
                "Error",
                systemImage: "exclamationmark.triangle",
                description: Text(mensaje)
            )
        case .loaded(let rutas):
            listaRutas(rutas: rutas)
        }
    }
    
    private func listaRutas(rutas: [Ruta]) -> some View {
        List(rutas) { ruta in
            RutasCardView(ruta: ruta)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        rutaEliminar = ruta
                    } label: {
                        Label("Eliminar", systemImage: "trash")
                    }
                    Button {
                        rutaEditar = ruta
                    } label: {
                        Label("Editar", systemImage: "pencil")
                    }
                    .tint(.blue)
                }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
}

#Preview {
    NavigationStack {
        RutasView()
    }
}
