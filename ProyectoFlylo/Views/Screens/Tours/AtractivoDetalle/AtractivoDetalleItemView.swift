//
//  AtractivoDetalleItemView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import SwiftUI
import Kingfisher

struct AtractivoDetalleItemView: View {
    let atractivo: Atractivo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            ZStack(alignment: .topTrailing) {
                GeometryReader { proxy in
                    if let url = URL(string: atractivo.imagengrande ?? atractivo.imagenchica) {
                        KFImage(url)
                            .placeholder {
                                Color.gray.opacity(0.2)
                                    .overlay {
                                        ProgressView()
                                    }
                            }
                            .fade(duration: 0.25)
                            .resizable()
                            .scaledToFill()
                            .frame(width: proxy.size.width, height: proxy.size.height)
                            .clipped()
                    }
                }
                .frame(height: 250)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", atractivo.valoracion))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .font(.subheadline)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(.ultraThinMaterial)
                .environment(\.colorScheme, .dark)
                .clipShape(Capsule())
                .padding(12)
            }
            .clipShape(RoundedRectangle(cornerRadius: AppDimens.Radius.medium))
            
            VStack(alignment: .leading, spacing: 6) {
                Text(atractivo.nombre)
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.secondary)
                
                HStack(spacing: 6) {
                    Image(systemName: "mappin.circle.fill")
                        .foregroundStyle(AppColors.primary)
                    Text("\(atractivo.ciudad), \(atractivo.pais)")
                        .font(AppTypography.title3)
                        .foregroundStyle(AppColors.textSecondary)
                }
            }
            
            if let precio = atractivo.precioguia {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Costo referencial de tour:")
                            .font(.caption)
                            .foregroundStyle(AppColors.textSecondary)
                        Text("$\(Int(precio)) USD")
                            .font(AppTypography.title2)
                            .foregroundStyle(AppColors.primary)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("Duración estimada:")
                            .font(.caption)
                            .foregroundStyle(AppColors.textSecondary)
                        Text(atractivo.duracion)
                            .font(AppTypography.headline)
                            .foregroundStyle(AppColors.secondary)
                    }
                }
                .padding(14)
                .background(AppColors.primaryLight.opacity(0.7))
                .clipShape(RoundedRectangle(cornerRadius: AppDimens.Radius.medium))
            }
            
            // Ficha técnica del destino
            VStack(alignment: .leading, spacing: 10) {
                Text("Ficha Turística")
                    .font(AppTypography.title3)
                    .foregroundStyle(AppColors.secondary)
                
                Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 8) {
                    filaDato(etiqueta: "País", valor: atractivo.pais)
                    filaDato(etiqueta: "Ciudad", valor: atractivo.ciudad)
                    filaDato(etiqueta: "Mejor época", valor: atractivo.mejor_epoca)
                    filaDato(etiqueta: "Clima", valor: atractivo.clima)
                    filaDato(etiqueta: "Altitud", valor: atractivo.altitud)
                    if let cupos = atractivo.unidadesenexistencia {
                        filaDato(etiqueta: "Aforo diario", valor: "\(cupos) visitantes")
                    }
                    filaDato(etiqueta: "Detalle", valor: atractivo.detalle)
                    
                    GridRow {
                        Text("Calificación")
                            .font(.subheadline)
                            .foregroundColor(AppColors.textSecondary)
                            .gridColumnAlignment(.leading)
                        let estrellas = atractivo.promedioestrellas ?? Int(atractivo.valoracion.rounded())
                        let totalCal = atractivo.totalcalificaciones ?? 0
                        StarRatingView(rating: estrellas, totalCalificaciones: totalCal)
                    }
                    Divider().gridCellColumns(2)
                }
                .padding(14)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: AppDimens.Radius.medium))
                .shadow(color: Color.black.opacity(0.04), radius: 5, y: 2)
            }
            
            if let desc = atractivo.descripcion, !desc.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Descripción")
                        .font(AppTypography.title3)
                        .foregroundStyle(AppColors.secondary)
                    
                    Text(desc.htmlToAttributedString())
                        .lineSpacing(4)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: AppDimens.Radius.medium))
                .shadow(color: Color.black.opacity(0.04), radius: 5, y: 2)
            }
        }
        .padding(16)
    }
}

struct filaDato: View {
    let etiqueta: String
    let valor: String?
    
    var body: some View {
        if let valor = valor, !valor.isEmpty {
            GridRow {
                Text(etiqueta)
                    .font(.subheadline)
                    .foregroundColor(AppColors.textSecondary)
                    .gridColumnAlignment(.leading)
                Text(valor)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(AppColors.secondary)
            }
            Divider().gridCellColumns(2)
        }
    }
}

struct StarRatingView: View {
    let rating: Int
    let maxStars: Int = 5
    let totalCalificaciones: Int
    
    var body: some View {
        let pintadas = max(0, min(rating, maxStars))
        return HStack(spacing: 3) {
            ForEach(1...maxStars, id: \.self) { index in
                Image(systemName: index <= pintadas ? "star.fill" : "star")
                    .foregroundColor(index <= pintadas ? .yellow : .gray)
                    .font(.caption)
            }
            Text("(\(totalCalificaciones))")
                .font(.caption)
                .foregroundColor(AppColors.textSecondary)
        }
    }
}
