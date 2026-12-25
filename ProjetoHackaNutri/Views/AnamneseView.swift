import SwiftUI

/// Tela de detalhes (somente leitura) de uma anamnese já registrada, incluindo
/// o diagnóstico sugerido pela IA no bloco "Resultado".
struct AnamneseView: View {

    @State var anamneseLocal: Anammnese
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // HEADER
                VStack(spacing: 8) {
                    Text("Anamnese")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(anamneseLocal.data)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                // DADOS PESSOAIS
                sectionCard(title: "Dados Pessoais") {
                    infoRow(title: "Idade", value: anamneseLocal.idade)
                    infoRow(title: "Profissão", value: anamneseLocal.profissao)
                }
                
                // MEDIDAS
                sectionCard(title: "Medidas Corporais") {
                    infoRow(title: "Peso", value: anamneseLocal.peso)
                    infoRow(title: "Altura", value: anamneseLocal.altura)
                    infoRow(title: "IMC", value: anamneseLocal.imc)
                    infoRow(title: "Cintura", value: anamneseLocal.circunferenciaAbdominal)
                    infoRow(title: "Quadril", value: anamneseLocal.circunferenciaQuadril)
                }
                
                // HÁBITOS
                sectionCard(title: "Hábitos") {
                    infoRow(title: "Alimentação", value: anamneseLocal.habitosAlimentares)
                    infoRow(title: "Atividade Física", value: anamneseLocal.nivelAtividadeFisica)
                    infoRow(title: "Rotina", value: anamneseLocal.rotina)
                }
                
                // HISTÓRICO
                sectionCard(title: "Histórico Familiar") {
                    Text(anamneseLocal.historicoFamniliar)
                        .foregroundColor(.secondary)
                }
                
                // OBJETIVOS
                sectionCard(title: "Objetivos") {
                    Text(anamneseLocal.objetivos)
                        .foregroundColor(.secondary)
                }
                
                // RESULTADO (DESTAQUE)
                sectionCard(title: "Resultado") {
                    Text(anamneseLocal.resultado)
                        .font(.headline)
                        .foregroundColor(.green)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Detalhes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// COMPONENTE DE CARD
/// Cartão com título em destaque e conteúdo livre, reaproveitado em cada seção da anamnese.
func sectionCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(alignment: .leading, spacing: 10) {
        Text(title)
            .font(.headline)
        
        content()
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding()
    .background(Color.white)
    .cornerRadius(12)
    .shadow(radius: 1)
}

// COMPONENTE DE LINHA
/// Linha "rótulo + valor" usada dentro dos `sectionCard` desta tela.
func infoRow(title: String, value: String) -> some View {
    HStack {
        Text(title)
            .foregroundColor(.gray)
        
        Spacer()
        
        Text(value)
            .fontWeight(.medium)
    }
}
