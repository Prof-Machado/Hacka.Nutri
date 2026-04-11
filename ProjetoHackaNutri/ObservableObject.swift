//
//  ObservableObject.swift
//  D7_REST
//
//  Created by Turma01-22 on 19/03/26.
//

import Foundation
import Combine

struct Paciente: Codable, Identifiable {

    var id: String? = nil
    var rev: String? = nil
    var nome: String = ""

    var sexo: String = ""

    var email: String = ""

    var listaAnamnese: [Anammnese] = []

    

    enum CodingKeys: String, CodingKey {

        case id = "_id"           // Mapeia _id para id

        case rev = "_rev"         // Mapeia _rev para rev

        case nome

        case sexo

        case email

        case listaAnamnese

    }

}

struct Anammnese: Codable, Hashable{
    var data:String = ""
    var idade:String = ""
    var profissao: String = ""
    var peso: String = ""
    var altura: String = ""
    var imc: String = ""
    var circunferenciaAbdominal: String = ""
    var circunferenciaQuadril: String = ""
    var historicoFamniliar: String = ""
    var habitosAlimentares: String = ""
    var nivelAtividadeFisica: String = ""
    var rotina: String = ""
    var objetivos: String = ""
    var resultado: String = ""
}

class ViewModel: ObservableObject{
    @Published var pacientes: [Paciente] = []
    private let service = Service()
    private var cancellables = Set<AnyCancellable>()
    
    func fetch(){
        //http://192.168.128.222:1880/leituraUFPA
        guard let url = URL(string: "http://192.168.128.24:1880/leituraUFPA") else {
            return
        }
        service.fetchPaciente(url: url)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { _ in }){ pacientes in
                self.pacientes = pacientes
            }
            .store(in: &cancellables)
    }
    func atualizaPaciente(paciente: Paciente, novo: Bool) {
        //let url = novo ? "http://192.168.128.222:1880/envioUFPA" : "http://192.168.128.222:1880/atualizaUFPA"
        let url = novo ? "http://192.168.128.24:1880/envioUFPA" : "http://192.168.128.24:1880/atualizaUFPA"
        
        let methodLocal = novo ? "POST":"PUT"
        guard let url = URL(string: url) else {
            return
        }
        service.putPaciente(url: url, body: paciente, method: methodLocal)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    print("Erro ao postar: \(error.localizedDescription)")
                }
            }, receiveValue: { pacienteAtualizado in
                self.pacientes.append(pacienteAtualizado)
            })
            .store(in: &cancellables)
    }
}
