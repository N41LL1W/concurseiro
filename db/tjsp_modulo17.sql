-- TJSP — Bloco I (Língua Portuguesa) — Módulo 17: semântica — significação das palavras e relações de sentido (reforça os Módulos 3 e 12).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 17 (Módulo 17).
delete from days where track = 'tjsp' and week = 101 and day_number = 17;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 17, 'Semântica: significação das palavras e relações de sentido (reforço)')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Semântica, sinônimos e antônimos', 25, $$POR QUE ESTE MÓDULO IMPORTA
A semântica é muito recorrente nas provas: estudo dos significados das palavras e das relações de sentido dentro de um texto. Atenção especial às questões que pedem para substituir uma palavra ou expressão por outra sem alterar o sentido: isso exige mais do que conhecer sinônimos, exige observar o contexto. Este módulo reforça os Módulos 3 e 12.

SEMÂNTICA
Área que estuda o significado das palavras, expressões e frases. Uma mesma palavra pode ter significados diferentes conforme o contexto: "O servidor abriu a janela do computador." (elemento da interface) × "O servidor abriu a janela para ventilar a sala." (abertura física). Regra: o significado de uma palavra não deve ser analisado isoladamente; o contexto é fundamental.

SINÔNIMOS
Palavras com significados iguais ou semelhantes: feliz (alegre, contente), rápido (veloz, ágil), difícil (complicado, árduo), iniciar (começar, principiar), encerrar (finalizar, concluir), importante (relevante, significativo), prudente (cauteloso, sensato), questionar (indagar, interrogar).
Perfeitos: significado praticamente idêntico em determinado uso (raros). Imperfeitos: significados próximos, mas com diferenças de intensidade, contexto ou uso. Casa/residência, medo/receio, trabalho/atividade: "A casa foi construída recentemente." / "A residência foi construída recentemente." (funciona). "Ele trabalha em casa." / "Ele trabalha em residência." (pode soar inadequado). Pegadinha: a banca apresenta uma palavra como sinônimo, mas a substituição só está correta se preservar o sentido da frase original; não basta serem parecidas no dicionário.

ANTÔNIMOS
Sentidos opostos: claro/escuro, fácil/difícil, progredir/regredir, aceitar/recusar, amplo/restrito, prudente/imprudente, temporário/permanente, abundante/escasso, explícito/implícito, flexível/rígido.
Nem toda oposição é absoluta: quente/frio (oposição de intensidade numa escala); vivo/morto (mais absoluta em certos contextos); comprar/vender (ações opostas e relacionadas à mesma negociação). A banca pode explorar a diferença entre oposição de significado e simples diferença entre palavras. Antônimo contextual: procure a oposição exata do sentido empregado ("viável" × "inviável"; o antônimo de "inviável" é "exequível", e não "inaceitável").$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Homônimos, parônimos e polissemia', 30, $$HOMÔNIMOS
Mesma pronúncia e/ou mesma grafia, com significados diferentes. Perfeitos (mesma grafia e mesma pronúncia): manga (fruta) e manga (da roupa); são (verbo ser; saudável; forma de tratamento religioso). Homófonos (mesma pronúncia, grafias diferentes): censo (recenseamento) × senso (juízo, discernimento); cela (pequeno compartimento) × sela (assento do cavalo); concerto (apresentação musical) × conserto (reparo); sessão (período de atividade) × seção (divisão, departamento) × cessão (ato de ceder). Homógrafos (mesma grafia, pronúncias diferentes): colher (utensílio) e colher (verbo); sede (vontade de beber) e sede (estabelecimento principal).
Memorização: perfeitos — mesma escrita e mesma pronúncia; homófonos — mesma pronúncia; homógrafos — mesma escrita.

PARÔNIMOS
Parecidos na escrita e na pronúncia, com significados diferentes: absolver (perdoar, inocentar) × absorver (assimilar, incorporar); ratificar (confirmar) × retificar (corrigir); eminente (ilustre, elevado) × iminente (prestes a acontecer); descrição (ato de descrever) × discrição (reserva, prudência); comprimento (extensão) × cumprimento (saudação ou execução); tráfego (circulação de veículos) × tráfico (comércio ilegal); infligir (aplicar uma pena) × infringir (desrespeitar uma regra); mandado (ordem judicial) × mandato (período de exercício de cargo); censo × senso.
Exemplos: "O diretor decidiu ratificar a decisão anterior." (confirmar) × "O diretor precisou retificar o documento." (corrigir). "O eminente professor foi homenageado." × "O risco de desabamento era iminente." "A descrição do imóvel foi detalhada." × "O funcionário agiu com discrição." A banca gosta de frases em que só uma das palavras é adequada: memorize ratificar/retificar, eminente/iminente, descrição/discrição e infringir/infligir.

