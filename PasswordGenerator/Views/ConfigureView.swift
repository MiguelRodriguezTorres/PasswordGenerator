//
//  ConfigureView.swift
//  PasswordGenerator
//
//  Created by Miguel Rodriguez on 2/2/26.
//

import SwiftUI

struct ConfigureView: View {
    @Binding var useNumbers: Bool
    @Binding var useSymbols: Bool
    @Binding var isPresenting: Bool
    @Binding var passwordLength: Int
    
    var body: some View {
        NavigationStack {
            Text("Password Settings")
                .font(.largeTitle)
            Form {
                Section(header: Text("Password Options")) {
                    Stepper(
                        "Password length: \(passwordLength)",
                        value: $passwordLength,
                        in: 8...25,
                        step: 1
                    )
                    Toggle("Use numbers", isOn: $useNumbers)
                    Toggle("Use symbols", isOn: $useSymbols)
                }
                HStack {
                    Spacer()
                    Button("Save") {
                        isPresenting = false
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var useNumbers: Bool = false
    @Previewable @State var useSymbols: Bool = false
    @Previewable @State var isPresenting: Bool = false
    @Previewable @State var passwordLength: Int = 8
    
    ConfigureView(useNumbers: $useNumbers, useSymbols: $useSymbols, isPresenting: $isPresenting, passwordLength: $passwordLength)
}
