-- TJSP — Bloco I (Língua Portuguesa) — Módulo 26: termos acessórios da oração — adjunto adnominal, adjunto adverbial, aposto e vocativo.
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 26 (Módulo 26).
delete from days where track = 'tjsp' and week = 101 and day_number = 26;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 26, 'Termos acessórios da oração: adjunto adnominal, adjunto adverbial, aposto e vocativo')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Termos acessórios e adjunto adnominal', 30, $$O QUE SÃO TERMOS ACESSÓRIOS
Termos que acrescentam informações aos demais elementos da oração: características, circunstâncias, explicações ou chamamentos. Adjunto adnominal: determina, caracteriza ou especifica um substantivo. Adjunto adverbial: indica circunstância relacionada ao verbo, ao adjetivo ou a outro advérbio. Aposto: explica, identifica, resume ou enumera outro termo. Vocativo: chama ou interpela alguém. "Acessório" não significa dispensável: muitas vezes são essenciais para a clareza e a precisão. A banca cobra a função sintática de expressões destacadas, a diferença entre adjunto adnominal e complemento nominal e o reconhecimento de aposto e vocativo.

ADJUNTO ADNOMINAL
Termo que acompanha um substantivo para determiná-lo, caracterizá-lo, especificá-lo ou indicar posse, quantidade e outras relações. Pode ser representado por artigo, adjetivo, locução adjetiva, pronome adjetivo ou numeral adjetivo. "Os três servidores experientes analisaram os documentos judiciais." — os, três e experientes acompanham "servidores"; os e judiciais acompanham "documentos"; servidores é núcleo do sujeito; documentos, núcleo do objeto direto.
Artigo: "O servidor chegou." "A decisão foi publicada." "Os candidatos foram convocados." Adjetivo: "O servidor competente foi promovido." "A decisão judicial foi publicada." "O processo administrativo foi arquivado." "A testemunha nervosa prestou depoimento." Pronome: "Meu documento desapareceu." "Aquele servidor foi convocado." "Alguns candidatos faltaram." "Todos os funcionários participaram." Compare: "Aquele servidor chegou." (aquele: adjunto adnominal) × "Aquele chegou." (aquele: núcleo do sujeito, pois substitui o substantivo). A classe da palavra não determina a função sintática: observe o emprego. Numeral: "Dois servidores foram convocados." "O candidato acertou cinco questões." "A comissão analisou três processos."
Locução adjetiva (preposição + substantivo, com valor de adjetivo): amor de mãe (materno); atitude de coragem (corajosa); problema de administração (administrativo). "O servidor do tribunal apresentou o relatório." ("do tribunal" especifica "servidor"). Posse: "O documento do funcionário desapareceu." "A casa de Maria." "O carro do diretor." "O computador do servidor." "A decisão da comissão."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Adjunto adnominal × complemento nominal', 20, $$A DIFERENÇA MAIS IMPORTANTE DO MÓDULO
Adjunto adnominal: acompanha um substantivo; determina, caracteriza ou especifica; pode indicar agente, possuidor ou autor; pode ter ou não preposição. Complemento nominal: completa o sentido de um nome; liga-se a substantivo abstrato, adjetivo ou advérbio; normalmente tem preposição; frequentemente indica alvo, paciente ou destinatário.
"A crítica do servidor foi publicada." (o servidor faz a crítica: adjunto adnominal) × "A crítica ao servidor foi publicada." (o servidor recebe a crítica: complemento nominal). "A construção do engenheiro foi elogiada." ("do engenheiro" = quem construiu: adjunto adnominal) × "A construção do prédio demorou meses." ("do prédio" = o que foi construído: complemento nominal).
Método: diante de expressão preposicionada ligada a substantivo abstrato, pergunte: quem pratica ou origina a ideia do substantivo? quem a recebe ou sofre? "A defesa do advogado foi convincente." (se o advogado defendeu alguém: adjunto adnominal) × "A defesa do réu foi convincente." (se o réu foi defendido: complemento nominal). Quando a frase isolada permitir mais de uma leitura, o contexto decide; não aplique mecanicamente a regra de agente e paciente.
Quadro: ambos acompanham substantivo; só o complemento nominal se liga a adjetivo e a advérbio; só o adjunto adnominal indica posse e agente como função típica; o complemento nominal indica paciente ou alvo; o complemento nominal geralmente tem preposição, o adjunto nem sempre. Pegadinha: nem toda expressão preposicionada depois de substantivo é complemento nominal.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Adjunto adverbial: tipos, locuções e pontuação', 30, $$O QUE É ADJUNTO ADVERBIAL
Termo que indica circunstância relacionada ao verbo, ao adjetivo ou a outro advérbio: tempo, lugar, modo, causa, finalidade, intensidade, negação, afirmação, dúvida, companhia, instrumento, meio, condição, concessão, assunto, conformidade, frequência, direção, origem, destino. "O servidor chegou cedo ao tribunal." (cedo: tempo; ao tribunal: lugar/destino).