POLISSEMIA
Uma palavra com vários significados relacionados entre si. Cabeça: "Ele machucou a cabeça." / "Ela é a cabeça da equipe." / "O projeto está na cabeça do diretor." Braço: "O braço está machucado." / "O braço da cadeira quebrou." / "A empresa abriu um novo braço de atuação."
Polissemia × homonímia: polissemia — uma palavra com vários sentidos relacionados; homonímia — formas iguais com significados distintos, sem relação semântica relevante (manga fruta × manga da camisa é o exemplo tradicional). Banco (assento) × banco (instituição financeira) costuma ser tratado como homonímia; já "cabeça" é polissemia clara. Dica: se os sentidos se relacionam (extensão de um sentido a outro), polissemia; se não se relacionam, homonímia.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Denotação e conotação, sentido figurado, significação contextual e ambiguidade', 30, $$DENOTAÇÃO E CONOTAÇÃO
Denotação: sentido literal, próprio e objetivo ("O menino quebrou o braço." "A porta está aberta." "O servidor entregou o documento."). Conotação: sentido figurado, simbólico ou subjetivo ("Ele é o braço direito do chefe." "A notícia abriu portas para novas oportunidades." "O servidor carregava o peso da responsabilidade."). Comparação: "Ele tem um coração saudável." × "Ele tem um bom coração."; "A pedra caiu no chão." × "A pedra no caminho dificultou o projeto."; "A luz está acesa." × "Ela trouxe luz ao debate." A conotação é muito usada em textos literários, jornalísticos, publicitários e argumentativos.

SENTIDO PRÓPRIO E FIGURADO
Próprio: significado habitual e literal. Figurado: significado diferente do literal, em geral para produzir efeito expressivo. "A criança tem mãos pequenas." (próprio) × "O funcionário deu uma mão ao colega." (figurado: ajudou). "A temperatura caiu." (próprio) × "O movimento da empresa caiu." (figurado: diminuiu).
Figuras relacionadas: metáfora (comparação implícita: "Aquele servidor é uma máquina."); metonímia (relação de proximidade: "Li Machado de Assis."); personificação ("O tempo correu."); hipérbole ("Esperei uma eternidade."); ironia (sentido contrário ao pretendido: "Que pontualidade!" dito a quem chegou muito atrasado).

SIGNIFICAÇÃO CONTEXTUAL
Uma palavra muda de significado com a frase. "Grave": "O paciente apresenta um quadro grave." (sério, preocupante); "O músico tocou uma nota grave." (baixa frequência); "O juiz adotou um tom grave." (solene, sério). "Leve": "A mochila é leve." (pouco pesada); "Ele sofreu uma lesão leve." (pequena gravidade); "Ela levou a crítica de forma leve." (sem grande preocupação).
Como resolver: 1) leia a frase completa; 2) identifique o assunto; 3) observe as palavras próximas; 4) substitua mentalmente a palavra pela alternativa; 5) verifique se o sentido original foi preservado. Nunca escolha uma alternativa só porque traz um sinônimo conhecido.

AMBIGUIDADE LEXICAL
A palavra ou expressão permite mais de uma interpretação. "O funcionário encontrou o colega com o documento." (quem estava com o documento?). "O banco estava vazio." (instituição ou assento, conforme o contexto). Intencional: em textos literários, publicitários e humorísticos, cria duplo sentido. Não intencional: em textos oficiais e administrativos, deve ser evitada, pois compromete a clareza.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Hiperônimos e hipônimos, campos semânticos, substituição de palavras e vocabulário', 30, $$HIPERÔNIMOS E HIPÓNIMOS
Hiperônimo: sentido mais amplo, que engloba outros. Hipônimo: sentido mais específico, incluído em uma categoria maior. Animal (hiperônimo): cachorro, gato, cavalo (hipônimos). Fruta: maçã, banana, laranja. Veículo: carro, ônibus, motocicleta. Móvel: mesa, cadeira, armário. Profissão: médico, advogado, professor. Documento: RG, CPF, certidão. Na prova, o texto usa uma palavra mais ampla para evitar repetições: "João comprou uma bicicleta. O veículo será utilizado diariamente." (veículo retoma bicicleta).

