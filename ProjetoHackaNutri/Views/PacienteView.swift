import SwiftUI

/// Perfil do paciente: mostra os dados cadastrais e o histórico de anamneses já registradas,
/// com atalho para iniciar uma nova anamnese.
struct PacienteView: View {

    @State var pacienteLocal: Paciente
    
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
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Paciente")
        .navigationBarTitleDisplayMode(.inline)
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