TIPOS PRINCIPAIS
Tempo (quando?): "O servidor chegou ontem." "A audiência ocorrerá amanhã." "O candidato estudou durante a noite." "A decisão será publicada em breve." Lugar (onde? de onde? para onde?): "O funcionário trabalha no fórum." "O candidato veio de Ribeirão Preto." "O servidor dirigiu-se ao setor administrativo." "A testemunha permaneceu na sala." Modo (como?): "O servidor respondeu educadamente." "O candidato resolveu a questão com atenção." "O funcionário executou o trabalho cuidadosamente." Causa (por quê?): "O servidor faltou por doença." "O processo foi suspenso em razão da irregularidade." "O candidato tremia de nervosismo." Finalidade (para quê?): "O candidato estudou para a aprovação." "O servidor compareceu para prestar esclarecimentos." "A comissão reuniu-se com o objetivo de avaliar os recursos." Intensidade: "O servidor estava muito cansado." "A decisão foi bastante questionada." "O candidato estudou demais." Negação: "O candidato não compareceu." "O servidor jamais desrespeitou as normas." "A testemunha nunca faltou." Afirmação: "O funcionário certamente comparecerá." "O candidato realmente estudou." Dúvida: "Talvez o servidor compareça." "Provavelmente haverá convocação." Companhia: "O servidor chegou com o diretor." "A testemunha compareceu com seu advogado." Instrumento: "O funcionário assinou com uma caneta." "O servidor abriu o arquivo com o computador." Meio: "O documento foi enviado por e-mail." "O candidato chegou de ônibus." "A comunicação ocorreu por telefone." Condição: "Com autorização, o servidor poderá entrar." "Sem documentos, o candidato não será atendido." Concessão: "Apesar do cansaço, o candidato continuou estudando." "Mesmo com dificuldades, o servidor concluiu o trabalho." Assunto: "O servidor conversou sobre o processo." "A comissão discutiu a respeito da nova norma." Conformidade: "O documento foi elaborado conforme as instruções." "O servidor agiu segundo as normas."

PALAVRA OU LOCUÇÃO
Pode ser uma só palavra (advérbio) ou locução adverbial: rapidamente / com rapidez; ontem / no dia anterior; aqui / neste local; certamente / com certeza; cuidadosamente / com cuidado. "O servidor chegou ontem." e "O servidor chegou no período da manhã." são ambos adjuntos adverbiais de tempo.

POSIÇÃO E PONTUAÇÃO
"O servidor apresentou o relatório ontem." (no final, em geral sem vírgula) × "Ontem, o servidor apresentou o relatório." (deslocado). Deslocado e extenso: recomenda-se vírgula; curto: a vírgula pode ser facultativa. "Durante a sessão extraordinária realizada na manhã de segunda-feira, o juiz anunciou a decisão." A banca pode explorar a relação entre a posição do adjunto adverbial e a pontuação.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Aposto e vocativo', 25, $$APOSTO
Termo que explica, esclarece, identifica, resume, enumera ou desenvolve outro termo da oração. "Machado de Assis, grande escritor brasileiro, escreveu diversas obras."
Explicativo: explica um termo anterior; vem entre vírgulas, travessões ou parênteses ("O TJSP, Tribunal de Justiça de São Paulo, possui diversas unidades." "Maria, servidora experiente, orientou os novos funcionários." "Brasília, capital do Brasil, foi inaugurada em 1960."). Especificativo: individualiza um substantivo de sentido genérico; em geral sem vírgulas ("O escritor Machado de Assis é muito conhecido." "A cidade de São Paulo possui grande população." "O rio Amazonas é muito extenso."). Nem toda expressão iniciada por "de" é aposto especificativo: a classificação depende da relação entre os termos. Enumerativo: enumera ("O candidato estudou três disciplinas: Português, Matemática e Direito Constitucional." "A comissão avaliou três aspectos: clareza, objetividade e correção."). Resumitivo (recapitulativo): resume termos anteriores ("Livros, apostilas, provas e simulados, tudo foi organizado pelo candidato." "Juízes, servidores, advogados, todos participaram da solenidade."). Distributivo: distribui informações ("Os dois servidores foram aprovados: um no concurso do tribunal, outro no concurso bancário."). Circunstancial: acrescenta circunstância ("O servidor, ainda jovem, assumiu a responsabilidade pelo setor."). A nomenclatura de alguns tipos varia entre gramáticas: priorize reconhecer a relação explicativa, especificativa, enumerativa ou resumitiva.
Aposto × vocativo: "João, servidor do tribunal, chegou cedo." (aposto: explica quem é João) × "João, venha até aqui!" (vocativo: pessoa chamada). A vírgula aparece nas duas construções; a função é diferente.

