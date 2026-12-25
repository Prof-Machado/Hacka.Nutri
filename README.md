# **HACKA.NUTRI**

<p align="center">
  <img src="https://readme-typing-svg.herokuapp.com?size=30&duration=3000&color=0A66C2&center=true&vCenter=true&width=900&lines=HackaTruck+MakerSpace;Swift+iOS+%7C+AI+%7C+Cloud+%7C+IoT;Applied+Technology+for+Health"/>
</p>


> ###  O **HACKA.NUTRI** é um protótipo de App na área da saúde entregue como Projeto final desenvolvido no programa HackaTruck MakerSpace em contexto de hackathon com foco em inovação.
---

<p align="center">

<!-- PROJETO -->
<img src="https://img.shields.io/badge/HACKA.NUTRI-Smart%20Nutrition-0A66C2?style=for-the-badge&logo=github" />

<br>

<!-- STACK -->
<img src="https://img.shields.io/badge/Swift-iOS-orange?style=for-the-badge&logo=swift" />
<img src="https://img.shields.io/badge/Node--RED-Flow-red?style=for-the-badge&logo=nodered" />
<img src="https://img.shields.io/badge/Postman-API-orange?style=for-the-badge&logo=postman" />
<img src="https://img.shields.io/badge/Gemini-AI-blueviolet?style=for-the-badge" />
<img src="https://img.shields.io/badge/Cloud-Integration-blue?style=for-the-badge&logo=googlecloud" />

<br>

<!-- ARQUITETURA -->
<img src="https://img.shields.io/badge/iOS%20App-Swift-black?style=for-the-badge&logo=apple" />
<img src="https://img.shields.io/badge/Backend-Node--RED-red?style=for-the-badge&logo=nodered" />
<img src="https://img.shields.io/badge/AI-Cloud%20Gemini-blueviolet?style=for-the-badge" />
<img src="https://img.shields.io/badge/IBM%20Cloud-Services-blue?style=for-the-badge&logo=ibm" />
<img src="https://img.shields.io/badge/Cloudant-Database-lightgrey?style=for-the-badge" />
<img src="https://img.shields.io/badge/IoT-Sensors-green?style=for-the-badge" />
<img src="https://img.shields.io/badge/AI-Machine%20Learning-purple?style=for-the-badge" />

<br>

<!-- GITHUB -->
<img src="https://img.shields.io/github/stars/Prof-Machado/Hacka.Nutri?style=for-the-badge" />
<img src="https://img.shields.io/github/forks/Prof-Machado/Hacka.Nutri?style=for-the-badge" />
<img src="https://img.shields.io/github/issues/Prof-Machado/Hacka.Nutri?style=for-the-badge" />
<img src="https://img.shields.io/github/last-commit/Prof-Machado/Hacka.Nutri?style=for-the-badge" />

</p>

<p align="center">

<img src="https://komarev.com/ghpvc/?username=Prof-Machado&label=Visualizações&color=0e75b6&style=for-the-badge" />

</p>

---
<p align="center">

<img src="https://skillicons.dev/icons?i=swift,apple,xcode,nodejs,ibm,git,github" />

</p>

---

## 📱 O que o app faz

O **Hacka.Nutri** é um app iOS (SwiftUI) de apoio ao nutricionista: ele cadastra pacientes, registra
anamneses (antropometria, hábitos, histórico) e usa a IA do **Google Gemini** para sugerir um
diagnóstico nutricional a partir desses dados. Fluxo de telas:

1. **Pacientes** (`ContentView`) — lista os pacientes já cadastrados e permite criar um novo.
2. **Novo Paciente** (`FormPacienteView`) — formulário com nome, sexo e e-mail.
3. **Nova Anamnese** (`CadastroAnamneseView`) — coleta peso, altura, hábitos, objetivos etc.,
   calcula o IMC localmente e tem um botão "Gerar diagnóstico" que envia os dados ao Gemini.
4. **Perfil do Paciente** (`PacienteView`) — dados do paciente e histórico de anamneses.
5. **Detalhes da Anamnese** (`AnamneseView`) — leitura de uma anamnese já salva, com o diagnóstico sugerido.

O backend (fora deste repositório) é um flow **Node-RED** (`flows_NodeRed.json`, nesta raiz) que
expõe os endpoints REST (`leituraUFPA`, `envioUFPA`, `atualizaUFPA`) usados por `Service.swift`,
persistindo os pacientes num banco **Cloudant** na IBM Cloud.

> ⚠️ **Aviso de segurança**: o `Info.plist` deste projeto chegou a ter, em texto puro, uma chave de API
> do Google Gemini (`API_KEY`) publicada neste repositório público. O valor foi removido do arquivo atual,
> mas essa chave antiga deve ser considerada comprometida — **revogue/rotacione no Google Cloud Console**
> se ainda não fez isso. Ela continua recuperável em commits antigos deste histórico até uma reescrita de
> histórico (não feita aqui). Pra rodar localmente, preencha `API_KEY` no `Info.plist` com uma chave nova,
> sem commitar o valor — idealmente via um `.xcconfig` fora do controle de versão. Ver comentário
> em `ProjetoHackaNutri/Services/APIKEY.swift`.

