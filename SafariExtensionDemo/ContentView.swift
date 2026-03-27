//
//  ContentView.swift
//  SafariExtensionDemo
//
//  Created by Itsuki on 2026/03/26.
//

import SwiftUI
import SafariServices

struct ContentView: View {
    @AppStorage(UserDefaultsKey.colorInvertEnabled.key, store: UserDefaultsKey.userDefaults) var enabled: Bool =
        false

    var body: some View {
        NavigationStack {
            VStack(spacing: 48) {
                VStack(spacing: 12) {
                    Text("Communication")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Popup <> Content Script <> Background Worker <> App")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                }

                Toggle(
                    isOn: $enabled,
                    label: {
                        Text("Enabled")
                            .fontWeight(.medium)
                        Text("Toggle to invert webpage colors.")
                    }
                )
                .padding(.horizontal, 16)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.yellow.opacity(0.1))
            .navigationTitle("Safari Extension")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    ContentView()
}
