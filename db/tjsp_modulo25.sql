-- TJSP — Bloco I (Língua Portuguesa) — Módulo 25: termos integrantes da oração — objeto direto, objeto indireto, complemento nominal, agente da passiva e predicativo.
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 25 (Módulo 25).
delete from days where track = 'tjsp' and week = 101 and day_number = 25;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 25, 'Termos integrantes da oração: objetos, complemento nominal, agente da passiva e predicativo')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Termos integrantes e objetos direto e indireto', 35, $$O QUE SÃO TERMOS INTEGRANTES
Termos que completam o sentido de determinados elementos da oração. Objeto direto (OD): completa verbo transitivo direto. Objeto indireto (OI): completa verbo transitivo indireto. Complemento nominal (CN): completa nome, adjetivo ou advérbio. Agente da passiva: completa verbo na voz passiva. Também veremos os predicativos do sujeito e do objeto. Comparação: "O servidor entregou o documento." (OD) × "O servidor necessita de autorização." (OI) × "O servidor tinha necessidade de autorização." (CN) × "O documento foi entregue pelo servidor." (agente da passiva).

OBJETO DIRETO
Complemento de verbo transitivo direto, normalmente sem preposição obrigatória. "A comissão analisou o recurso." (analisou o quê? o recurso). Exemplos: "O juiz proferiu a sentença." "O servidor arquivou o processo." "A testemunha confirmou os fatos." "O candidato resolveu a questão." "O funcionário recebeu o documento."
Características: completa verbo transitivo direto; em geral sem preposição obrigatória; pode ser substantivo, pronome, oração ou expressão substantivada; pode ser substituído por o, a, os, as ("O servidor entregou o documento." / "O servidor o entregou."). Pronome como OD: "Eu o encontrei." "Eu a chamei." "Nós os convocamos." "O juiz as ouviu." Nem todo oblíquo é OD: "lhe" normalmente é OI — "Entreguei-lhe o documento." (lhe: OI; o documento: OD).

OBJETO DIRETO PREPOSICIONADO
O OD normalmente não vem com preposição, mas há casos em que vem, sem virar OI. "Amo a Deus." "O funcionário respeitou a todos." "O candidato comeu do bolo." (valor partitivo: parte do todo). Situações comuns: evitar ambiguidade, pronome pessoal tônico, certos nomes próprios ou referentes humanos, valor partitivo, clareza ou ênfase. Pegadinha: não basta ver uma preposição para classificar como OI; analise a regência do verbo e a construção.

OBJETO INDIRETO
Complemento de verbo transitivo indireto, introduzido por preposição exigida pela regência. "O servidor necessita de autorização." (necessita de quê?). Exemplos: "O candidato precisa de orientação." "O servidor obedeceu às determinações." "A testemunha discordou da decisão." "O funcionário confiou no sistema." "O juiz assistiu ao julgamento."
Verbos frequentes: gostar de; precisar de; necessitar de; obedecer a; desobedecer a; assistir a (ver); discordar de; concordar com; referir-se a; acreditar em; depender de; simpatizar com. Assistir: "assistir ao julgamento" = ver (transitivo indireto) × "assistir o paciente" = prestar assistência (transitivo direto). A função depende da regência e do sentido.
OI representado por pronome: me, te, lhe, nos, vos, lhes. "O diretor entregou-lhe o relatório." (lhe: OI; o relatório: OD). "O servidor obedeceu-lhes." (lhes: OI). OD: "O juiz analisou o processo." (analisou o quê?) × OI: "O juiz precisou de auxílio." (precisou de quê?).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Complemento nominal e a diferença para o adjunto adnominal', 30, $$COMPLEMENTO NOMINAL
Termo que completa o sentido de um nome (substantivo abstrato, adjetivo ou advérbio), normalmente com preposição. "O servidor tinha necessidade de orientação." (de orientação completa "necessidade"). Exemplos: "O candidato tinha confiança no resultado." "O servidor estava consciente de sua responsabilidade." "O juiz agiu favoravelmente ao pedido." "A população tinha medo da violência." "O funcionário demonstrou respeito às normas."
Com substantivo abstrato: necessidade de atendimento; respeito às autoridades; confiança no sistema; obediência às normas; crítica ao procedimento. Com adjetivo: "O servidor estava satisfeito com o resultado." "A testemunha permaneceu favorável à proposta." "O candidato estava consciente de seus deveres." "O funcionário era contrário à decisão." Com advérbio: "O servidor agiu independentemente de autorização." "Ele mora longe do tribunal." (do tribunal completa o advérbio "longe").

