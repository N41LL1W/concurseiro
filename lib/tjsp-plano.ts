// Plano do curso TJSP. Módulo n = TITULOS[n - 1]. No banco: track 'tjsp', week = 100 + bloco, day_number = n.
// Bloco I (Português) vai do módulo 1 ao 17; Bloco II (Específicos), do 18 ao 65; Bloco III (Gerais), do 66 ao 78.
// Os módulos 1 a 15 já existem e os títulos abaixo correspondem ao conteúdo de cada um.
const parte = (nome: string, qtd: number) => Array.from({ length: qtd }, (_, i) => `${nome} — parte ${i + 1}`);

export const TITULOS: string[] = [
  // Bloco I — Língua Portuguesa (1–17)
  "Interpretação, compreensão, inferência e ponto de vista", // 1
  "Estrutura textual, coesão, coerência, referenciação e conectivos", // 2
  "Significação contextual, sinônimos, antônimos, denotação e conotação", // 3
  "Classes de palavras (1): substantivos, adjetivos, artigos, numerais e pronomes", // 4
  "Classes de palavras (2): verbos, vozes, o SE e advérbios", // 5
  "Concordância verbal e nominal", // 6
  "Regência verbal, regência nominal e crase", // 7
  "Colocação pronominal: próclise, ênclise e mesóclise", // 8
  "Concordância verbal e nominal (aprofundamento)", // 9
  "Pontuação: vírgula e demais sinais", // 10
  "Interpretação de textos, tipologia e gêneros textuais", // 11
  "Semântica: sinonímia, parônimos, polissemia, ambiguidade e figuras de linguagem", // 12
  "Morfologia: as dez classes de palavras", // 13
  "Sintaxe da oração: sujeito, predicado, complementos e termos acessórios", // 14
  "Sintaxe do período composto: coordenação e subordinação", // 15
  "Interpretação de textos (aprofundamento para a banca)", // 16
  "Revisão geral e simulado de Português (15 questões)", // 17
  // Bloco II — Conhecimentos Específicos (18–65)
  "Direito Penal — arts. 1º a 12 (aplicação da lei penal)", // 18
  "Direito Penal — arts. 100 a 106 (ação penal)", // 19
  "Direito Penal — arts. 107 a 121 (extinção da punibilidade e crimes contra a vida)", // 20
  "Direito Penal — art. 129 (lesão corporal)", // 21
  "Direito Penal — arts. 150 e 154 (violação de domicílio e segredo profissional)", // 22
  "Direito Penal — arts. 293 a 305 (crimes documentais e falsidades)", // 23
  "Direito Penal — arts. 307, 308 e 311-A", // 24
  "Direito Penal — arts. 312 a 317 (crimes praticados por funcionário público)", // 25
  "Direito Penal — arts. 319 a 333, 336, 337, 339 a 347, 357 e 359", // 26
  "Processo Penal — arts. 24 a 42 (ação penal e disposições iniciais)", // 27
  "Processo Penal — arts. 61 a 74 e 112 (competência)", // 28
  "Processo Penal — arts. 125 a 131 (medidas assecuratórias)", // 29
  "Processo Penal — arts. 156, 185, 202 a 204 e 218 a 225 (provas)", // 30
  "Processo Penal — arts. 240 a 250 e 274 (busca e apreensão)", // 31
  "Processo Penal — arts. 283 a 303 (prisão)", // 32
  "Processo Penal — arts. 351 a 363 e 370 a 372 (citações e intimações)", // 33
  "Processo Penal — arts. 396, 396-A e 406", // 34
  "Processo Penal — Tribunal do Júri, arts. 436 a 446 e 485 a 487", // 35
  "Processo Penal — arts. 513 a 518 (crimes funcionais)", // 36
  "Processo Penal — arts. 563 a 570 (nulidades)", // 37
  "Processo Penal — recursos, habeas corpus e disposições gerais", // 38
  "Lei 9.099/1995 — Juizados Especiais Criminais", // 39
  ...parte("Direito Processual Civil", 10), // 40–49
  ...parte("Direito Constitucional", 4), // 50–53
  ...parte("Direito Administrativo e Estatuto dos Funcionários Públicos de SP", 3), // 54–56
  ...parte("Direito Civil", 4), // 57–60
  ...parte("Legislação Especial e Normas da Corregedoria do TJSP", 5), // 61–65
  // Bloco III — Conhecimentos Gerais (66–78)
  "Estatuto da Pessoa com Deficiência — Lei 13.146/2015", // 66
  "Atualidades — política, economia, sociedade, cultura e acontecimentos nacionais e internacionais", // 67
  "Matemática — operações, divisibilidade, porcentagem, proporção e regra de três", // 68
  "Matemática — médias, juros simples, equações e sistemas", // 69
  "Matemática — gráficos, medidas, geometria e situações-problema", // 70
  "Raciocínio lógico — proposições e estruturas lógicas", // 71
  "Raciocínio lógico — argumentação e diagramas", // 72
  "Raciocínio lógico — sequências numéricas e figurais", // 73
  "Informática — Windows e gerenciamento de arquivos", // 74
  "Informática — Word e formatação de documentos", // 75
  "Informática — Excel, células, fórmulas, funções e gráficos", // 76
  "Informática — Teams, OneDrive, correio eletrônico e Internet", // 77
  "Revisão final geral + simulados no padrão do edital", // 78
];

export const BLOCOS = [
  { n: 1, numeral: "I", titulo: "Língua Portuguesa", info: "15 questões", de: 1, ate: 17 },
  { n: 2, numeral: "II", titulo: "Conhecimentos Específicos", info: "40 questões", de: 18, ate: 65 },
  { n: 3, numeral: "III", titulo: "Conhecimentos Gerais", info: "15 questões: atualidades, matemática, raciocínio lógico e informática", de: 66, ate: 78 },
];