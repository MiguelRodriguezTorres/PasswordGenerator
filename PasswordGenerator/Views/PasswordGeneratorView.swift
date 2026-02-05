//
//  ContentView.swift
//  PasswordGenerator
//
//  Created by Miguel Rodriguez on 2/2/26.
//

import SwiftUI

struct PasswordGeneratorView: View {
    @State private var generatedPassword: String? = nil
    @State private var isPresenting = false
    @State private var isAlerting = false
    
    @StateObject var passwordConfig = ConfigPassword()
    
    var passwordSource = PasswordSource()
    var createNewPassword = SetPassword()
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Password Generator")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "lock.circle")
                    .foregroundStyle(.blue)
                    .font(Font.system(size: 100))
                Text(generatedPassword ?? "********")
                    .font(Font.system(size: 25, design: .monospaced))
                    .padding(.top, 20)
                    //.padding(5)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundStyle(.blue),
                        alignment: .bottom
                    )
                Spacer()
                Button("Generate Password") {
                    generatedPassword = createNewPassword.generatePasswordString(
                        from: passwordSource.passwordCharacters,
                        length: passwordConfig.settings.passwordLength,
                        useNumbers: passwordConfig.settings.useNumbers,
                        useSymbols: passwordConfig.settings.useSymbols
                    )
                }
                .padding(10)
                .foregroundStyle(.white)
                .background(.blue, in: Capsule())
                Button("Copy to Clipboard") {
                    isAlerting = copyToClipboard(generatedPassword)
                }
                .padding(10)
                Spacer()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        isPresenting = true
                    }, label: {
                        Image(systemName: "gear")
                    })
                }
            }
            .alert(isPresented: $isAlerting) {
                Alert(title: Text("Copied!"), message: Text("Your password was copied. Save it somewhere safe!"), dismissButton: .default(Text("OK")))
            }
            .sheet(isPresented: $isPresenting, content: {
                NavigationStack {
                    ConfigureView(
                        useNumbers: $passwordConfig.settings.useNumbers,
                        useSymbols: $passwordConfig.settings.useSymbols,
                        isPresenting: $isPresenting,
                        passwordLength: $passwordConfig.settings.passwordLength
                    )
                        .toolbar {
//                            ToolbarItem(placement: .principal) {
//                                Text("Settings")
//                                    .font(.title)
//                            }
                            ToolbarItem(placement: .topBarTrailing) {
                                Button(action: {
                                    isPresenting = false
                                }, label: {
                                    Image(systemName: "xmark")
                                })
                            }
                        }
                }
            })
        }
    }
    
    // copy to clipboard
    let copyToClipboard = { (textToCopy: String?) -> Bool in
        // if value is nil don't do anything
        guard let textToCopy else {
            return false
        }
        
        UIPasteboard.general.string = textToCopy
        return true
    }
}

#Preview {
    PasswordGeneratorView()
}