> ⚠️ **Rede local**: as URLs em `ViewModels/ObservableObject.swift` (`http://192.168.128.24:1880/...`)
> apontam para um IP fixo de rede local do Node-RED — o app só funciona se o dispositivo/simulador
> estiver na mesma rede que esse servidor.

## 🛠️ Como abrir no Xcode e rodar

```bash
git clone https://github.com/Prof-Machado/Hacka.Nutri.git
cd Hacka.Nutri
open ProjetoHackaNutri.xcodeproj
```

1. O Xcode resolve a dependência SwiftPM `generative-ai-swift` (Package.resolved) automaticamente.
2. Selecione o scheme **ProjetoHackaNutri** e um simulador de iPhone como destino.
3. `Cmd+R` para rodar. O app exige o backend Node-RED acessível na rede (ver aviso acima) para
   listar/salvar pacientes e gerar diagnóstico.
4. Build por linha de comando (o mesmo usado pela Action de CI):
   ```bash
   xcodebuild -project ProjetoHackaNutri.xcodeproj -scheme ProjetoHackaNutri \
     -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build
   ```

## 📂 Estrutura do Projeto

```bash
📁 HACKA.NUTRI
├── 📁 ProjetoHackaNutri.xcodeproj
│   └── xcshareddata/
│       ├── swiftpm/Package.resolved
│       └── xcschemes/ProjetoHackaNutri.xcscheme   # scheme compartilhado (CI depende dele)
│
├── 📁 ProjetoHackaNutri
│   ├── ProjetoHackaNutriApp.swift     # ponto de entrada (@main)
│   ├── Info.plist
│   │
│   ├── 📁 Views/                      # telas SwiftUI
│   │   ├── ContentView.swift
│   │   ├── FormPacienteView.swift
│   │   ├── CadastroAnamneseView.swift
│   │   ├── PacienteView.swift
│   │   └── AnamneseView.swift
│   │
│   ├── 📁 ViewModels/                 # estado observável + modelos de dados
│   │   └── ObservableObject.swift     # Paciente, Anammnese, ViewModel
│   │
│   ├── 📁 Services/                   # rede e integração com IA
│   │   ├── Service.swift              # chamadas HTTP (Node-RED)
│   │   ├── Gemini.swift               # cliente do Google Gemini
│   │   └── APIKEY.swift               # leitura da chave do Info.plist
│   │
│   └── 📁 Resources/
│       └── Assets.xcassets            # AppIcon, AccentColor
│
├── flows_NodeRed.json      # flow do backend (Node-RED)
├── LICENSE
└── README.md
```


##  Roadmap

- [x] Definição do problema  
- [x] Ideação da solução  
- [x] Protótipo inicial  
- [ ] Integração completa com serviços  
- [ ] Refinamento da aplicação  
- [ ] Deploy  

---
### EQUIPE

<p align="center">

 <img src="https://img.shields.io/badge/Manuela-Prof--Machado-0A66C2?style=for-the-badge&logo=github" /> 
 <img src="https://img.shields.io/badge/Joeny-joenyfarias-181717?style=for-the-badge&logo=github" />     
 <img src="https://img.shields.io/badge/Breno-breno--fo-181717?style=for-the-badge&logo=github" />       
 <img src="https://img.shields.io/badge/Gabriel-bil--sousa-181717?style=for-the-badge&logo=github" />    

</p>

---

## ⭐ Apoie o Projeto

Se você gostou:

```bash
⭐ Dê uma estrela no repositório
🍴 Faça um fork
🛠️ Contribua
```

<!-- REPOS -->
---

## Repositórios

| Área | Repositório | Descrição |
|---|---|---|
| Site e portfólio | [LINKSTREE](https://github.com/Prof-Machado/linkstree) | Site pessoal com os projetos OEFCI, ISS e KUBRIK |
| Física básica | [MOYSES-FISICA-1](https://github.com/Prof-Machado/MOYSES-FISICA-1) | Soluções do Curso de Física Básica 1 (Mecânica) |
| Física e matemática | [MATH-PHYSICS-CODE-PLOTS](https://github.com/Prof-Machado/MATH-PHYSICS-CODE-PLOTS) | Problemas resolvidos com código e gráfico |
| Física e matemática | [MATH-PHYSICS-JS-ANIMATIONS](https://github.com/Prof-Machado/MATH-PHYSICS-JS-ANIMATIONS) | Animações em HTML, CSS e JavaScript |
| Física e engenharia química | [PHYSICS-CHEMENG-SIMULATIONS-TABLES](https://github.com/Prof-Machado/PHYSICS-CHEMENG-SIMULATIONS-TABLES) | Simulações com animação e tabela de resultados |
| Física computacional | [OCTAVE_CODES-PHYSICS](https://github.com/Prof-Machado/OCTAVE_CODES-PHYSICS) | Métodos numéricos em Octave |
| Física computacional | [MATHEMATICA_CODES_FUNCTIONS](https://github.com/Prof-Machado/MATHEMATICA_CODES_FUNCTIONS) | Funções em Wolfram Mathematica |
| HackaTruck MakerSpace | [Desafios-HackaTruck-MakerSpace](https://github.com/Prof-Machado/Desafios-HackaTruck-MakerSpace) | Aulas e desafios em Swift |
| HackaTruck MakerSpace | **Hacka.Nutri** (este) | Aplicativo de saúde em Swift |