COMPLEMENTO NOMINAL × ADJUNTO ADNOMINAL
O complemento nominal completa o sentido de um nome; o adjunto adnominal caracteriza, determina ou especifica um substantivo. A dificuldade surge quando ambos têm preposição e se ligam a substantivos abstratos. "O amor de mãe é especial." ("de mãe" indica quem sente o amor: adjunto adnominal) × "O amor à mãe é especial." ("à mãe" indica quem recebe o amor: complemento nominal).
Critério agente × paciente: adjunto adnominal costuma indicar agente, possuidor ou autor; complemento nominal, paciente, alvo ou destinatário. "A crítica do jornalista ao governo foi contundente." — "do jornalista": adjunto adnominal (faz a crítica); "ao governo": complemento nominal (recebe a crítica). "A construção do engenheiro foi elogiada." (agente: adjunto adnominal) × "A construção do prédio foi demorada." (o que foi construído: complemento nominal).
Quadro: o CN completa nome, pode ter preposição, liga-se a substantivo abstrato, adjetivo ou advérbio, indica paciente ou alvo; em regra, não acompanha substantivo concreto. O adjunto adnominal pode ter preposição, liga-se a substantivo (abstrato ou concreto), indica agente ou possuidor e não acompanha adjetivo nem advérbio. O critério agente × paciente é didático: considere sempre o contexto.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Agente da passiva e predicativos do sujeito e do objeto', 30, $$AGENTE DA PASSIVA
Termo que indica quem pratica a ação em uma oração na voz passiva analítica. "O documento foi assinado pelo diretor." — o documento (sujeito paciente); foi assinado (locução verbal passiva); pelo diretor (agente da passiva). Para identificar, passe para a voz ativa: "O relatório foi elaborado pelo servidor." → "O servidor elaborou o relatório." ("pelo servidor" vira sujeito; "o relatório" vira OD). Exemplos: "A sentença foi proferida pelo juiz." "O documento foi entregue pelo funcionário." "A decisão foi tomada pela comissão." "O processo foi analisado pelos servidores." "A norma foi publicada pelo tribunal."
Agente da passiva não é sujeito: em "A sentença foi publicada pelo tribunal.", o sujeito é "a sentença" (paciente). Preposição: por, pelo, pela, pelos, pelas; às vezes "de" ("O funcionário era estimado pelos colegas." "O homem era respeitado de todos." — menos comum hoje). Agente × OI: "O documento foi entregue pelo servidor." (agente da passiva) × "O documento foi entregue ao diretor." (OI, pela regência de entregar). Não confunda só porque ambos têm preposição.

PREDICATIVO
Termo que atribui característica, estado, condição ou qualidade a um elemento da oração: predicativo do sujeito ou do objeto.
Predicativo do sujeito: "O servidor permaneceu tranquilo." "A testemunha estava nervosa." "O candidato chegou cansado." "Os documentos permaneciam organizados." "O juiz considerou-se satisfeito." Não aparece só com verbo de ligação: em "O candidato chegou cansado.", "chegou" é verbo significativo e "cansado" caracteriza o sujeito.
Predicativo do objeto: "A comissão considerou o recurso improcedente." (recurso: OD; improcedente: predicativo do objeto). "O juiz considerou a decisão injusta." "A comissão julgou o candidato apto." "O servidor encontrou a sala vazia." "O diretor nomeou o funcionário responsável."
Como diferenciar: "A comissão estava satisfeita." (predicativo do sujeito) × "A comissão considerou a proposta satisfatória." (predicativo do objeto). Predicativo × objeto: "O servidor encontrou o documento." (OD, sem predicativo) × "O servidor encontrou o documento rasgado." (OD + predicativo do objeto). Predicativo × adjunto adverbial: "O servidor chegou cansado." (predicativo do sujeito: caracteriza) × "O servidor chegou rapidamente." (adjunto adverbial de modo: indica como ocorreu). Nem toda palavra depois do verbo é objeto ou adjunto adverbial.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Quadro geral, método e pegadinhas', 10, $$QUADRO
Objeto direto: completa verbo transitivo direto ("Analisou o processo."). Objeto indireto: completa verbo transitivo indireto ("Precisou de ajuda."). Complemento nominal: completa nome ("Necessidade de apoio."). Agente da passiva: quem pratica a ação passiva ("Foi feito pelo servidor."). Predicativo do sujeito: característica do sujeito ("O servidor estava cansado."). Predicativo do objeto: característica do objeto ("Considerou o servidor competente.").

