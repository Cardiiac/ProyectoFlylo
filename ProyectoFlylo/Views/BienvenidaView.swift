//
//  BienvenidaView.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import SwiftUI

struct BienvenidaView: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var startAnimation = false
    
    private enum LogoPhase: CaseIterable {
        case inicial, pulso, asentado
    }
    
    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()
            
            VStack(spacing: 24) {
                Spacer()
                
                // Emblema Flylo animado por fases
                ZStack {
                    Circle()
                        .fill(AppColors.primaryLight)
                        .frame(width: 130, height: 130)
                    
                    Image(systemName: "globe.americas.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 75, height: 75)
                        .foregroundStyle(AppColors.primary)
                }
                .phaseAnimator(LogoPhase.allCases, trigger: startAnimation) { content, phase in
                    content
                        .scaleEffect(scale(for: phase))
                        .opacity(startAnimation ? 1 : 0)
                } animation: { phase in
                    if reduceMotion {
                        return .easeOut(duration: 0.3)
                    }
                    switch phase {
                    case .inicial:
                        return .spring(duration: 0.6, bounce: 0.25)
                    case .pulso:
                        return .spring(duration: 0.45, bounce: 0.35)
                    case .asentado:
                        return .smooth(duration: 0.35)
                    }
                }
                .compositingGroup()
                
                // Títulos con animación de aparición y desplazamiento
                VStack(spacing: 12) {
                    Text("Flylo Turismo")
                        .font(AppTypography.largeTitle)
                        .foregroundStyle(AppColors.secondary)
                    
                    Text("Descubre las maravillas del mundo")
                        .font(AppTypography.title3)
                        .foregroundStyle(AppColors.primary)
                    
                    Text("Explora los destinos culturales, naturales y arquitectónicos más fascinantes de nuestro planeta.")
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .opacity(startAnimation ? 1 : 0)
                .offset(y: (startAnimation || reduceMotion) ? 0 : 20)
                .animation(
                    reduceMotion ? .easeInOut(duration: 0.35) : .spring(duration: 1.5, bounce: 0.45),
                    value: startAnimation
                )
                
                Spacer()
                
                VStack(spacing: 14) {
                    Button {
                        router.navigate(to: .dashboard)
                    } label: {
                        HStack {
                            Text("Explorar Destinos")
                                .font(AppTypography.headline)
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(
                            RoundedRectangle(cornerRadius: AppDimens.Radius.medium)
                                .fill(AppColors.primary)
                                .shadow(color: AppColors.primary.opacity(0.35), radius: 10, y: 5)
                        )
                    }
                    
                    Button {
                        router.navigate(to: .login)
                    } label: {
                        Text("Iniciar Sesión")
                            .font(AppTypography.subheadline)
                            .foregroundStyle(AppColors.textSecondary)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
        }
        .navigationBarBackButtonHidden(true)
        .task {
            guard !startAnimation else { return }
            startAnimation = true
        }
    }
    
    private func scale(for phase: LogoPhase) -> CGFloat {
        guard startAnimation else { return reduceMotion ? 1.0 : 0.65 }
        guard !reduceMotion else { return 1.0 }
        switch phase {
        case .inicial: return 0.5
        case .pulso: return 1.10
        case .asentado: return 1.0
        }
    }
}

#Preview {
    NavigationStack {
        BienvenidaView()
            .environment(AppRouter())
    }
}
