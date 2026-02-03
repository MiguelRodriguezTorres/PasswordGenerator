//
//  SetPassword.swift
//  PasswordGenerator
//
//  Created by Miguel Rodriguez on 2/2/26.
//

import Foundation

// TODO: Explore using a protocol for PasswordBluePrint
class SetPassword {
    // method to generate password string
    // TODO: add password length to funciton
    func generatePasswordString(from passwordSource: PasswordBluePrint, length: Int, useNumbers: Bool, useSymbols: Bool) -> String {
        var password = ""
        
        // build the available characters for your password
        var availableCharacters = passwordSource.lowerCase + passwordSource.upperCase
        
        if useNumbers {
            availableCharacters += passwordSource.numbers
        }
        
        if useSymbols {
            availableCharacters += passwordSource.symbols
        }
        
        // loop and create the generated password
        // TODO: Find a more efficient way to write this
        var x = 0
        
        while x < length {
            password += availableCharacters.randomElement()! // should always return a string!
            
            x += 1
        }
        
        return password
    }
}

// for the password in the view
class PasswordSource {
    let passwordCharacters = PasswordBluePrint()
}