VOCATIVO
Termo usado para chamar, invocar ou interpelar alguém; não pertence ao sujeito nem ao predicado. "Senhores candidatos, iniciem a prova." "Preciso conversar com você, Maria." "Excelência, solicito a palavra." "Não se esqueça, servidor, de assinar o documento." Pode vir no início, no meio ou no fim, sempre separado por vírgula(s).
Vocativo não é sujeito: "Pedro, entregue o documento." (vocativo: Pedro; sujeito oculto: você; predicado: entregue o documento). "Senhores candidatos, aguardem a autorização." (vocativo: Senhores candidatos; sujeito oculto: vocês).
Vocativo × aposto × sujeito: "João, venha aqui." (vocativo); "João, meu irmão, chegou." ("meu irmão": aposto); "João chegou cedo." (João: sujeito). Pergunte se o termo está sendo chamado ou se participa da estrutura sintática da oração.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Diferenças cobradas, análise completa, pegadinhas e quadro', 15, $$DIFERENÇAS QUE A BANCA COBRA
Adjunto adverbial × objeto indireto: "O servidor precisa de ajuda." (OI: completa o verbo "precisar") × "O servidor trabalha no tribunal." (adjunto adverbial de lugar). A diferença está na relação sintática, não na preposição. Adjunto adnominal × predicativo: "O servidor competente foi promovido." (adjunto adnominal) × "O servidor é competente." (predicativo do sujeito); "O candidato nervoso entrou na sala." (adjunto adnominal) × "O candidato entrou nervoso na sala." (predicativo do sujeito). Aposto × adjunto adnominal: "O escritor Machado de Assis é conhecido mundialmente." (aposto especificativo, na análise tradicional) × "O escritor famoso recebeu um prêmio." (adjunto adnominal). Vocativo × sujeito: "Servidor, assine o documento." (vocativo) × "O servidor assinou o documento." (sujeito).

ANÁLISE COMPLETA
"O experiente servidor entregou cuidadosamente os documentos ao diretor ontem." — O e experiente: adjuntos adnominais; servidor: núcleo do sujeito; entregou: verbo transitivo direto e indireto; cuidadosamente: adjunto adverbial de modo; os: adjunto adnominal; documentos: objeto direto; ao diretor: objeto indireto; ontem: adjunto adverbial de tempo.
"Excelência, o servidor João, responsável pelo setor, apresentou o relatório durante a reunião." — Excelência: vocativo; o servidor João: sujeito (João: aposto especificativo); responsável pelo setor: aposto explicativo; apresentou: VTD; o relatório: objeto direto; durante a reunião: adjunto adverbial de tempo.

DEZ PONTOS PARA NÃO ERRAR
1) Artigos, adjetivos, numerais e pronomes adjetivos podem ser adjuntos adnominais. 2) Adjunto adnominal acompanha substantivo; complemento nominal completa nome. 3) Adjunto adverbial indica circunstância e pode ser locução. 4) Expressão preposicionada pode ser objeto indireto ou adjunto adverbial, conforme a relação com o verbo. 5) Predicativo atribui característica ao sujeito ou ao objeto; adjunto adnominal integra o grupo nominal. 6) Aposto explica, especifica, enumera ou resume. 7) Vocativo é chamamento, fora do sujeito e do predicado. 8) Vocativo é sempre separado por pontuação. 9) Aposto explicativo vem entre vírgulas, travessões ou parênteses. 10) Aposto especificativo normalmente não é isolado por vírgulas.

