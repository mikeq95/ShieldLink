//
//  ContentView.swift
//  ShieldLink
//
//  Created by Mengyang on 4/28/26.
//

import SwiftUI

struct IntroView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                VStack(spacing: 8) {
                    Image(systemName: "shield.lefthalf.filled")
                        .font(.system(size: 60))
                        .foregroundStyle(.blue)
                    Text("ShieldLink")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .pink, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    Text("Your privacy, protected")
                        .foregroundStyle(.gray)
                }
                .padding(.top, 40)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        FeatureCard(icon: "lock.shield", title: "保护隐私", description: "全程加密，保护你的数据安全")
                        FeatureCard(icon: "bolt.fill", title: "快速连接", description: "一键连接，速度快如闪电")
                        FeatureCard(icon: "globe", title: "全球节点", description: "覆盖全球，随时随地畅连")
                    }
                    .padding(.horizontal)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text("使用步骤")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    StepRow(number: "1", text: "下载并打开 ShieldLink")
                    StepRow(number: "2", text: "选择你的节点")
                    StepRow(number: "3", text: "点击连接，享受安全网络")
                }
            }
            .padding(.bottom, 40)
        }
    }
}

struct FeatureCard: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 36))
                .foregroundStyle(.blue)
            Text(title)
                .fontWeight(.bold)
            Text(description)
                .font(.caption)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(width: 160, height: 180)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct StepRow: View {
    let number: String
    let text: String

    var body: some View {
        HStack(spacing: 16) {
            Text(number)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 32, height: 32)
                .background(Color.blue)
                .clipShape(Circle())
            Text(text)
        }
        .padding(.horizontal)
    }
}

#Preview {
    IntroView()
}
