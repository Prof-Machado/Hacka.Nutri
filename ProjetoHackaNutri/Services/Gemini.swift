//
//  Gemini.swift
//  ProjetoHackaNutri
//
//  Created by Turma01-25 on 09/04/26.
//

import Foundation
import GoogleGenerativeAI

/// Cliente da IA (Google Gemini, via SDK `generative-ai-swift`) responsável por
/// transformar os dados de uma anamnese num rascunho de diagnóstico nutricional.
/// A chave de API vem de `APIKEY.default` (lida do Info.plist) — ver aviso de
/// segurança no README sobre essa chave.
class Gemini {
    // REGRAS DE COMO O MODELO DEVE SE COMPORTAR
    let rules = ModelContent(
        role: "system",
        parts: [.text("Você é um assistente de nutricionista e, com base na antropometria, anamnese e exames, deve fornecer um possível diagnóstico do paciente no formato: Diagnóstico:, Taxa de Confiabilidade:, Justificativa: e Sugestão: (ideias para o nutricionista lidar com essa pessoa). Retorne da melhor maneira possível e forma resumida, sem se estender, considerando erros de digitação e informações não padronizadas. Responda estritamente no formato solicitado, sem saudações ou textos introdutórios.")])
    
    // INICIALIZANDO O MODELO
    lazy var model = GenerativeModel(name: "gemini-2.5-flash", apiKey: APIKEY.default, systemInstruction: rules)
    
    // FUNCAO QUE MANDA PARA O GEMINI O QUE FOI DIGITADO
    /// Serializa o paciente (com a anamnese atual) em JSON e pede ao Gemini um
    /// diagnóstico no formato definido em `rules`. Retorna uma mensagem de erro
    /// amigável (em vez de lançar) caso a codificação ou a chamada falhem.
    func sendMsg(pacienteObj: Paciente) async -> String {
        // tenta mandar pergunta pro gemini
        do {
            let encoder = JSONEncoder()
            
            let jsonData = try encoder.encode(pacienteObj)
            
            guard let jsonString = String(data: jsonData, encoding: .utf8) else {
                return "Erro JSON: nao foi possivel converter para string."
            }
            
            let response = try await model.generateContent(jsonString)
            
            guard let text = response.text else {
                return "Erro 1: nao foi possivel retornar resposta."
            }
            
            return text
        }
        // erro caso a pergunta nao chegue
        catch {
            return "Erro 2: nao foi possivel enviar entrada."
        }
    }
}

