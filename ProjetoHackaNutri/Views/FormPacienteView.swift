import SwiftUI

/// Formulário de cadastro de um novo paciente (nome, sexo, e-mail).
/// Ao preencher os campos obrigatórios, habilita o avanço para a primeira anamnese.
struct FormPacienteView: View {

    @State var novoPaciente = Paciente()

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
        .navigationTitle("Novo Paciente")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }
}
