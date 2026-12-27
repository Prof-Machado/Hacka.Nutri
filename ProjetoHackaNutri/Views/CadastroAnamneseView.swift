import SwiftUI

/// Formulário de anamnese de um paciente: coleta dados antropométricos e de hábitos,
/// calcula o IMC localmente e envia o conjunto para a IA (Gemini) gerar um diagnóstico
/// sugerido antes de salvar a anamnese no backend.
struct CadastroAnamneseView: View {

    @State var pacienteLocal: Paciente
    
    
    @StateObject var viewModel = ViewModel()
    
    @State var ai = Gemini()
    
    // Estados da anamnese
    @State var anamneseLocal = Anammnese()
    
    @State var irParaResultado = false
    
    @State var loading = false
    
    /// Calcula o IMC (kg/m²) e devolve o valor formatado junto da classificação OMS.
    func calcularIMC(peso: Double, altura: Double) -> String {
        // Validação básica para evitar divisão por zero
        guard altura > 0 else {
            return "Altura inválida"
        }
        
        // Cálculo do IMC
        let imc = peso / (altura * altura)
        
        // Formatar o IMC com duas casas decimais
        let imcFormatado = String(format: "%.2f", imc)
        // Classificação baseada no IMC (Padrão OMS)
        let classificacao: String
        switch imc {
        case ..<18.5:
            classificacao = "Abaixo do peso"
        case 18.5..<25.0:
            classificacao = "Peso normal"
        case 25.0..<30.0:
            classificacao = "Sobrepeso"
        default:
            classificacao = "Obesidade"
        }
        
        return "IMC: \(imcFormatado) - Classificação: \(classificacao)"
    }
    /// Converte os campos de texto (peso/altura) para `Double` com segurança e delega o cálculo do IMC.
    func executarCalculo(peso: String, altura: String) -> String{
        var resultadoTexto = ""
        // Converte Strings para Double com segurança
        if let p = Double(peso.replacingOccurrences(of: ",", with: ".")),
           let a = Double(altura.replacingOccurrences(of: ",", with: ".")) {
            
            // Chama a função lógica e atualiza o estado da UI
            resultadoTexto = calcularIMC(peso: p, altura: a)
        } else {
            resultadoTexto = "Por favor, insira valores válidos."
        }
        return resultadoTexto
    }
    
    @State var imcLocal = ""
    /// Verdadeiro quando todos os campos obrigatórios da anamnese foram preenchidos.
    var formularioEstaValido: Bool {
        !anamneseLocal.idade.isEmpty &&
        !anamneseLocal.profissao.isEmpty &&
        !anamneseLocal.peso.isEmpty &&
        !anamneseLocal.altura.isEmpty &&
        !anamneseLocal.circunferenciaAbdominal.isEmpty &&
        !anamneseLocal.circunferenciaQuadril.isEmpty &&
        !anamneseLocal.objetivos.isEmpty &&
        !anamneseLocal.resultado.isEmpty
    }
    
