//
//  Service.swift
//  D7_REST
//
//  Created by Turma01-22 on 19/03/26.
//

import Foundation
import Combine

/// Camada de rede: chamadas HTTP (via Combine/URLSession) para a API REST exposta
/// pelo flow Node-RED do backend (ver `flows_NodeRed.json` na raiz do repositório).
struct Service{
    /// GET: busca a lista de pacientes já cadastrados.
    func fetchPaciente(url: URL) -> AnyPublisher<[Paciente], Error>{
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [Paciente].self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
    /// POST/PUT: envia um paciente (novo ou atualizado) conforme `method`.
    func putPaciente(url: URL, body: Paciente, method: String) -> AnyPublisher<Paciente, Error> {
                var request = URLRequest(url: url)
                request.httpMethod = method
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
                do {
                    let encoder = JSONEncoder()
                    request.httpBody = try encoder.encode(body)
                } catch {
                    return Fail(error: error).eraseToAnyPublisher()
                }

                return URLSession.shared.dataTaskPublisher(for: request)
                    .map(\.data)
                    .decode(type: Paciente.self, decoder: JSONDecoder())
                    .receive(on: DispatchQueue.main)
                    .eraseToAnyPublisher()

            }

    /// DELETE: remove um paciente do backend. O Node-RED (rota `deletaUFPA`,
    /// operação `delete` do nó `cloudantplus out`) espera `_id` e `_rev` no
    /// corpo — por isso envia o `Paciente` inteiro, igual ao PUT.
    func deletaPaciente(url: URL, body: Paciente) -> AnyPublisher<Void, Error> {
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        do {
            request.httpBody = try JSONEncoder().encode(body)
        } catch {
            return Fail(error: error).eraseToAnyPublisher()
        }

        return URLSession.shared.dataTaskPublisher(for: request)
            .map { _ in () }
            .mapError { $0 as Error }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    }
