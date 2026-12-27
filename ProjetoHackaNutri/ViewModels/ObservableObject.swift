//
//  ObservableObject.swift
//  D7_REST
//
//  Created by Turma01-22 on 19/03/26.
//

import Foundation
import Combine

// NOTA: este arquivo reúne os modelos de dados (Paciente, Anammnese) e o ViewModel
// (classe ViewModel) num único arquivo. Mantido assim para não alterar a estrutura
// herdada do hackathon; ao evoluir o projeto, considere separar em
// Models/Paciente.swift, Models/Anammnese.swift e ViewModels/ViewModel.swift.

/// Paciente cadastrado no backend (Cloudant via Node-RED). `id`/`rev` seguem a
/// convenção do CouchDB/Cloudant (`_id`/`_rev`) e cada paciente acumula seu
/// histórico de anamneses em `listaAnamnese`.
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

/// Registro de uma anamnese individual: antropometria, hábitos e, em `resultado`,
/// o diagnóstico sugerido pela IA (Gemini) para aquela consulta.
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

/// Ponte entre as views e o `Service` (API Node-RED): mantém a lista de pacientes
/// publicada para a UI e expõe as operações de buscar e salvar/atualizar paciente.
class ViewModel: ObservableObject{
    @Published var pacientes: [Paciente] = []
    private let service = Service()
    private var cancellables = Set<AnyCancellable>()

    /// Busca a lista completa de pacientes no endpoint Node-RED e publica em `pacientes`.
    /// ATENÇÃO: URL aponta para um IP fixo de rede local (192.168.128.24) — só funciona
    /// com o Node-RED rodando nessa mesma rede; não é um endereço público/estável.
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
    /// Cria (`novo == true`, POST) ou atualiza (PUT) um paciente no backend e,
    /// ao receber sucesso, acrescenta o resultado na lista local `pacientes`.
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
                if let index = self.pacientes.firstIndex(where: { $0.id == pacienteAtualizado.id }) {
                    self.pacientes[index] = pacienteAtualizado
                } else {
                    self.pacientes.append(pacienteAtualizado)
                }
            })
            .store(in: &cancellables)
    }

    /// DELETE: remove o paciente no backend (rota `deletaUFPA`) e, ao confirmar,
    /// tira também da lista local.
    func excluiPaciente(paciente: Paciente) {
        guard let url = URL(string: "http://192.168.128.24:1880/deletaUFPA") else {
            return
        }
        service.deletaPaciente(url: url, body: paciente)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    print("Erro ao excluir: \(error.localizedDescription)")
                }
            }, receiveValue: { _ in
                self.pacientes.removeAll { $0.id == paciente.id }
            })
            .store(in: &cancellables)
    }
}
