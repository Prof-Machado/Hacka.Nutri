import SwiftUI

/// Formulário de cadastro de um novo paciente (nome, sexo, e-mail), reaproveitado
/// também para editar um paciente já existente: quando `pacienteExistente` é
/// passado, o botão salva a edição (PUT) direto em vez de ir para a 1ª anamnese.
struct FormPacienteView: View {

    var pacienteExistente: Paciente? = nil

    @State var novoPaciente = Paciente()

    @StateObject var viewModel = ViewModel()
    @Environment(\.dismiss) var dismiss

    var modoEdicao: Bool { pacienteExistente != nil }

    /// Verdadeiro enquanto algum campo obrigatório do paciente estiver vazio.
    var check: Bool {
            return novoPaciente.nome.isEmpty || novoPaciente.sexo.isEmpty || novoPaciente.email.isEmpty
        }

    var body: some View {
        VStack {

            Form {

                Section(header: Text("Dados do Paciente")) {

                    TextField("Nome", text: $novoPaciente.nome)
                        .textInputAutocapitalization(.words)

                    TextField("Sexo", text: $novoPaciente.sexo)

                    TextField("E-mail", text: $novoPaciente.email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
            }

            // BOTÃO FIXO EMBAIXO
            if modoEdicao {
                Button(action: {
                    viewModel.atualizaPaciente(paciente: novoPaciente, novo: false)
                    dismiss()
                }) {
                    HStack {
                        Spacer()
                        Text("Salvar")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    .padding()
                    .background(check ? Color.gray : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .shadow(radius: 3)
                }
                .padding(.bottom)
                .disabled(check)
            } else {
                NavigationLink(destination: CadastroAnamneseView(pacienteLocal: novoPaciente)) {
                    HStack {
                        Spacer()
                        Text("Continuar")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    .padding()
                    .background(check ? Color.gray : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .shadow(radius: 3)
                }
                .padding(.bottom)
                .disabled((check))
            }
        }
        .navigationTitle(modoEdicao ? "Editar Paciente" : "Novo Paciente")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .onAppear {
            if let existente = pacienteExistente {
                novoPaciente = existente
            }
        }
    }
}
