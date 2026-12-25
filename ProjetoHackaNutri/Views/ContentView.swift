import SwiftUI

/// Tela inicial: lista os pacientes cadastrados e dá acesso ao cadastro de um novo paciente.
/// Busca a lista do backend (Node-RED/Cloudant) assim que a view aparece em tela.
struct ContentView: View {

    @StateObject var viewModel = ViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // Título
                Text("Pacientes")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                // Botão Novo Paciente
                NavigationLink(destination: FormPacienteView()) {
                    HStack {
                        Image(systemName: "plus")
                        Text("Novo Paciente")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(12)
                    .shadow(radius: 3)
                }
                
                // Lista
                List {
                    ForEach(viewModel.pacientes) { item in
                        NavigationLink(destination: PacienteView(pacienteLocal: item)) {
                            
                            HStack(spacing: 15) {
                                
                                // Ícone
                                ZStack {
                                    Circle()
                                        .fill(Color.green.opacity(0.2))
                                        .frame(width: 45, height: 45)
                                    
                                    Image(systemName: "person.fill")
                                        .foregroundColor(.green)
                                }
                                
                                // Nome
                                VStack(alignment: .leading) {
                                    Text(item.nome)
                                        .font(.headline)
                                    
                                    Text("Paciente cadastrado")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }
                .listStyle(.plain)
            }
            .padding()
            .navigationBarHidden(true)
        }
        .onAppear() {
            viewModel.fetch()
        }
    }
}

#Preview {
    ContentView()
}
