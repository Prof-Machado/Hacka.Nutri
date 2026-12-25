//
//  APIKEY.swift
//  ProjetoHackaNutri
//
//  Created by Turma01-22 on 09/04/26.
//

import Foundation

/// Lê a chave de API do Gemini a partir da chave `API_KEY` do Info.plist.
/// A chave real foi removida do Info.plist (estava exposta em texto puro
/// neste repositório público e a antiga deve ser considerada comprometida/
/// revogada). Pra rodar localmente, preencha `API_KEY` no Info.plist com
/// uma chave nova, sem commitar o valor — idealmente via um xcconfig
/// não versionado (`.gitignore`) injetado no Info.plist.
enum APIKEY {
    static var `default` : String {
        let value = Bundle.main.object(forInfoDictionaryKey: "API_KEY") as? String ?? ""
        return value
    }
}