QUADRO
Adjunto adnominal: acompanha substantivo (O servidor competente). Adjunto adverbial: indica circunstância (Trabalhou ontem). Aposto: explica ou identifica (João, meu irmão). Vocativo: chama alguém (João, venha aqui).$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Termos acessórios', 10, $$Nas questões em que há termo a classificar, ele aparece entre colchetes ou entre aspas.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Complemento nominal × adjunto adnominal, predicativo e tipos de adjunto adverbial.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: pronome como adjunto, núcleo do sujeito, origem, concessão, condição, meio, apostos, vocativo e pontuação.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Prioridades de revisão, checklist e próximo módulo', 8, $$PRIORIDADES PARA A VUNESP
1) Adjunto adnominal × complemento nominal. 2) Predicativo × adjunto adnominal. 3) Vocativo × sujeito. 4) Aposto explicativo × aposto especificativo. 5) Tipos de adjunto adverbial. 6) Aposto enumerativo e resumitivo.

CHECKLIST
Identifico adjuntos adnominais (artigo, adjetivo, numeral, pronome, locução adjetiva); diferencio adjunto adnominal e complemento nominal; identifico adjuntos adverbiais e suas circunstâncias; reconheço locuções adverbiais; identifico aposto explicativo, especificativo, enumerativo e resumitivo; diferencio aposto e vocativo; diferencio vocativo e sujeito; analiso períodos com vários termos ao mesmo tempo. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 27 — predicação verbal: verbos transitivos, intransitivos e de ligação; verbos que mudam de transitividade conforme o contexto, regência e predicação, com questões que misturam predicação verbal e análise sintática.
Marque este bloco como concluído para fechar o Módulo 26.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na oração “Os experientes servidores organizaram os processos”, o termo “experientes” exerce a função de:',
   '{"A":"Predicativo do sujeito","B":"Adjunto adverbial","C":"Adjunto adnominal","D":"Complemento nominal","E":"Aposto"}'::jsonb,
   'C', 'Caracteriza o substantivo "servidores" dentro do grupo nominal.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O servidor chegou cedo ao tribunal”, o termo “cedo” é:',
   '{"A":"Objeto direto","B":"Adjunto adverbial de tempo","C":"Adjunto adnominal","D":"Predicativo do sujeito","E":"Complemento nominal"}'::jsonb,
   'B', 'Indica quando a ação ocorreu.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na frase “Maria, funcionária do tribunal, foi promovida”, a expressão “funcionária do tribunal” é:',
   '{"A":"Vocativo","B":"Objeto direto","C":"Adjunto adverbial","D":"Aposto explicativo","E":"Complemento nominal"}'::jsonb,
   'D', 'Explica quem é Maria, entre vírgulas: aposto explicativo.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “Senhores candidatos, aguardem o início da prova”, a expressão “Senhores candidatos” é:',
   '{"A":"Sujeito simples","B":"Aposto","C":"Vocativo","D":"Objeto direto","E":"Adjunto adnominal"}'::jsonb,
   'C', 'É o chamamento dos interlocutores; o sujeito é oculto (vocês).'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é adjunto adverbial de causa.',
   '{"A":"O servidor chegou [ontem].","B":"O candidato estudou [com atenção].","C":"O funcionário faltou [por doença].","D":"O documento foi enviado [por e-mail].","E":"O servidor trabalha [no fórum]."}'::jsonb,
   'C', '"Por doença" indica o motivo da falta. A: tempo; B: modo; D: meio; E: lugar.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “Aqueles dois servidores experientes foram convocados”, as palavras “Aqueles”, “dois” e “experientes” exercem a função de:',
   '{"A":"Aposto e predicativo","B":"Adjuntos adnominais","C":"Objetos diretos","D":"Adjuntos adverbiais","E":"Complementos nominais"}'::jsonb,
   'B', 'Pronome, numeral e adjetivo acompanham o substantivo "servidores".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “O candidato resolveu a prova com tranquilidade”, a expressão “com tranquilidade” exerce a função de:',
   '{"A":"Objeto indireto","B":"Complemento nominal","C":"Adjunto adverbial de modo","D":"Aposto","E":"Adjunto adnominal"}'::jsonb,
   'C', 'Indica como a prova foi resolvida.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que há vocativo.',
   '{"A":"O servidor João chegou cedo.","B":"João, o servidor, chegou cedo.","C":"João, entregue o relatório.","D":"O relatório de João desapareceu.","E":"João foi convocado pela comissão."}'::jsonb,
   'C', 'Em C, "João" é chamado. Em B, "o servidor" é aposto; nas demais, "João" integra a oração.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “Livros, apostilas, provas e simulados, tudo foi organizado”, o termo “tudo” é:',
   '{"A":"Adjunto adnominal","B":"Aposto resumitivo","C":"Vocativo","D":"Objeto direto","E":"Predicativo do sujeito"}'::jsonb,
   'B', '"Tudo" resume os elementos enumerados.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Na frase “O documento do funcionário foi encontrado”, a expressão “do funcionário” indica posse e exerce a função de:',
   '{"A":"Complemento nominal","B":"Objeto indireto","C":"Agente da passiva","D":"Adjunto adnominal","E":"Adjunto adverbial"}'::jsonb,
   'D', 'Posse ligada ao substantivo "documento": adjunto adnominal.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é complemento nominal, e não adjunto adnominal.',
   '{"A":"A casa [de madeira] foi reformada.","B":"O carro [do diretor] foi vendido.","C":"A crítica [ao servidor] foi publicada.","D":"O documento [do candidato] desapareceu.","E":"O livro [de História] está sobre a mesa."}'::jsonb,
   'C', '"Ao servidor" é o alvo da crítica: complemento nominal. As demais indicam matéria, posse ou assunto.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O candidato entrou nervoso na sala”, o termo “nervoso” é:',
   '{"A":"Adjunto adnominal","B":"Adjunto adverbial de modo","C":"Predicativo do sujeito","D":"Objeto indireto","E":"Aposto"}'::jsonb,
   'C', 'Atribui um estado ao sujeito no momento da entrada.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “O candidato nervoso entrou na sala”, o termo “nervoso” é:',
   '{"A":"Predicativo do sujeito","B":"Adjunto adnominal","C":"Complemento nominal","D":"Objeto direto","E":"Adjunto adverbial"}'::jsonb,
   'B', 'Caracteriza diretamente o substantivo, dentro do grupo nominal.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Na oração “O servidor trabalhou durante toda a manhã”, a expressão “durante toda a manhã” é:',
   '{"A":"Objeto indireto","B":"Complemento nominal","C":"Adjunto adnominal","D":"Adjunto adverbial de tempo","E":"Aposto enumerativo"}'::jsonb,
   'D', 'Locução adverbial que indica o período em que o servidor trabalhou.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta aposto enumerativo.',
   '{"A":"Carlos, venha aqui.","B":"O servidor, muito competente, foi promovido.","C":"A comissão avaliou três aspectos: clareza, precisão e objetividade.","D":"O candidato chegou ontem.","E":"O tribunal publicou a decisão."}'::jsonb,
   'C', 'Depois dos dois-pontos, "clareza, precisão e objetividade" enumeram os aspectos.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O funcionário assinou o documento com uma caneta”, a expressão “com uma caneta” exerce a função de:',
   '{"A":"Objeto indireto","B":"Adjunto adverbial de instrumento","C":"Adjunto adnominal","D":"Complemento nominal","E":"Predicativo do objeto"}'::jsonb,
   'B', 'A caneta é o instrumento da ação.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “O servidor conversou sobre o processo com o diretor”, as expressões “sobre o processo” e “com o diretor” são, respectivamente:',
   '{"A":"Objeto direto e objeto indireto","B":"Adjunto adverbial de assunto e adjunto adverbial de companhia","C":"Complemento nominal e agente da passiva","D":"Adjunto adnominal e vocativo","E":"Predicativo e objeto direto"}'::jsonb,
   'B', 'Indicam o assunto da conversa e a companhia.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Na frase “O TJSP, Tribunal de Justiça de São Paulo, divulgou o resultado”, a expressão entre vírgulas é:',
   '{"A":"Vocativo","B":"Adjunto adverbial","C":"Aposto explicativo","D":"Objeto direto","E":"Complemento nominal"}'::jsonb,
   'C', 'Explica o que significa a sigla.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é adjunto adverbial de finalidade.',
   '{"A":"O servidor faltou [por doença].","B":"O candidato estudou [para a aprovação].","C":"O funcionário chegou [ontem].","D":"O juiz trabalha [no fórum].","E":"O servidor respondeu [com educação]."}'::jsonb,
   'B', '"Para a aprovação" indica o objetivo do estudo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a análise sintática está correta.',
   '{"A":"Em “Pedro, venha aqui”, Pedro é sujeito.","B":"Em “O servidor competente foi promovido”, competente é predicativo do sujeito.","C":"Em “O candidato estudou com afinco”, com afinco é adjunto adverbial de modo.","D":"Em “A crítica ao juiz foi publicada”, ao juiz é adjunto adnominal.","E":"Em “Tudo foi organizado: livros e provas”, livros e provas são vocativos."}'::jsonb,
   'C', 'A: Pedro é vocativo; B: adjunto adnominal; D: complemento nominal; E: aposto enumerativo.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “Meu documento desapareceu”, a palavra “Meu” exerce a função de:',
   '{"A":"Núcleo do sujeito","B":"Adjunto adnominal","C":"Adjunto adverbial","D":"Objeto direto","E":"Vocativo"}'::jsonb,
   'B', 'Pronome adjetivo que acompanha o substantivo "documento".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Aquele chegou”, a palavra “Aquele” exerce a função de:',
   '{"A":"Adjunto adnominal","B":"Núcleo do sujeito","C":"Vocativo","D":"Predicativo","E":"Aposto"}'::jsonb,
   'B', 'Substitui o substantivo: é o núcleo do sujeito.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O candidato veio de Ribeirão Preto”, a expressão “de Ribeirão Preto” é:',
   '{"A":"Objeto indireto","B":"Adjunto adverbial de lugar (origem)","C":"Complemento nominal","D":"Adjunto adnominal","E":"Aposto"}'::jsonb,
   'B', 'Indica de onde veio o candidato.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Apesar do cansaço, o candidato continuou estudando”, a expressão “Apesar do cansaço” é adjunto adverbial de:',
   '{"A":"Tempo","B":"Causa","C":"Concessão","D":"Finalidade","E":"Condição"}'::jsonb,
   'C', 'Indica uma circunstância que poderia impedir a ação, mas não impede.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “Sem documentos, o candidato não será atendido”, a expressão “Sem documentos” é adjunto adverbial de:',
   '{"A":"Concessão","B":"Condição","C":"Modo","D":"Causa","E":"Assunto"}'::jsonb,
   'B', 'Apresenta a condição para o atendimento.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “O documento foi enviado por e-mail”, a expressão “por e-mail” é:',
   '{"A":"Agente da passiva","B":"Adjunto adverbial de meio","C":"Adjunto adverbial de companhia","D":"Complemento nominal","E":"Objeto indireto"}'::jsonb,
   'B', 'Indica o meio pelo qual o documento foi enviado; não é quem pratica a ação.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “A cidade de São Paulo possui grande população”, na análise tradicional, “de São Paulo” é:',
   '{"A":"Complemento nominal","B":"Aposto especificativo","C":"Vocativo","D":"Objeto indireto","E":"Adjunto adverbial"}'::jsonb,
   'B', 'Individualiza o substantivo genérico "cidade", sem vírgulas.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “Os dois servidores foram aprovados: um no concurso do tribunal, outro no concurso bancário”, as expressões “um” e “outro” formam:',
   '{"A":"Aposto distributivo","B":"Vocativo","C":"Sujeito","D":"Objeto direto","E":"Predicativo"}'::jsonb,
   'A', 'Distribuem as informações entre os dois servidores.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “João, servidor do tribunal, chegou cedo”, a expressão “servidor do tribunal” é:',
   '{"A":"Vocativo","B":"Aposto","C":"Sujeito","D":"Predicativo","E":"Adjunto adverbial"}'::jsonb,
   'B', 'Explica quem é João: aposto explicativo.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “Pedro, entregue o documento”, o sujeito de “entregue” é:',
   '{"A":"Pedro","B":"Oculto (você)","C":"Indeterminado","D":"Inexistente","E":"Composto"}'::jsonb,
   'B', '"Pedro" é vocativo; o sujeito da forma imperativa é "você", oculto.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “O servidor trabalha no tribunal”, a expressão “no tribunal” é:',
   '{"A":"Objeto indireto","B":"Adjunto adverbial de lugar","C":"Complemento nominal","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', '"Trabalhar" não exige a preposição "em": "no tribunal" indica o lugar.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada, com adjunto adverbial extenso deslocado.',
   '{"A":"Durante a sessão extraordinária realizada na manhã de segunda-feira, o juiz anunciou a decisão.","B":"Durante a sessão extraordinária realizada na manhã de segunda-feira o juiz, anunciou a decisão.","C":"Durante, a sessão extraordinária realizada na manhã de segunda-feira o juiz anunciou a decisão.","D":"Durante a sessão extraordinária, realizada na manhã de segunda-feira o juiz anunciou a decisão.","E":"Durante a sessão extraordinária realizada na manhã de segunda-feira o juiz anunciou, a decisão."}'::jsonb,
   'A', 'O adjunto adverbial deslocado e extenso é seguido de vírgula, sem separar sujeito e verbo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