MÉTODO PARA QUESTÕES
1) Identifique o verbo e se é transitivo direto, indireto, intransitivo ou de ligação. 2) Veja se a expressão completa o verbo (OD ou OI). 3) Veja se completa um nome (complemento nominal). 4) Verifique se a oração está na voz passiva (agente da passiva). 5) Verifique se atribui característica (predicativo).

DEZ PEGADINHAS
1) Preposição não significa automaticamente OI; o OD também pode ser preposicionado. 2) Complemento nominal completa nome, não verbo. 3) Adjunto adnominal ≠ complemento nominal (agente × paciente). 4) Agente da passiva não é sujeito. 5) Predicativo pode aparecer com verbo significativo. 6) Predicativo do objeto não é OD. 7) "Lhe" normalmente é OI; "o" e "a", OD. 8) O mesmo verbo pode ter regências diferentes (assistir ao filme / assistir o paciente). 9) O CN pode se ligar a adjetivo ou advérbio. 10) A análise depende do contexto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Termos integrantes', 10, $$Nas questões em que há termo a classificar, ele aparece entre colchetes.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Complemento nominal × adjunto adnominal, voz passiva e predicativos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: pronomes oblíquos, OD preposicionado, CN de advérbio, voz ativa, agente × OI, predicativos e CN × OI.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Ajustes, checklist, prioridades e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
No texto, o exemplo de complemento nominal ligado a advérbio ("relativamente próximo do setor") foi trocado por "Ele mora longe do tribunal", em que "do tribunal" completa de fato o advérbio; e foram removidas referências soltas a imagens. Nas questões, os destaques em negrito foram trocados por colchetes. Os erros entram automaticamente no caderno de erros do app.

CHECKLIST
Identifico objetos diretos e indiretos; reconheço OD preposicionado; identifico complemento nominal ligado a substantivo, adjetivo e advérbio; diferencio complemento nominal de adjunto adnominal; identifico agente da passiva; transformo voz passiva em ativa; identifico predicativo do sujeito e do objeto; diferencio predicativo de adjunto adverbial.

PRIORIDADES PARA O TJSP
1) Complemento nominal × adjunto adnominal. 2) Objeto direto × objeto indireto. 3) Agente da passiva × sujeito. 4) Predicativo do sujeito × predicativo do objeto. 5) Objeto direto preposicionado. A banca pode alterar uma palavra ou preposição para mudar a função sintática.

