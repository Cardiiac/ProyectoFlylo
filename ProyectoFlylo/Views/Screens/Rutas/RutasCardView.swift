//
//  RutasCardView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 12/16/26.
//
import SwiftUI

struct RutasCardView: View {
    let ruta: Ruta
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(ruta.nombre)
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.secondary)
                Spacer()
                Text("#\(ruta.id)")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(AppColors.primaryLight)
                    .foregroundStyle(AppColors.primary)
                    .clipShape(Capsule())
            }
            
            HStack(spacing: 6) {
                Image(systemName: "mappin.and.ellipse")
                    .font(.caption)
                    .foregroundStyle(AppColors.primary)
                Text(ruta.destino)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(AppColors.textSecondary)
            }
            
            HStack {
                Label(ruta.duracion, systemImage: "clock")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textSecondary)
                Spacer()
                Label(ruta.guia, systemImage: "person.fill")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.primary)
            }
            .padding(.top, 2)
        }
        .padding(14)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: AppDimens.Radius.medium))
        .shadow(color: .black.opacity(0.06), radius: 5, x: 0, y: 2)
    }
}
