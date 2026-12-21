//
//  ContentView.swift
//  docidvsample
//
//  Created by Nabil LAHLOU on 13/04/2026.
//

import SwiftUI
import DocIDV

/// View of the sample
struct ContentView: View {
    // MARK: - Private properties
    @State private var token: String = ""
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false

    // MARK: - View
    var body: some View {
        VStack(spacing: 16) {
            TextField("Enter your token",
                      text: Binding(get: { token },
                                    set: { token = $0 }))
            .frame(height: 48)
            .foregroundColor(.secondary)
            .padding([.horizontal], 16)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(.secondary, lineWidth: 1)
            )
            .textInputAutocapitalization(.characters)

            Button(action: {
                startSDK()
            }) {
                Text("Start the SDK")
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }
}

// MARK: - Private methods
private extension ContentView {
    /// Starts the SDK on a task
    func startSDK() {
        Task { @MainActor in
            do throws(IDnowDocIDVError) {
                try await IDnowDocIDV.shared.start(token: token)
                showAlert(title: "🎉 Success", message: "The SDK session finished successfully.")
            } catch {
                showAlert(title: "❌ Error", message: "\(error)")
            }
        }
    }

    /// Shows the alert with given title and message
    func showAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
