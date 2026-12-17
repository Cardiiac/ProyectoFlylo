//
//  RutaFormView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import SwiftUI

struct RutaFormView: View {
    @Environment(\.dismiss) private var dismiss
    
    let ruta: Ruta?
    let onSave: (String, String, String, String) async -> Bool
    
    @State private var nombre: String
    @State private var destino: String
    @State private var duracion: String
    @State private var guia: String
    @State private var isSubmitting = false
    
    init(ruta: Ruta? = nil, onSave: @escaping (String, String, String, String) async -> Bool) {
        self.ruta = ruta
        self.onSave = onSave
        _nombre = State(initialValue: ruta?.nombre ?? "")
        _destino = State(initialValue: ruta?.destino ?? "")
        _duracion = State(initialValue: ruta?.duracion ?? "")
        _guia = State(initialValue: ruta?.guia ?? "")
    }
    
    private var isValid: Bool {
        !nombre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !destino.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !duracion.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !guia.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Datos de la Ruta Turística") {
                    TextField("Nombre de la ruta", text: $nombre)
                    TextField("Destino turístico", text: $destino)
                    TextField("Duración (ej. Full Day)", text: $duracion)
                    TextField("Nombre del guía", text: $guia)
                }
            }
            .navigationTitle(ruta == nil ? "Nueva Ruta" : "Editar Ruta")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(isSubmitting ? "Guardando..." : "Guardar") {
                        Task {
                            isSubmitting = true
                            let success = await onSave(
                                nombre.trimmingCharacters(in: .whitespacesAndNewlines),
                                destino.trimmingCharacters(in: .whitespacesAndNewlines),
                                duracion.trimmingCharacters(in: .whitespacesAndNewlines),
                                guia.trimmingCharacters(in: .whitespacesAndNewlines)
                            )
                            isSubmitting = false
                            if success {
                                dismiss()
                            }
                        }
                    }
                    .disabled(!isValid || isSubmitting)
                }
            }
        }
    }
}
