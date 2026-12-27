//
//  APIKEY.swift
//  ProjetoHackaNutri
//
//  Created by Turma01-22 on 09/04/26.
//

import Foundation

/// Lê a chave de API do Gemini a partir da chave `API_KEY` do Info.plist.
/// Para rodar localmente, preencha `API_KEY` com a sua própria chave e não
/// faça commit desse valor.
enum APIKEY {
    static var `default` : String {
        let value = Bundle.main.object(forInfoDictionaryKey: "API_KEY") as? String ?? ""
        return value
    }
}
