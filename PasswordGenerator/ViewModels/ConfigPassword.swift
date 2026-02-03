//
//  ConfigPassword.swift
//  PasswordGenerator
//
//  Created by Miguel Rodriguez on 2/2/26.
//

import Foundation
import Combine

class ConfigPassword: ObservableObject {
    @Published var settings = PasswordOptions()
}