CAMPOS SEMÂNTICOS
Conjunto de palavras ligadas a uma mesma área de significado. Escola: professor, aluno, sala de aula, prova, caderno, aprendizagem, diretoria. Poder Judiciário: juiz, processo, sentença, tribunal, fórum, audiência, recurso. A banca pode pedir a palavra que não pertence ao campo semântico predominante do texto.

RELAÇÕES DE SENTIDO (QUADRO)
Sinonímia: sentidos semelhantes (alegre/contente). Antonímia: sentidos opostos (claro/escuro). Homonímia: mesma forma, sentidos distintos (manga/manga). Paronímia: formas semelhantes, sentidos distintos (ratificar/retificar). Polissemia: vários sentidos relacionados (cabeça). Hiperonímia: sentido mais abrangente (animal). Hiponímia: sentido mais específico (cachorro). Campo semântico: palavras de uma mesma área (juiz, sentença, fórum).

SUBSTITUIÇÃO SEM ALTERAR O SENTIDO
Formato frequente: dada uma frase, qual alternativa substitui a palavra sem prejuízo do sentido? "O atendimento foi realizado de maneira célere." — "célere" = rápida (não demorada, complexa, desorganizada ou provisória). "O servidor mostrou-se reticente diante da proposta." — "reticente" = hesitante ou reservado (não entusiasmado, indiferente, convencido ou apressado).

VOCABULÁRIO PARA AMPLIAR
Célere: rápido. Moroso: demorado, lento. Prolixo: excessivamente longo. Conciso: breve, objetivo. Ambíguo: que permite mais de uma interpretação. Inequívoco: claro, sem dúvida. Reticente: reservado, hesitante. Veemente: enérgico, intenso. Corroborar: confirmar, reforçar. Mitigar: atenuar, diminuir. Dirimir: resolver, esclarecer. Prescindir: dispensar. Imprescindível: indispensável. Árduo: difícil, trabalhoso. Efêmero: passageiro. Perene: duradouro. Eximir: isentar, desobrigar. Convergir: aproximar-se, coincidir. Divergir: discordar, diferenciar. Obstinado: persistente, teimoso.

COMO A BANCA COBRA
1) Identificar sinônimos e antônimos. 2) Significado de palavras dentro de um texto. 3) Substituição sem alteração de sentido. 4) Palavras em sentido figurado. 5) Diferença entre homônimos e parônimos. 6) Duplo sentido. 7) Relações de abrangência. 8) Efeito de sentido de uma escolha vocabular. Estratégia: com texto, não responda só pelo dicionário; volte ao trecho e observe a intenção do autor.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Sinonímia, parônimos, polissemia e sentido', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Contexto, vocabulário e relações de sentido', 10, $$Substituição sem alteração de sentido, campos semânticos e ambiguidade.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: hiperônimo, campo semântico, cela/sela, homógrafos, prescindir, eximir, prolixo, veemente, efêmero/perene, intensidade, antonímia relativa e divergir.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Resumo, checklist, plano de revisão e próximo módulo', 8, $$RESUMO ESTRATÉGICO
Sinônimos: sentidos semelhantes. Antônimos: sentidos opostos. Homônimos: mesma forma, significados distintos (homófonos: mesma pronúncia; homógrafos: mesma grafia). Parônimos: escrita e pronúncia parecidas. Polissemia: vários sentidos relacionados. Denotação: literal. Conotação: figurado. Hiperônimo: sentido amplo. Hipônimo: sentido específico. Campo semântico: mesma área de significado. Ambiguidade: mais de uma interpretação.

