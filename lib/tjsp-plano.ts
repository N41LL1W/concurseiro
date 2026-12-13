// Plano do curso TJSP. No banco: track 'tjsp', week = 100 + bloco, day_number = número do módulo.
// Bloco I (Português) vai do módulo 1 ao 59; Bloco II (Específicos), do 60 ao 107; Bloco III (Gerais), do 108 ao 120.
// Módulos 1 a 22: já desenvolvidos (títulos conferidos com o conteúdo). Módulos 23 a 46: planejamento do usuário.
// Módulos 47 a 50: complementos de morfologia (preposição/conjunção/interjeição, classes no contexto, verbos e advérbios, formação de palavras).
// Módulos 51 a 59: revisões e simulados de Português.
// A página usa o bloco gravado no banco para os módulos que já existem; este plano vale para os títulos "Em breve".
export const TITULOS: string[] = [
  // Bloco I — Língua Portuguesa (1–59)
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
  "Semântica: significação das palavras e relações de sentido (reforço)", // 17
  "Ortografia oficial, acentuação gráfica e emprego do hífen", // 18
  "Concordância verbal e nominal: regras avançadas e casos especiais", // 19
  "Regência verbal e nominal, crase e relações entre regência e sentido", // 20
  "Colocação pronominal: próclise, ênclise, mesóclise e construções especiais", // 21
  "Pontuação — aprofundamento completo: vírgula, ponto e vírgula, dois-pontos, travessão, parênteses, aspas e alteração de sentido", // 22
  "Frase, oração e período: conceitos, estrutura e identificação de verbos", // 23
  "Termos essenciais da oração: sujeito e predicado, classificação do sujeito", // 24
  "Termos integrantes da oração: objetos, complemento nominal, agente da passiva e predicativo", // 25
  "Termos acessórios da oração: adjunto adnominal, adjunto adverbial, aposto e vocativo", // 26
  "Predicação verbal: transitivos, intransitivos, de ligação e predicativo em contexto", // 27
  "Período simples e período composto: identificação, estrutura e relações sintáticas", // 28
  "Orações coordenadas: assindéticas e sindéticas", // 29
  "Orações subordinadas substantivas", // 30
  "Orações subordinadas adjetivas: restritivas, explicativas e efeitos da pontuação", // 31
  "Orações subordinadas adverbiais", // 32
  "Orações reduzidas: infinitivo, gerúndio e particípio", // 33
  "Valores e funções das conjunções: causa, consequência, condição, concessão, oposição, conclusão e finalidade", // 34
  "Pronomes relativos e suas funções sintáticas: que, quem, cujo, onde, o qual", // 35
  "Vozes verbais: ativa, passiva analítica, passiva sintética e reflexiva", // 36
  "Discurso direto, indireto e indireto livre", // 37
  "Coesão textual: referenciação, substituição, repetição, elipse, anáfora, catáfora e conectivos", // 38
  "Coerência textual: relações lógicas, contradições, progressão temática e unidade", // 39
  "Reescrita de frases e substituição de expressões: preservação do sentido e equivalência sintática", // 40
  "Paralelismo sintático e semântico", // 41
  "Ambiguidade sintática: identificação, causas e reescrita de períodos ambíguos", // 42
  "Ortografia oficial: emprego de letras, grafias semelhantes e palavras frequentemente confundidas", // 43
  "Acentuação gráfica: oxítonas, paroxítonas, proparoxítonas, hiatos e acentos diferenciais", // 44
  "Novo Acordo Ortográfico: hífen, prefixos, sufixos e alterações ortográficas", // 45
  "Emprego do hífen e casos especiais: prefixação, composição e exceções", // 46
  "Preposições, conjunções e interjeições: classificação, emprego e relações de sentido", // 47
  "Emprego das classes de palavras no contexto: flexões, formação de palavras e identificação morfológica", // 48
  "Verbos e advérbios: revisão aprofundada, conjugação, correlação verbal e efeitos de sentido", // 49
  "Estrutura e formação das palavras: radical, afixos, derivação, composição e famílias de palavras", // 50
  "Revisão geral de morfologia e classes de palavras, com identificação contextual", // 51
  "Revisão geral de sintaxe, funções sintáticas e análise de períodos", // 52
  "Revisão integrada: concordância, regência, crase e colocação pronominal", // 53
  "Revisão integrada: pontuação, orações subordinadas e coordenadas", // 54
  "Interpretação textual avançada: textos longos, inferências, argumentação e questões difíceis", // 55
  "Reescrita, equivalência de sentido, substituição de conectivos e correção gramatical", // 56
  "Questões integradas VUNESP: gramática e interpretação", // 57
  "Simulado completo de Português — nível TJSP (15 questões, gabarito comentado)", // 58
  "Revisão final estratégica de Português: erros recorrentes e pontos de atenção", // 59
  // Bloco II — Conhecimentos Específicos (60–107)
  "Direito Penal — arts. 1º a 12 (aplicação da lei penal)", // 60
  "Direito Penal — arts. 100 a 106 (ação penal)", // 61
  "Direito Penal — arts. 107 a 121 (extinção da punibilidade e crimes contra a vida)", // 62
  "Direito Penal — art. 129 (lesão corporal)", // 63
  "Direito Penal — arts. 150 e 154 (violação de domicílio e segredo profissional)", // 64
  "Direito Penal — arts. 293 a 305 (crimes documentais e falsidades)", // 65
  "Direito Penal — arts. 307, 308 e 311-A", // 66
  "Direito Penal — arts. 312 a 317 (crimes praticados por funcionário público)", // 67
  "Direito Penal — arts. 319 a 333, 336, 337, 339 a 347, 357 e 359", // 68
  "Processo Penal — arts. 24 a 42 (ação penal e disposições iniciais)", // 69
  "Processo Penal — arts. 61 a 74 e 112 (competência)", // 70
  "Processo Penal — arts. 125 a 131 (medidas assecuratórias)", // 71
  "Processo Penal — arts. 156, 185, 202 a 204 e 218 a 225 (provas)", // 72
  "Processo Penal — arts. 240 a 250 e 274 (busca e apreensão)", // 73
  "Processo Penal — arts. 283 a 303 (prisão)", // 74
  "Processo Penal — arts. 351 a 363 e 370 a 372 (citações e intimações)", // 75
  "Processo Penal — arts. 396, 396-A e 406", // 76
  "Processo Penal — Tribunal do Júri, arts. 436 a 446 e 485 a 487", // 77
  "Processo Penal — arts. 513 a 518 (crimes funcionais)", // 78
  "Processo Penal — arts. 563 a 570 (nulidades)", // 79
  "Processo Penal — recursos, habeas corpus e disposições gerais", // 80
  "Lei 9.099/1995 — Juizados Especiais Criminais", // 81
  "Direito Processual Civil — parte 1", // 82
  "Direito Processual Civil — parte 2", // 83
  "Direito Processual Civil — parte 3", // 84
  "Direito Processual Civil — parte 4", // 85
  "Direito Processual Civil — parte 5", // 86
  "Direito Processual Civil — parte 6", // 87
  "Direito Processual Civil — parte 7", // 88
  "Direito Processual Civil — parte 8", // 89
  "Direito Processual Civil — parte 9", // 90
  "Direito Processual Civil — parte 10", // 91
  "Direito Constitucional — parte 1", // 92
  "Direito Constitucional — parte 2", // 93
  "Direito Constitucional — parte 3", // 94
  "Direito Constitucional — parte 4", // 95
  "Direito Administrativo e Estatuto dos Funcionários Públicos de SP — parte 1", // 96
  "Direito Administrativo e Estatuto dos Funcionários Públicos de SP — parte 2", // 97
  "Direito Administrativo e Estatuto dos Funcionários Públicos de SP — parte 3", // 98
  "Direito Civil — parte 1", // 99
  "Direito Civil — parte 2", // 100
  "Direito Civil — parte 3", // 101
  "Direito Civil — parte 4", // 102
  "Legislação Especial e Normas da Corregedoria do TJSP — parte 1", // 103
  "Legislação Especial e Normas da Corregedoria do TJSP — parte 2", // 104
  "Legislação Especial e Normas da Corregedoria do TJSP — parte 3", // 105
  "Legislação Especial e Normas da Corregedoria do TJSP — parte 4", // 106
  "Legislação Especial e Normas da Corregedoria do TJSP — parte 5", // 107
  // Bloco III — Conhecimentos Gerais (108–120)
  "Estatuto da Pessoa com Deficiência — Lei 13.146/2015", // 108
  "Atualidades — política, economia, sociedade, cultura e acontecimentos nacionais e internacionais", // 109
  "Matemática — operações, divisibilidade, porcentagem, proporção e regra de três", // 110
  "Matemática — médias, juros simples, equações e sistemas", // 111
  "Matemática — gráficos, medidas, geometria e situações-problema", // 112
  "Raciocínio lógico — proposições e estruturas lógicas", // 113
  "Raciocínio lógico — argumentação e diagramas", // 114
  "Raciocínio lógico — sequências numéricas e figurais", // 115
  "Informática — Windows e gerenciamento de arquivos", // 116
  "Informática — Word e formatação de documentos", // 117
  "Informática — Excel, células, fórmulas, funções e gráficos", // 118
  "Informática — Teams, OneDrive, correio eletrônico e Internet", // 119
  "Revisão final geral + simulados no padrão do edital", // 120
];

export const BLOCOS = [
  { n: 1, numeral: "I", titulo: "Língua Portuguesa", info: "15 questões", de: 1, ate: 59 },
  { n: 2, numeral: "II", titulo: "Conhecimentos Específicos", info: "40 questões", de: 60, ate: 107 },
  { n: 3, numeral: "III", titulo: "Conhecimentos Gerais", info: "15 questões: atualidades, matemática, raciocínio lógico e informática", de: 108, ate: 120 },
];