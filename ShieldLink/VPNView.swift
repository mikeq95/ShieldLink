//
//  VPNView.swift
//  ShieldLink
//
//  Created by Mengyang on 4/28/26.
//

import SwiftUI

enum VPNStatus: Equatable {
    case disconnected
    case connecting
    case connected
}

struct VPNView: View {
    @State private var status: VPNStatus = .disconnected
    @State private var isOn: Bool = false
    @State private var animateGradient: Bool = false

    var statusText: String {
        switch status {
        case .disconnected: return "未连接"
        case .connecting: return "正在连接"
        case .connected: return "已连接"
        }
    }

    var subText: String {
        switch status {
        case .disconnected: return "Your connection is not protected."
        case .connecting: return "Establishing safe connection..."
        case .connected: return "Your Internet is protected."
        }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 40) {
                Text("ShieldLink")
                    .font(.system(size: 52, weight: .bold))
                    .foregroundStyle(
                        status == .disconnected ?
                        AnyShapeStyle(Color.gray) :
                        AnyShapeStyle(LinearGradient(
                            colors: [.blue, .pink, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                    )
                    .hueRotation(.degrees(animateGradient ? 360 : 0))
                    .animation(
                        status == .connected ?
                        .linear(duration: 5).repeatForever(autoreverses: false) : .default,
                        value: animateGradient
                    )
                    .animation(.easeInOut(duration: 1), value: status)
                    .shadow(color: .blue.opacity(animateGradient ? 0.8 : 0), radius: 5)
                    .shadow(color: .purple.opacity(animateGradient ? 0.6 : 0), radius: 15)
                    .shadow(color: .pink.opacity(animateGradient ? 0.4 : 0), radius: 30)

                Toggle("", isOn: $isOn)
                    .labelsHidden()
                    .scaleEffect(2)
                    .onChange(of: isOn) { oldValue, newValue in
                        if newValue {
                            status = .connecting
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                status = .connected
                                animateGradient = true
                            }
                        } else {
                            status = .disconnected
                            animateGradient = false
                        }
                    }

                Text(statusText)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text(subText)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}

#Preview {
    VPNView()
}
