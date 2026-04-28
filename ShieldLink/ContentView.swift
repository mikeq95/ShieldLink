//
//  ContentView.swift
//  ShieldLink
//
//  Created by Mengyang on 4/28/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            IntroView()
                .tabItem {
                    Label("介绍", systemImage: "info.circle")
                }
            
            VPNView()
                .tabItem {
                    Label("连接", systemImage: "network")
                }
        }
    }
}

#Preview {
    ContentView()
}