    var body: some View {
        @Environment(\.dismiss) var dismiss
        ZStack{
            VStack {
                
                Form {
                    
                    // HEADER PACIENTE
                    Section(header: Text("Paciente")) {
                        HStack {
                            Image(systemName: "person.fill")
                                .foregroundColor(.green)
                            
                            VStack(alignment: .leading) {
                                Text(pacienteLocal.nome)
                                    .fontWeight(.semibold)
                                Text(pacienteLocal.email)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    
                    // DADOS BÁSICOS
                    Section(header: Text("Dados Básicos")) {
                        TextField("Idade", text: $anamneseLocal.idade)
                            .keyboardType(.numberPad)
                        
                        TextField("Profissão", text: $anamneseLocal.profissao)
                    }
                    
                    // MEDIDAS
                    Section(header: Text("Medidas")) {
                        TextField("Peso (kg)", text: $anamneseLocal.peso)
                            .keyboardType(.decimalPad)
                        
                        TextField("Altura (m)", text: $anamneseLocal.altura)
                            .keyboardType(.decimalPad)
                    }
                    
                    // Histórico
                    Section(header: Text("Histórico Familiar")) {
                        TextField("Histórico Familiar", text: $anamneseLocal.historicoFamniliar)
                    }
                    
                    //IMC
                    Section(header: Text("IMC")) {
                        Text("\(executarCalculo(peso: anamneseLocal.peso, altura: anamneseLocal.altura))")
                    }
                    
                    //Circunferencias 2
                    
                    Section(header: Text("Circunferência abdominal")) {
                        TextField("Circunferência abdominal", text: $anamneseLocal.circunferenciaAbdominal)
                    }
                    Section(header: Text("Circunferência do Quadril")) {
                        TextField("Circunferência do Quadril", text: $anamneseLocal.circunferenciaQuadril)
                    }
                    
                    // Hábitos
                    Section(header: Text("Hábitos alimentares")) {
                        TextField("Hábitos alimentares", text: $anamneseLocal.habitosAlimentares)
                    }
                    
                    // Atividade
                    Section(header: Text("Atividade Física")) {
                        TextField("Nível de atividade física", text: $anamneseLocal.nivelAtividadeFisica)
                    }
                    
                    
                    // Rotina
                    Section(header: Text("Rotina e estilo de vida")) {
                        TextField("Rotina e estilo de vida", text: $anamneseLocal.rotina)
                    }
                    
                    // OBJETIVOS
                    Section(header: Text("Objetivos")) {
                        TextField("Objetivos do paciente", text: $anamneseLocal.objetivos)
                    }
                    // BOTAO GERAR DIAGNOSTICO
                    
                    // RESULTADOS
                    Section(header: HStack{ Text("Resultado"); Button("Gerar diagnóstico") {
                        Task {
                            loading = true
                            var pacienteEnviar = pacienteLocal
                            
                            pacienteEnviar.listaAnamnese.append(anamneseLocal)
                            
                            let airesponse = await ai.sendMsg(pacienteObj: pacienteEnviar)
                            
                            anamneseLocal.resultado = airesponse
                            
                            loading = false
                        }
                    }}) {
                        Text(anamneseLocal.resultado)
                    }
                }
                
                // BOTÃO SALVAR
                Button(action: {
                    // Aqui você vai salvar a anamnese depois
                    //criar um objeto Anamnese com os campos do formulario
                    let dataAtual = Date()
                    let formatador = DateFormatter()
                    
                    // Define o formato desejado
                    formatador.dateFormat = "dd/MM/yyyy HH:mm:ss"
                    
                    // Opcional: define a localidade para garantir o idioma correto
                    formatador.locale = Locale(identifier: "pt_BR")
                    
                    anamneseLocal.data = formatador.string(from: dataAtual)
                    anamneseLocal.imc = executarCalculo(peso: anamneseLocal.peso, altura: anamneseLocal.altura)
                    pacienteLocal.listaAnamnese.append(anamneseLocal)
                    
                    viewModel.atualizaPaciente(paciente: pacienteLocal, novo: pacienteLocal.id == nil)
                    irParaResultado = true
                }) {
                    HStack {
                        Spacer()
                        Text("Salvar Anamnese")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    .padding()
                    .background(formularioEstaValido ? Color.green : Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 3)
                }
                .disabled(!formularioEstaValido)
                .padding()
            }
            
            if loading {
                Color.black.opacity(0.4)
                    .edgesIgnoringSafeArea(.all)
                VStack(spacing: 20) {
                    ProgressView()
                        .scaleEffect(1.5)
                    
                    Text("Gerando diagnóstico")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle("Nova Anamnese")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $irParaResultado) {
            //PacienteView(pacienteLocal: pacienteLocal)
            ContentView()
        }
        .background(Color(.systemGroupedBackground))
    }
}
