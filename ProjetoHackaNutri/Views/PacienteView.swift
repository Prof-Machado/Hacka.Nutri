import SwiftUI

/// Perfil do paciente: mostra os dados cadastrais e o histórico de anamneses já registradas,
/// com atalho para iniciar uma nova anamnese.
struct PacienteView: View {

    @State var pacienteLocal: Paciente

    @StateObject var viewModel = ViewModel()
    @State var mostraConfirmaExclusao = false
    @State var irParaLista = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // HEADER (perfil)
                VStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(Color.green.opacity(0.2))
                            .frame(width: 80, height: 80)
                        
                        Image(systemName: "person.fill")
                            .font(.largeTitle)
                            .foregroundColor(.green)
                    }
                    
                    Text(pacienteLocal.nome)
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                // INFORMAÇÕES
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Informações")
                        .font(.headline)
                    
                    infoRow(icon: "person", title: "Sexo", value: pacienteLocal.sexo)
                    infoRow(icon: "envelope", title: "Email", value: pacienteLocal.email)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                
                // ANAMNESES
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Anamneses")
                        .font(.headline)
                    
                    ForEach(pacienteLocal.listaAnamnese, id: \.self) { item in
                        NavigationLink(destination: AnamneseView(anamneseLocal: item)) {
                            
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("Consulta")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                    
                                    Text(item.data)
                                        .font(.headline)
                                }
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(radius: 1)
                        }
                    }
                    // Botão Nova Anamnese
                    NavigationLink(destination: CadastroAnamneseView(pacienteLocal: pacienteLocal)) {
                        HStack {
                            Image(systemName: "plus")
                            Text("Nova Anamnese")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                        .shadow(radius: 3)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // AÇÕES
                HStack(spacing: 12) {
                    NavigationLink(destination: FormPacienteView(pacienteExistente: pacienteLocal)) {
                        HStack {
                            Image(systemName: "pencil")
                            Text("Editar")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(12)
                    }

                    Button(role: .destructive) {
                        mostraConfirmaExclusao = true
                    } label: {
                        HStack {
                            Image(systemName: "trash")
                            Text("Excluir")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .foregroundColor(.red)
                        .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Paciente")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            "Excluir \(pacienteLocal.nome)? Essa ação não pode ser desfeita.",
            isPresented: $mostraConfirmaExclusao,
            titleVisibility: .visible
        ) {
            Button("Excluir", role: .destructive) {
                viewModel.excluiPaciente(paciente: pacienteLocal)
                irParaLista = true
            }
            Button("Cancelar", role: .cancel) {}
        }
        .navigationDestination(isPresented: $irParaLista) {
            ContentView()
        }
    }
}

// COMPONENTE REUTILIZÁVEL
/// Linha "ícone + rótulo + valor" usada nos cartões de informação do paciente.
func infoRow(icon: String, title: String, value: String) -> some View {
    HStack {
        Image(systemName: icon)
            .foregroundColor(.green)
            .frame(width: 25)
        
        VStack(alignment: .leading) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.body)
        }
    }
}
