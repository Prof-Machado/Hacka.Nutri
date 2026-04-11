//
//  Service.swift
//  D7_REST
//
//  Created by Turma01-22 on 19/03/26.
//

import Foundation
import Combine

struct Service{
    func fetchPaciente(url: URL) -> AnyPublisher<[Paciente], Error>{
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [Paciente].self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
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
    }