CHECKLIST
Diferencio sinônimos e antônimos; identifico homônimos e parônimos; diferencio polissemia e homonímia; reconheço denotação e conotação e palavras em sentido figurado; interpreto o significado pelo contexto; identifico hiperônimos, hipônimos e campos semânticos; substituo palavras sem modificar o sentido; identifico ambiguidades.

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: sinônimos, antônimos, homônimos e parônimos. Dia 2: polissemia, denotação e conotação. Dia 3: sentido contextual, ambiguidade e figuras. Dia 4: hiperônimos, hipônimos e campos semânticos. Dia 5: refazer as 20 questões e revisar os erros. Dê atenção especial à interpretação contextual, aos parônimos e à substituição de palavras. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 18 — ortografia oficial, acentuação gráfica e emprego do hífen. Observação: o edital do TJSP não lista ortografia, acentuação nem hífen entre os tópicos de Língua Portuguesa (os itens são interpretação, coesão, vocabulário, classes de palavras, concordância, regência, colocação pronominal, crase e pontuação). O módulo é útil como reforço, mas tem prioridade menor que revisão e simulados. Depois dele, o Módulo 19 fecha o Bloco I com a revisão geral e o simulado de Português.
Marque este bloco como concluído para fechar o Módulo 17.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'No trecho “A implantação do sistema trouxe maior celeridade aos procedimentos administrativos”, a palavra “celeridade” pode ser substituída, sem alteração de sentido, por:',
   '{"A":"Complexidade.","B":"Lentidão.","C":"Rapidez.","D":"Formalidade.","E":"Rigidez."}'::jsonb,
   'C', '"Celeridade" = rapidez (célere = rápido).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que as palavras constituem um par de antônimos.',
   '{"A":"Conciso e objetivo.","B":"Efêmero e passageiro.","C":"Moroso e lento.","D":"Explícito e implícito.","E":"Célere e rápido."}'::jsonb,
   'D', 'Explícito (claro, expresso) e implícito (subentendido) têm sentidos opostos. As demais são pares de sinônimos.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da palavra está correto.',
   '{"A":"O diretor decidiu retificar a decisão, confirmando-a integralmente.","B":"O risco de interrupção era eminente, pois estava prestes a ocorrer.","C":"O funcionário agiu com descrição ao tratar do assunto reservado.","D":"O documento precisava ser retificado, pois continha informações incorretas.","E":"O servidor foi absolvido pela absorção de suas responsabilidades."}'::jsonb,
   'D', '"Retificar" = corrigir. A: confirmar seria "ratificar"; B: "iminente"; C: "discrição"; E: usos trocados de absolver/absorver.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Na frase “O servidor é o braço direito da chefia”, a expressão “braço direito” foi empregada em sentido:',
   '{"A":"Denotativo, indicando uma parte do corpo.","B":"Conotativo, indicando alguém de confiança.","C":"Técnico, indicando uma função anatômica.","D":"Literal, indicando proximidade física.","E":"Ambíguo, sem possibilidade de interpretação."}'::jsonb,
   'B', 'Sentido figurado: pessoa de confiança e auxiliar importante.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um exemplo de homônimos homófonos.',
   '{"A":"Manga (fruta) e manga (roupa).","B":"Colher (utensílio) e colher (verbo).","C":"Senso e censo.","D":"Feliz e contente.","E":"Claro e escuro."}'::jsonb,
   'C', 'Senso e censo têm a mesma pronúncia e grafias diferentes. A: homônimos perfeitos; B: homógrafos; D: sinônimos; E: antônimos.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Na frase “A sede do tribunal foi transferida”, a palavra “sede” significa:',
   '{"A":"Necessidade de beber água.","B":"Vontade intensa.","C":"Estabelecimento principal.","D":"Sensação física.","E":"Desejo de alimento."}'::jsonb,
   'C', '"Sede do tribunal" = local principal de funcionamento.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que há polissemia.',
   '{"A":"O banco aprovou o empréstimo; o banco da praça estava ocupado.","B":"A cabeça do aluno doía; ele era a cabeça da equipe.","C":"O censo foi divulgado; o senso crítico foi elogiado.","D":"O conserto ficou pronto; o concerto começou.","E":"A descrição era clara; a discrição era necessária."}'::jsonb,
   'B', '"Cabeça" tem sentidos relacionados (parte do corpo e quem lidera): polissemia. A: tradicionalmente homonímia; C e D: homófonos; E: parônimos.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Na frase “A notícia abriu portas para novas oportunidades”, a expressão “abriu portas” indica:',
   '{"A":"Abertura física de portas.","B":"Entrada em um edifício.","C":"Criação de possibilidades.","D":"Fechamento de oportunidades.","E":"Restrição de acesso."}'::jsonb,
   'C', 'Sentido figurado: possibilitou, facilitou o acesso a oportunidades.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “ratificar” foi empregado corretamente.',
   '{"A":"O servidor precisou ratificar o erro de digitação.","B":"O juiz decidiu ratificar o acordo anteriormente firmado.","C":"O funcionário ratificou a informação incorreta para corrigi-la.","D":"A chefia ratificou o documento porque precisava apagar um trecho.","E":"O setor ratificou os dados para substituir os valores errados."}'::jsonb,
   'B', '"Ratificar" = confirmar. Nas demais, a ideia é de corrigir ("retificar").'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Na relação entre “veículo” e “automóvel”, é correto afirmar que:',
   '{"A":"Automóvel é hiperônimo de veículo.","B":"Veículo e automóvel são antônimos.","C":"Veículo é hiperônimo de automóvel.","D":"São palavras homônimas.","E":"São palavras parônimas."}'::jsonb,
   'C', '"Veículo" tem sentido mais amplo e engloba "automóvel" (hipônimo).'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição preserva o sentido de “O relatório apresentou dados inequívocos”.',
   '{"A":"Duvidosos.","B":"Questionáveis.","C":"Incontestáveis.","D":"Ambíguos.","E":"Incertos."}'::jsonb,
   'C', '"Inequívoco" = claro, sem dúvida; equivale a "incontestável". As demais indicam dúvida.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O tempo voou durante a reunião”, ocorre:',
   '{"A":"Emprego exclusivamente denotativo.","B":"Uso figurado, indicando que o tempo passou rapidamente.","C":"Uso técnico de vocabulário.","D":"Contradição lógica obrigatória.","E":"Emprego de antônimo."}'::jsonb,
   'B', '"Voar" é usado em sentido figurado: o tempo passou depressa.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que há parônimos.',
   '{"A":"Alto e baixo.","B":"Maçã e fruta.","C":"Mandado e mandato.","D":"Alegre e contente.","E":"Claro e evidente."}'::jsonb,
   'C', 'Mandado (ordem judicial) e mandato (período de exercício do cargo) são parecidos e têm sentidos diferentes.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Na frase “A administração procurou mitigar os efeitos da demora”, o verbo “mitigar” significa:',
   '{"A":"Intensificar.","B":"Ignorar.","C":"Atenuar.","D":"Confirmar.","E":"Prolongar."}'::jsonb,
   'C', '"Mitigar" = atenuar, diminuir.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra pertence ao campo semântico do Poder Judiciário.',
   '{"A":"Colheita.","B":"Sentença.","C":"Plantio.","D":"Safra.","E":"Irrigação."}'::jsonb,
   'B', '"Sentença" é decisão judicial. As demais pertencem ao campo da agricultura.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “A proposta foi considerada inviável”, o antônimo de “inviável”, preservando o contexto, é:',
   '{"A":"Impossível.","B":"Inadequada.","C":"Exequível.","D":"Incerta.","E":"Inaceitável."}'::jsonb,
   'C', '"Inviável" (que não pode ser realizado) opõe-se a "exequível" (que pode ser executado). "Impossível" é quase sinônimo.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Na frase “O funcionário apresentou uma postura rígida diante das solicitações”, a palavra “rígida” pode ser substituída por:',
   '{"A":"Flexível.","B":"Intransigente.","C":"Maleável.","D":"Adaptável.","E":"Compreensiva."}'::jsonb,
   'B', '"Rígida" (pouco flexível, severa) aproxima-se de "intransigente".'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que há ambiguidade.',
   '{"A":"O servidor protocolou o documento ontem.","B":"A reunião começou às nove horas.","C":"O funcionário encontrou o diretor com o relatório.","D":"O processo foi encaminhado ao setor competente.","E":"A decisão foi publicada no diário oficial."}'::jsonb,
   'C', 'Não fica claro quem estava com o relatório: o funcionário ou o diretor.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'No trecho “Embora o procedimento fosse moroso, sua conclusão foi satisfatória”, a palavra “moroso” significa:',
   '{"A":"Rápido.","B":"Demorado.","C":"Simples.","D":"Eficiente.","E":"Imediato."}'::jsonb,
   'B', '"Moroso" = lento, demorado.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Considere: “O tribunal analisou o recurso. A decisão foi publicada no dia seguinte.” A expressão “A decisão” retoma uma informação anterior por meio de uma relação de:',
   '{"A":"Oposição semântica.","B":"Sinonímia obrigatória.","C":"Referência a um elemento do contexto anterior.","D":"Homonímia.","E":"Paronímia."}'::jsonb,
   'C', '"A decisão" remete à decisão sobre o recurso mencionado antes: referência a um elemento do contexto.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta o hiperônimo das demais palavras.',
   '{"A":"Maçã.","B":"Banana.","C":"Fruta.","D":"Laranja.","E":"Uva."}'::jsonb,
   'C', '"Fruta" é a categoria mais ampla; as outras são hipônimos.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a palavra que NÃO pertence ao campo semântico do Poder Judiciário.',
   '{"A":"Audiência.","B":"Sentença.","C":"Recurso.","D":"Colheita.","E":"Tribunal."}'::jsonb,
   'D', '"Colheita" pertence ao campo da agricultura.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Complete: “O preso foi levado de volta à ________.”',
   '{"A":"sela","B":"cela","C":"sessão","D":"seção","E":"cessão"}'::jsonb,
   'B', 'Cela = pequeno compartimento; sela = assento do cavalo.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Estou com sede” e “A sede da empresa fica em São Paulo”, a palavra “sede” é exemplo de:',
   '{"A":"Homófonos.","B":"Homógrafos.","C":"Parônimos.","D":"Sinônimos.","E":"Antônimos."}'::jsonb,
   'B', 'Mesma grafia, pronúncia diferente (sê-de / sé-de) e significados distintos: homógrafos.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O servidor não pode prescindir de orientação”, “prescindir” significa:',
   '{"A":"Necessitar.","B":"Dispensar.","C":"Exigir.","D":"Ignorar.","E":"Recusar."}'::jsonb,
   'B', '"Prescindir" = dispensar; "imprescindível" = indispensável. A frase diz que o servidor não pode dispensar a orientação.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “O advogado pediu que o cliente fosse eximido da multa”, “eximido” significa:',
   '{"A":"Condenado.","B":"Isentado.","C":"Obrigado.","D":"Notificado.","E":"Punido."}'::jsonb,
   'B', '"Eximir" = isentar, desobrigar.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   '“Prolixo” é antônimo de:',
   '{"A":"Extenso.","B":"Conciso.","C":"Obscuro.","D":"Longo.","E":"Confuso."}'::jsonb,
   'B', '"Prolixo" = excessivamente longo; "conciso" = breve, objetivo.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O diretor fez um discurso veemente”, “veemente” significa:',
   '{"A":"Tímido.","B":"Enérgico.","C":"Breve.","D":"Confuso.","E":"Irônico."}'::jsonb,
   'B', '"Veemente" = enérgico, intenso.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale o par de antônimos.',
   '{"A":"Perene e duradouro.","B":"Efêmero e perene.","C":"Célere e rápido.","D":"Conciso e breve.","E":"Moroso e demorado."}'::jsonb,
   'B', 'Efêmero (passageiro) e perene (duradouro) são opostos. As demais são sinônimos.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “O servidor estava apreensivo”, a substituição de “apreensivo” por “desesperado”:',
   '{"A":"Preserva exatamente o sentido.","B":"Altera a intensidade e, portanto, o sentido.","C":"Troca o sentido pelo oposto.","D":"Elimina a ideia de preocupação.","E":"É obrigatória na norma-padrão."}'::jsonb,
   'B', 'Sinônimos imperfeitos: "desesperado" é muito mais intenso que "apreensivo".'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   '“Comprar” e “vender” são exemplos de:',
   '{"A":"Sinônimos.","B":"Antônimos, por designarem ações opostas ligadas à mesma negociação.","C":"Homônimos.","D":"Parônimos.","E":"Hiperônimos."}'::jsonb,
   'B', 'Oposição de sentido numa mesma relação (a quem compra corresponde quem vende).'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Em “As opiniões dos especialistas divergem”, o verbo “divergem” significa:',
   '{"A":"Coincidem.","B":"Discordam, diferem.","C":"Confirmam.","D":"Aproximam-se.","E":"Repetem-se."}'::jsonb,
   'B', '"Divergir" = discordar, diferenciar; o antônimo é "convergir".')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
