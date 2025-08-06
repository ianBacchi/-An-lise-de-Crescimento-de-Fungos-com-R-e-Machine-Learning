# Análise de Crescimento de Fungos com R e Machine Learning

![Linguagem](https://img.shields.io/badge/Linguagem-R-blue.svg)
![Licença](https://img.shields.io/badge/Licen%C3%A7a-MIT-green.svg)

Este projeto utiliza técnicas de processamento de imagem e machine learning em R para analisar quantitativamente o crescimento de uma colônia de fungos a partir de um vídeo em time-lapse. O objetivo é segmentar a imagem para medir a área coberta pelo fungo em cada dia e, ao final, plotar a curva de crescimento ao longo do tempo.

---

## 📖 Sumário

* [O Problema](#-o-problema)
* [Tecnologias Utilizadas](#-tecnologias-utilizadas)
* [Metodologia](#-metodologia)
* [Adaptando o Projeto para Seu Próprio Vídeo](#-adaptando-o-projeto-para-seu-próprio-vídeo)
* [Estrutura do Projeto](#-estrutura-do-projeto)
* [Como Executar](#-como-executar)
* [Resultados](#-resultados)
* [Autor](#-autor)
* [Agradecimentos](#-agradecimentos)

---

## 🎯 O Problema

A análise de processos biológicos, como o crescimento de microrganismos, muitas vezes depende de observação qualitativa. Este projeto busca resolver esse problema aplicando uma abordagem quantitativa e automatizada para responder à seguinte pergunta:

**"Qual é a taxa de crescimento de uma colônia de fungos em uma placa de Petri, medida pela área de cobertura ao longo de vários dias?"**

Para isso, foi desenvolvido um pipeline em R que processa um vídeo, identifica os pixels correspondentes ao fungo e calcula a área ocupada em cada estágio de tempo.

---

## 🛠️ Tecnologias Utilizadas

* **Linguagem:** R
* **Pacotes Principais:**
    * `randomForest`: Para a criação do modelo de classificação de pixels.
    * `OpenImageR`: Para leitura, manipulação e salvamento de imagens.
    * `av`: Para a extração programática dos frames de um vídeo.

---

## 🔬 Metodologia

O fluxo de trabalho foi dividido em 4 etapas principais:

1.  **Extração de Frames:** A partir de um vídeo em time-lapse, foram extraídos frames representativos de cada dia do experimento usando o pacote `av`.
2.  **Preparação dos Dados de Treinamento:** Foram criadas manualmente pequenas imagens de amostra para treinar o modelo, cada uma representando uma classe visual distinta (Fungo, Fundo do Ágar, Semente, Borda da Placa, Fundo Preto).
3.  **Treinamento do Modelo de Segmentação:** Utilizando os pixels das imagens de amostra, um modelo de **Random Forest** foi treinado para se tornar um classificador capaz de, para qualquer pixel da imagem, predizer a qual classe ele pertence.
4.  **Análise em Lote e Medição de Área:** Um loop foi criado para processar cada frame, aplicar o modelo treinado, e contar os pixels da classe "Fungo", armazenando o resultado.
5.  **Visualização:** Ao final, uma tabela com os dados de crescimento é gerada, juntamente com um gráfico da curva de crescimento e imagens de validação visual com as áreas segmentadas destacadas em cores.

---

## 🧬 Adaptando o Projeto para Seu Próprio Vídeo

Para utilizar este pipeline com seu próprio vídeo de crescimento, siga estes dois passos cruciais:

### Parte 1: Extrair os Frames do Seu Vídeo

Você precisa de uma pasta com uma sequência de imagens (`.png` ou `.jpg`) do seu vídeo.
* **Método Programático (Recomendado):** Adapte a primeira parte do script `script_analise.R`. Crie a tabela `tempos_para_extrair` com os dias e segundos correspondentes aos eventos do *seu* vídeo e use o código para extrair os frames automaticamente.
* **Método Manual:** Se preferir, você pode extrair os frames manualmente usando um software de edição de vídeo ou tirando screenshots em momentos-chave. O importante é salvá-los com nomes sequenciais (ex: `dia_01.png`, `dia_02.png`, etc.) em uma pasta.

### Parte 2: Criar Suas Próprias Amostras de Treinamento (O Passo Mais Importante)

Cada ambiente de imagem (iluminação, cor do ágar, tipo de fungo) é único. Portanto, você **precisa** treinar o modelo com amostras retiradas das *suas* imagens para que ele seja preciso.

1.  **Escolha uma Imagem de Referência:** Pegue um dos frames que você extraiu onde todas as classes que você quer identificar estejam bem visíveis.
2.  **Use um Editor de Imagens:** Um programa simples como o **Paint (Windows)**, **Preview (Mac)** ou **GIMP (multiplataforma)** é suficiente.
3.  **Corte e Salve Cada Classe:** Para cada categoria visual que seu modelo precisa aprender, selecione uma pequena área "pura" daquela categoria, corte-a e salve-a como um novo arquivo `.png`. Para este projeto, as amostras foram:
    * `fungo_amostra.png`
    * `fundo_amostra.png` (o ágar)
    * `semente_amostra.png`
    * `borda_amostra.png` (a borda da placa)
    * `fundo_preto_amostra.png`
4.  **Nomeie e Posicione os Arquivos:** Salve essas novas amostras com os mesmos nomes usados no script R e coloque-as na mesma pasta principal do projeto. Se você usar nomes diferentes, lembre-se de atualizar os nomes no script `script_analise.R`.

Após completar esses dois passos, você está pronto para rodar o script com seus próprios dados!

---

## 📂 Estrutura do Projeto

```
/seu-projeto-fungo
├── Resultados/
│   ├── Destaques_Coloridos/   # Imagens com áreas pintadas
│   ├── Mascaras_Preto_Branco/ # Máscaras de segmentação
│   └── resultados_crescimento.csv # Tabela final com os dados
│
├── dias/                     # Frames extraídos do vídeo (dia_00.png, etc.)
│
├── fungo_amostra.png         # Arquivos de amostra para treinamento
├── fundo_amostra.png
├── semente_amostra.png
├── borda_amostra.png
├── fundo_preto_amostra.png
│
├── script_analise.R          # O script R principal
└── README.md                 # Este arquivo
```

---

## 🚀 Como Executar

### Para Reproduzir a Análise Original
1.  **Clone o repositório:** `git clone https://github.com/seu-usuario/seu-projeto-fungo.git`
2.  **Instale as dependências do R:** Abra o RStudio e execute `install.packages(c("OpenImageR", "randomForest", "av"))`.
3.  **Execute o script:** Abra o arquivo `script_analise.R` e rode-o por completo. Os caminhos já devem estar configurados para usar os dados incluídos no projeto.

### Para Usar Seus Próprios Dados
1.  Siga as instruções na seção **[Adaptando o Projeto para Seu Próprio Vídeo](#-adaptando-o-projeto-para-seu-próprio-vídeo)**.
2.  Após preparar seus frames e suas amostras, atualize os caminhos das pastas no início do script `script_analise.R`.
3.  Execute o script.

---

## 📈 Resultados

Após a execução, o script gera uma tabela com a área do fungo (em pixels e percentual) para cada dia. O principal resultado visual é a **curva de crescimento**:

*[Insira aqui uma imagem do seu gráfico final, por exemplo: `Resultados/grafico_crescimento.png`]*

Além disso, para cada dia, é gerada uma imagem de validação visual na pasta `Resultados/Destaques_Coloridos/`, que demonstra a precisão da segmentação:

*[Insira aqui uma das suas imagens de destaque, por exemplo: `Resultados/Destaques_Coloridos/destaque_dia_10.png`]*

---

## 👤 Autor

* **Ian Bacchi Nascimento**
* **LinkedIn:** https://www.linkedin.com/in/ian-bacchi-nascimento-466327222?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app
* **E-mail:** ianbacchi@gmail.com

---

## 🙏 Agradecimentos

* Agradecimentos ao Diretor do campus da utfpr Apucarana pela base do código 
* Vídeo em time-lapse utilizado para análise obtido do canal [MrDannyArcher](https://www.youtube.com/@MrDannyArcher) no YouTube.