PRÓXIMO MÓDULO
Módulo 26 — termos acessórios da oração: adjunto adnominal, adjunto adverbial, aposto e vocativo, com atenção à diferença entre adjunto adnominal e complemento nominal.
Marque este bloco como concluído para fechar o Módulo 25.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na oração “O servidor arquivou os documentos”, o termo “os documentos” exerce a função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Objeto indireto","D":"Complemento nominal","E":"Agente da passiva"}'::jsonb,
   'B', 'Arquivou o quê? Os documentos: objeto direto.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O candidato necessita de orientação”, a expressão “de orientação” é:',
   '{"A":"Objeto direto","B":"Adjunto adnominal","C":"Objeto indireto","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'C', '"Necessitar" é transitivo indireto e exige "de": objeto indireto.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na frase “A decisão foi publicada pelo tribunal”, a expressão “pelo tribunal” é:',
   '{"A":"Sujeito","B":"Objeto indireto","C":"Complemento nominal","D":"Agente da passiva","E":"Adjunto adverbial"}'::jsonb,
   'D', 'Quem pratica a ação na voz passiva: agente da passiva.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “O servidor estava consciente de suas responsabilidades”, o termo “de suas responsabilidades” exerce a função de:',
   '{"A":"Objeto indireto","B":"Complemento nominal","C":"Objeto direto","D":"Adjunto adnominal","E":"Agente da passiva"}'::jsonb,
   'B', 'Completa o adjetivo "consciente": complemento nominal.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Na oração “A comissão considerou o pedido improcedente”, o termo “improcedente” é:',
   '{"A":"Objeto direto","B":"Predicativo do sujeito","C":"Adjunto adverbial","D":"Complemento nominal","E":"Predicativo do objeto"}'::jsonb,
   'E', 'Caracteriza o objeto direto "o pedido".'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “O candidato chegou nervoso ao local da prova”, a palavra “nervoso” é:',
   '{"A":"Objeto direto","B":"Predicativo do sujeito","C":"Objeto indireto","D":"Adjunto adnominal","E":"Complemento nominal"}'::jsonb,
   'B', 'Caracteriza o sujeito "o candidato", mesmo com verbo significativo.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é objeto direto preposicionado.',
   '{"A":"O servidor precisa [de ajuda].","B":"O funcionário obedeceu [à ordem].","C":"O juiz assistiu [ao julgamento].","D":"O candidato respeitou [a todos].","E":"O documento foi assinado [pelo diretor]."}'::jsonb,
   'D', '"Respeitar" é transitivo direto; "a todos" é OD preposicionado. A, B e C: objetos indiretos; E: agente da passiva.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Na frase “A necessidade de servidores experientes foi reconhecida”, a expressão “de servidores experientes” é:',
   '{"A":"Objeto indireto","B":"Adjunto adverbial","C":"Complemento nominal","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'C', 'Completa o substantivo abstrato "necessidade".'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “O amor de mãe é admirável”, o termo “de mãe” é classificado como:',
   '{"A":"Complemento nominal","B":"Objeto indireto","C":"Agente da passiva","D":"Adjunto adnominal","E":"Predicativo do sujeito"}'::jsonb,
   'D', '"De mãe" indica quem sente o amor (agente): adjunto adnominal.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “O amor à mãe deve ser cultivado”, a expressão “à mãe” é:',
   '{"A":"Adjunto adnominal","B":"Complemento nominal","C":"Objeto indireto","D":"Objeto direto preposicionado","E":"Agente da passiva"}'::jsonb,
   'B', '"À mãe" indica quem recebe o amor (paciente): complemento nominal.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na oração “O funcionário entregou-lhe o relatório”, o pronome “lhe” exerce a função de:',
   '{"A":"Objeto direto","B":"Sujeito","C":"Objeto indireto","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'C', '"Lhe" equivale a "a ele(a)": objeto indireto. "O relatório" é o objeto direto.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O juiz considerou a testemunha confiável”, o termo “a testemunha” é:',
   '{"A":"Sujeito","B":"Objeto indireto","C":"Predicativo do objeto","D":"Objeto direto","E":"Complemento nominal"}'::jsonb,
   'D', '"A testemunha" é objeto direto; "confiável" é seu predicativo.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é complemento nominal.',
   '{"A":"A decisão [do juiz] foi publicada.","B":"O relatório [do servidor] estava completo.","C":"A confiança [no sistema] aumentou.","D":"A casa [de madeira] foi reformada.","E":"O livro [do candidato] desapareceu."}'::jsonb,
   'C', '"No sistema" é o alvo da confiança: complemento nominal. As demais são adjuntos adnominais.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “Os documentos foram organizados pelos funcionários”, a expressão “pelos funcionários” corresponde, na voz ativa, a:',
   '{"A":"Objeto direto","B":"Sujeito","C":"Objeto indireto","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'B', 'Voz ativa: "Os funcionários organizaram os documentos."'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Na oração “O servidor permaneceu atento às orientações”, a expressão “às orientações” é:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Complemento nominal","D":"Agente da passiva","E":"Predicativo do objeto"}'::jsonb,
   'C', 'Completa o adjetivo "atento": complemento nominal.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é predicativo do sujeito.',
   '{"A":"O juiz analisou [o processo].","B":"O servidor entregou [o documento].","C":"A comissão julgou o candidato [apto].","D":"O funcionário chegou [cansado].","E":"O candidato necessita [de apoio]."}'::jsonb,
   'D', '"Cansado" caracteriza o sujeito. Em C, "apto" é predicativo do objeto.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “A crítica do servidor à decisão foi contundente”, os termos “do servidor” e “à decisão” são, respectivamente:',
   '{"A":"Complemento nominal e adjunto adnominal","B":"Adjunto adnominal e complemento nominal","C":"Dois complementos nominais","D":"Dois adjuntos adnominais","E":"Objeto indireto e objeto direto"}'::jsonb,
   'B', 'O servidor faz a crítica (agente: adjunto adnominal); a decisão a recebe (paciente: complemento nominal).'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é objeto indireto.',
   '{"A":"O servidor encontrou [o processo].","B":"A testemunha confirmou [os fatos].","C":"O funcionário discordou [da decisão].","D":"O diretor nomeou [o servidor].","E":"A comissão publicou [o resultado]."}'::jsonb,
   'C', '"Discordar" exige "de": objeto indireto. As demais são objetos diretos.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O diretor julgou inadequada a conduta do funcionário”, os termos “inadequada” e “a conduta do funcionário” são, respectivamente:',
   '{"A":"Predicativo do sujeito e objeto indireto","B":"Adjunto adverbial e sujeito","C":"Complemento nominal e objeto direto","D":"Predicativo do objeto e objeto direto","E":"Predicativo do objeto e sujeito"}'::jsonb,
   'D', 'Ordem: julgou [a conduta do funcionário: OD] [inadequada: predicativo do objeto], com o OD posposto.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa cuja análise sintática está correta.',
   '{"A":"Em “O servidor gosta de normas”, “de normas” é objeto direto.","B":"Em “A decisão foi anulada pelo juiz”, “pelo juiz” é objeto indireto.","C":"Em “O candidato estava confiante no resultado”, “no resultado” é complemento nominal.","D":"Em “O juiz considerou o recurso improcedente”, “improcedente” é objeto direto.","E":"Em “A necessidade de revisão aumentou”, “de revisão” é objeto indireto."}'::jsonb,
   'C', '"No resultado" completa o adjetivo "confiante". A: OI; B: agente da passiva; D: predicativo do objeto; E: complemento nominal.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “Eu a chamei”, o pronome “a” exerce a função de:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Sujeito","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'A', '"Chamar" é transitivo direto: "a" substitui o objeto direto.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O servidor obedeceu-lhes”, o pronome “lhes” é:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Sujeito","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', '"Obedecer" exige "a": "lhes" é objeto indireto.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Amo a Deus”, a expressão “a Deus” é:',
   '{"A":"Objeto indireto","B":"Objeto direto preposicionado","C":"Complemento nominal","D":"Agente da passiva","E":"Adjunto adverbial"}'::jsonb,
   'B', '"Amar" é transitivo direto; a preposição não muda a função.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Ele mora longe do tribunal”, a expressão “do tribunal” é:',
   '{"A":"Objeto indireto","B":"Complemento nominal","C":"Objeto direto","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', 'Completa o advérbio "longe".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O funcionário demonstrou respeito às normas”, a expressão “às normas” é:',
   '{"A":"Objeto indireto","B":"Objeto direto","C":"Complemento nominal","D":"Agente da passiva","E":"Adjunto adverbial"}'::jsonb,
   'C', 'Completa o substantivo "respeito".'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Na voz ativa, o agente da passiva de “A sentença foi proferida pelo juiz” passa a ser:',
   '{"A":"Objeto direto","B":"Sujeito","C":"Objeto indireto","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'B', '"O juiz proferiu a sentença."'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “O documento foi entregue ao diretor”, a expressão “ao diretor” é:',
   '{"A":"Agente da passiva","B":"Objeto indireto","C":"Sujeito","D":"Complemento nominal","E":"Predicativo"}'::jsonb,
   'B', '"Entregar algo a alguém": "ao diretor" é objeto indireto; o agente da passiva usaria "pelo".'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O servidor encontrou a sala vazia”, a palavra “vazia” é:',
   '{"A":"Predicativo do sujeito","B":"Predicativo do objeto","C":"Adjunto adverbial","D":"Complemento nominal","E":"Objeto direto"}'::jsonb,
   'B', 'Caracteriza o objeto direto "a sala".'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “O servidor chegou rapidamente”, a palavra “rapidamente” é:',
   '{"A":"Predicativo do sujeito","B":"Adjunto adverbial de modo","C":"Objeto direto","D":"Complemento nominal","E":"Agente da passiva"}'::jsonb,
   'B', 'Indica como ocorreu a chegada, e não uma característica do sujeito.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “O juiz considerou-se satisfeito”, a palavra “satisfeito” é:',
   '{"A":"Predicativo do sujeito","B":"Predicativo do objeto","C":"Objeto direto","D":"Complemento nominal","E":"Agente da passiva"}'::jsonb,
   'A', 'O "se" é reflexivo e o predicativo caracteriza o sujeito "o juiz".'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “A construção do prédio foi demorada”, a expressão “do prédio” é:',
   '{"A":"Adjunto adnominal","B":"Complemento nominal","C":"Objeto indireto","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', 'Indica o que foi construído (paciente): complemento nominal.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa em que “de orientação” é complemento nominal.',
   '{"A":"O candidato precisou de orientação.","B":"O candidato tinha necessidade de orientação.","C":"O candidato dependia de orientação.","D":"O candidato gostava de orientação.","E":"O candidato falou de orientação."}'::jsonb,
   'B', 'Em B completa o substantivo "necessidade". Nas demais, completa o verbo (objeto indireto).')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
