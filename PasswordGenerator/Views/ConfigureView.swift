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
            Form {
                Section(header: Text("Password Length")) {
                    // TODO: add a textfield with a dismissable keyboard
//                    TextField("", value: $passwordLength, formatter: NumberFormatter())
//                        .keyboardType(.numberPad)
                    Stepper(
                        "Length: \(passwordLength)",
                        value: $passwordLength,
                        in: 8...25,
                        step: 1
                    )
                }
                Section(header: Text("Character Options")) {
//                    Stepper(
//                        "Password length: \(passwordLength)",
//                        value: $passwordLength,
//                        in: 8...25,
//                        step: 1
//                    )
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
            .navigationTitle(Text("Configure"))
        }
    }
    
    // correct manually entered number
//    let checkPasswordLength = { passwordLength in
//        if passwordLength < 8 {
//            return 8
//        } else if passwordLength > 25 {
//            return 25
//        } else {
//            return passwordLength
//        }
//    }
}

#Preview {
    @Previewable @State var useNumbers: Bool = false
    @Previewable @State var useSymbols: Bool = false
    @Previewable @State var isPresenting: Bool = false
    @Previewable @State var passwordLength: Int = 8
    
    ConfigureView(useNumbers: $useNumbers, useSymbols: $useSymbols, isPresenting: $isPresenting, passwordLength: $passwordLength)
}
