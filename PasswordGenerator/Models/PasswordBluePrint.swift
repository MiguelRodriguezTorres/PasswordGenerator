//
//  PasswordBluePrint.swift
//  PasswordGenerator
//
//  Created by Miguel Rodriguez on 2/2/26.
//

import Foundation

struct PasswordBluePrint {
    let lowerCase = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"]
    let upperCase = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]
    let numbers = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"] // use strings so you don't have to convert later
    let symbols = ["!", "@", "*", "?", "+", "_", "~", "^", "&", ":"]
}

struct PasswordOptions {
    var useNumbers = false
    var useSymbols = false
    var passwordLength = 8 // set a default length of 8
}
