//
//  APIKEY.swift
//  ProjetoHackaNutri
//
//  Created by Turma01-22 on 09/04/26.
//

import Foundation

enum APIKEY {
    static var `default` : String {
        let value = Bundle.main.object(forInfoDictionaryKey: "API_KEY") as? String ?? ""
        return value
    }
}
