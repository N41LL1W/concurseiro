-- TJSP — Bloco I (Língua Portuguesa) — Módulo 47: revisão geral de morfologia e classes de palavras, com identificação contextual.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, a teoria foi corrigida em três pontos e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 47 (Módulo 47).
delete from days where track = 'tjsp' and week = 101 and day_number = 47;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 47, 'Revisão geral de morfologia e classes de palavras, com identificação contextual')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Morfologia × sintaxe, substantivo e adjetivo', 35, $$POR QUE ESTE MÓDULO IMPORTA
Início da etapa de revisão avançada. Integra as classes gramaticais e a sintaxe, com atenção a uma característica muito explorada pela banca: uma mesma palavra pode pertencer a classes diferentes conforme o contexto. O objetivo é identificar a classe da palavra dentro da frase, compreender sua função e evitar pegadinhas.

MORFOLOGIA
Estuda as palavras: estrutura, formação, classificação e flexões. Na análise morfológica, identifica-se a classe gramatical. As dez classes: substantivo (nomeia seres, objetos, sentimentos, ações, conceitos); adjetivo (caracteriza ou qualifica o substantivo); artigo (determina ou indetermina o substantivo); numeral (quantidade, ordem, multiplicação, fração); pronome (acompanha ou substitui o substantivo); verbo (ação, estado, fenômeno, processo); advérbio (modifica verbo, adjetivo ou outro advérbio); preposição (relações entre termos); conjunção (liga orações ou termos de mesma função); interjeição (emoções, reações, apelos).
Morfologia × sintaxe: "O servidor analisou cuidadosamente o documento." — morfologia: o (artigo), servidor (substantivo), analisou (verbo), cuidadosamente (advérbio), o (artigo), documento (substantivo). Sintaxe: "O servidor" (sujeito); "analisou cuidadosamente o documento" (predicado); "cuidadosamente" (adjunto adverbial); "o documento" (objeto direto). A classe identifica o tipo de palavra; a função identifica o papel na oração. Exemplo: "O servidor eficiente foi promovido." — eficiente: classe = adjetivo; função = adjunto adnominal.

SUBSTANTIVO
Nomeia seres, objetos, lugares, sentimentos, ações, estados e conceitos: servidor, tribunal, processo, justiça, honestidade, administração, julgamento, coragem. Classificações: comum (cidade) × próprio (Ribeirão Preto); concreto (mesa, fada) × abstrato (justiça, tristeza); simples (pedra) × composto (guarda-chuva); primitivo (pedra) × derivado (pedreiro); coletivo (biblioteca).
Substantivação: palavra de outra classe assume valor de substantivo, em geral com artigo antes. "O candidato estudou bastante." (bastante: advérbio) × "O bastante nem sempre é suficiente." (substantivado). Outros: o belo encanta; o impossível exige esforço; o amanhã é incerto; o não foi definitivo. Não classifique pela aparência: observe o funcionamento no contexto.
Substantivos abstratos derivados de verbos: decidir — decisão; julgar — julgamento; administrar — administração; construir — construção; analisar — análise; proteger — proteção; investigar — investigação. "O juiz decidiu o processo." (verbo) × "A decisão foi publicada." (substantivo).

ADJETIVO
Caracteriza, qualifica ou atribui propriedade ao substantivo: servidor dedicado, documento sigiloso, decisão judicial, procedimento administrativo, candidato preparado. Simples (eficiente, azul) e composto (político-administrativo, socioeconômico); primitivo (belo, triste, claro) e derivado (belíssimo, entristecido, esclarecido); pátrio (brasileiro, paulista, mineiro, francês, italiano). Locução adjetiva: amor de mãe — materno; água da chuva — pluvial; problema do coração — cardíaco; período da noite — noturno; conselho de pai — paterno; documento do governo — governamental. "O documento do tribunal foi publicado." ("do tribunal" caracteriza "documento").
Adjetivo ou substantivo: "O servidor responsável assinou o documento." (adjetivo) × "O responsável assinou o documento." (substantivo, nomeia a pessoa).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Artigo, numeral e pronomes', 40, $$ARTIGO
Acompanha o substantivo, determinando-o (definido: o, a, os, as) ou indeterminando-o (indefinido: um, uma, uns, umas). "O servidor apresentou o relatório." × "Um servidor apresentou um relatório." (sem especificar). Efeito de sentido: "Um candidato apresentou recurso." (sem identificação específica) × "O candidato apresentou recurso." (referência definida, já mencionada ou conhecida). A banca pode cobrar a alteração de sentido ao trocar um artigo por outro.
Artigo ou pronome: "A servidora apresentou o documento." (o: artigo) × "Aquela servidora apresentou o documento." (aquela: pronome demonstrativo) × "A que chegou primeiro foi atendida." (aqui, "a" equivale a "aquela": pronome demonstrativo, seguido do relativo "que"). A classificação depende da construção.

NUMERAL
Quantidade, ordem, multiplicação ou fração. Cardinal (dois, dez, cem), ordinal (primeiro, segundo, décimo), multiplicativo (dobro, triplo), fracionário (meio, terço, quarto). "Dois servidores foram convocados." "O primeiro candidato foi aprovado." "O setor recebeu o dobro de processos." "O candidato respondeu a um terço das questões."
Numeral × artigo indefinido: "Um candidato apresentou recurso." (artigo indefinido: apresenta um candidato sem especificá-lo) × "Apenas um candidato apresentou recurso." (numeral cardinal: destaca a quantidade). Observe se a palavra expressa efetivamente quantidade ou só introduz o substantivo de modo indefinido.

PRONOMES
Acompanham ou substituem o substantivo e estabelecem referência no texto.
Pessoais: eu, tu, ele/ela, nós, vós, eles/elas (retos); me, mim, comigo; te, ti, contigo; se, si, o, a, lhe; nos, conosco; vos, convosco; os, as, lhes (oblíquos). "Eu protocolei o documento." (reto) × "O servidor me entregou o documento." (oblíquo).
Possessivos: meu, teu, seu, nosso, vosso (e flexões). "O candidato apresentou seus documentos." "Seu" e "sua" podem gerar ambiguidade: "João informou a Pedro que seu recurso havia sido aceito."
Demonstrativos: este/esta/isto (próximo de quem fala; o que será apresentado); esse/essa/isso (próximo de quem ouve; o que já foi mencionado); aquele/aquela/aquilo (distante de ambos). No texto: "A decisão foi publicada ontem. Esse fato surpreendeu os candidatos." (anáfora). "O candidato deverá observar o seguinte: apresentar os documentos no prazo." (catáfora).
Indefinidos: alguém, ninguém, tudo, nada, algum, nenhum, vários, muitos, poucos, qualquer, certo. "Alguns candidatos foram aprovados." (acompanha o substantivo) × "Alguns chegaram atrasados." (substitui o substantivo: pronome substantivo).
Relativos: que, quem, o qual (e flexões), cujo (e flexões), onde, quanto, como, quando; retomam o antecedente e introduzem oração adjetiva. "O documento que foi apresentado está incompleto." "O servidor cujo trabalho foi elogiado recebeu uma homenagem." (cujo não admite artigo depois).
Interrogativos: quem, qual, quanto, que, em perguntas diretas ou indiretas. "Quem apresentou o recurso?" "Gostaria de saber qual documento foi protocolado."
Pronome ou artigo: "Aquele candidato foi aprovado." (pronome) × "O candidato foi aprovado." (artigo) × "Alguns candidatos foram aprovados." (pronome indefinido) × "Os candidatos foram aprovados." (artigo).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Verbo, advérbio, preposição, conjunção e interjeição', 45, $$VERBO
Ação, estado, fenômeno ou processo; indica tempo, modo, pessoa e número (estudar, analisar, decidir, permanecer, ocorrer, chover, ser, estar). Modos: indicativo (fato certo ou real: "O servidor analisou o processo."), subjuntivo (hipótese, dúvida, possibilidade, desejo: "Talvez o servidor analise o processo."), imperativo (ordem, pedido, conselho: "Analise o processo."). Tempos do indicativo: presente (estudo), pretérito perfeito (estudei), imperfeito (estudava), mais-que-perfeito (estudara), futuro do presente (estudarei), futuro do pretérito (estudaria). Subjuntivo: presente (que eu estude), imperfeito (se eu estudasse), futuro (quando eu estudar).
Locução verbal: auxiliar + principal (está estudando, havia apresentado, poderá comparecer, deve revisar, tinha sido convocado); o auxiliar transmite tempo, modo, aspecto ou voz; o principal concentra o significado. Formas nominais: infinitivo (estudar), gerúndio (estudando), particípio (estudado). Verbo × substantivo: "O candidato estudou durante a manhã." (verbo) × "O estudo exige dedicação." (substantivo).

ADVÉRBIO
Modifica verbo, adjetivo ou outro advérbio. "O servidor trabalhou cuidadosamente." (verbo) "O documento estava muito incompleto." (adjetivo) "O candidato chegou bastante cedo." (advérbio). Circunstâncias: tempo (hoje, ontem, amanhã, cedo); lugar (aqui, ali, lá, perto); modo (bem, mal, cuidadosamente); intensidade (muito, pouco, bastante); negação (não, nunca, jamais); afirmação (sim, certamente, realmente); dúvida (talvez, possivelmente, provavelmente). Locução adverbial: à noite, de repente, com atenção, às pressas, em breve, de modo cuidadoso ("respondeu cuidadosamente" × "respondeu com cuidado").
A palavra bastante: "O candidato estudou bastante." (advérbio: modifica o verbo; invariável). "Havia bastante tempo para revisar." (pronome indefinido, acompanha o substantivo; no plural, concorda: "Havia bastantes candidatos."). Como advérbio, "bastante" não varia: "Os candidatos estavam bastante confiantes." Observe se acompanha substantivo, modifica verbo ou intensifica adjetivo.
A palavra meio: "O candidato estava meio nervoso." (advérbio de intensidade, invariável); "durante meia hora" (numeral fracionário, concorda com "hora"); "O meio utilizado foi adequado." (substantivo).

PREPOSIÇÃO
Liga palavras e estabelece relações de sentido: a, ante, após, até, com, contra, de, desde, em, entre, para, perante, por, sem, sob, sobre, trás. Relações: de — posse (documento de João); com — modo (escreveu com atenção); para — finalidade; em — lugar; por — causa ou meio; sem — ausência. Preposição × conjunção: "O servidor saiu após a reunião." (preposição: relaciona termos) × "O servidor saiu depois que a reunião terminou." (locução conjuntiva temporal: introduz oração).

CONJUNÇÃO
Liga orações ou palavras de mesma função e estabelece relações de sentido. Coordenativas: aditivas (e, nem), adversativas (mas, porém, contudo, entretanto), alternativas (ou, ora... ora, quer... quer), conclusivas (logo, portanto, por isso, assim), explicativas (porque, que, pois). Subordinativas: causais (porque, como, visto que, já que), comparativas (como, assim como, tal qual), concessivas (embora, ainda que, mesmo que), condicionais (se, caso, desde que), conformativas (conforme, segundo, como), consecutivas (tão... que, tanto... que), finais (para que, a fim de que), temporais (quando, enquanto, assim que), proporcionais (à medida que, à proporção que).
Mesma palavra, valores diferentes (como): "Como estava atrasado, o candidato correu." (causal); "O candidato agiu como o regulamento determinava." (conformativa); "O candidato trabalha como servidor." (preposição, com valor de função ou condição, conforme a análise).

INTERJEIÇÃO
Emoções, reações, apelos e manifestações espontâneas: ah, oh, nossa, ufa, cuidado, socorro, parabéns. "Ufa! Finalmente terminei a prova." (alívio) "Cuidado! O documento está incompleto." (advertência). A classificação depende do emprego na frase.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Palavras que mudam de classe, método e resumo', 30, $$PALAVRAS QUE MUDAM DE CLASSE
A banca pode apresentar a mesma palavra em duas frases e perguntar se pertence à mesma classe. Exemplos: muito — "Estudou muito." (advérbio) × "Muitos candidatos chegaram." (pronome indefinido); meio — "Ficou meio nervoso." (advérbio) × "Bebeu meio copo." (numeral); bastante — "Trabalhou bastante." (advérbio) × "Havia bastante tempo." (pronome indefinido); certo — "O candidato estava certo." (adjetivo) × "Certo candidato faltou." (pronome indefinido); melhor — "O candidato estudou melhor." (advérbio) × "O melhor foi aprovado." (substantivo); claro — "O texto está claro." (adjetivo) × "Claro!" (expressão afirmativa, usada como interjeição); próprio — "Ele elaborou o próprio texto." (adjetivo/pronome determinativo) × "O próprio foi identificado." (substantivado, conforme o contexto); só — "O servidor estava só." (adjetivo) × "Só o servidor compareceu." (advérbio).
Só: "O servidor estava só." (sozinho: adjetivo, varia: "Os servidores estavam sós.") × "Só o servidor compareceu." (somente: advérbio, invariável). Certo: "Certo candidato apresentou recurso." (pronome indefinido) × "O candidato estava certo." (adjetivo: correto) × "O candidato acertou a questão." (verbo acertar).

COMO RESOLVER QUESTÕES DE CLASSE GRAMATICAL
1) Localize a palavra destacada (não analise a frase de modo genérico). 2) Observe o que ela acompanha ou modifica: acompanha substantivo? (artigo, pronome, numeral ou adjetivo); modifica verbo? (advérbio); liga termos? (preposição); liga orações? (conjunção). 3) Verifique a possibilidade de flexão (gênero e número; pessoa, número, tempo e modo; invariável). 4) Analise o significado no contexto: a palavra pode mudar de classe conforme o emprego. 5) Não confunda classe gramatical com função sintática.

RESUMO
Morfologia × sintaxe: classe × função. Substantivo × adjetivo: nomeia × caracteriza. Artigo × pronome: determina o substantivo × estabelece referência ou substituição. Numeral × artigo indefinido: quantidade × apresentação não específica. Advérbio × adjetivo: modifica verbo/adjetivo/advérbio × caracteriza substantivo. Preposição × conjunção: relaciona termos × conecta orações ou termos equivalentes. Pronome relativo × conjunção integrante: retoma antecedente × introduz oração substantiva sem retomar. Só advérbio × só adjetivo: somente × sozinho. Meio advérbio × meio numeral: um pouco × metade. Bastante advérbio × bastante pronome: modifica verbo/adjetivo/advérbio × acompanha substantivo.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classes gramaticais', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Preposição × conjunção, pronomes, locução adverbial e numeral com valor adverbial.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Como causal, artigo indefinido, relativo e classificação combinada.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: classe × função, só, meio, bastante, certo, melhor, após, cujo e interjeição.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Diferencio morfologia e sintaxe; identifico a classe de uma palavra no contexto; diferencio substantivo e adjetivo, artigo e pronome, numeral e artigo indefinido, advérbio e adjetivo, preposição e conjunção, pronome relativo e conjunção integrante; reconheço o valor de só, meio, bastante, certo e como. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Seção do advérbio "bastante": o exemplo "bastantes confiantes" (apresentado como adjetivo) foi retirado, porque, antes de adjetivo, "bastante" é advérbio e não varia (coerente com o Módulo 19); ficou "Havia bastantes candidatos" como exemplo de pronome indefinido variável. Em "A que chegou primeiro foi atendida", o "a" foi tratado como pronome demonstrativo (= aquela), e não como artigo. Na tabela de palavras que mudam de classe, a linha de "certo" foi corrigida para adjetivo × pronome indefinido (a forma verbal "acertou" ficou em exemplo à parte). O gabarito das 25 questões foi conferido.

PRÓXIMO MÓDULO
Módulo 48 — revisão geral de sintaxe, funções sintáticas e análise de períodos: sujeito, predicado, objetos, complementos, adjuntos, predicativos, aposto, vocativo, período simples e composto e relações entre as orações.
Marque este bloco como concluído para fechar o Módulo 47.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “O servidor apresentou cuidadosamente os documentos”, a palavra “cuidadosamente” pertence à classe dos:',
   '{"A":"Substantivos.","B":"Adjetivos.","C":"Advérbios.","D":"Pronomes.","E":"Conectivos."}'::jsonb,
   'C', 'Modifica o verbo "apresentou".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O belo deve ser valorizado”, a palavra “belo” está empregada como:',
   '{"A":"Verbo.","B":"Substantivo.","C":"Advérbio.","D":"Preposição.","E":"Conjunção."}'::jsonb,
   'B', 'Substantivação: precedida de artigo, funciona como núcleo do sujeito.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é um pronome indefinido.',
   '{"A":"O candidato chegou cedo.","B":"Alguns servidores foram convocados.","C":"O servidor analisou o processo.","D":"A decisão foi publicada.","E":"A prova estava difícil."}'::jsonb,
   'B', '"Alguns" refere-se de modo impreciso aos servidores.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “O candidato estava meio preocupado”, a palavra “meio” é:',
   '{"A":"Numeral fracionário.","B":"Substantivo.","C":"Adjetivo.","D":"Advérbio de intensidade.","E":"Pronome demonstrativo."}'::jsonb,
   'D', 'Intensifica o adjetivo "preocupado" e é invariável.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Na frase “O candidato estudou bastante”, “bastante” é:',
   '{"A":"Advérbio.","B":"Substantivo.","C":"Artigo.","D":"Preposição.","E":"Pronome relativo."}'::jsonb,
   'A', 'Modifica o verbo "estudou".'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é um numeral cardinal.',
   '{"A":"O primeiro candidato foi chamado.","B":"O candidato recebeu o dobro.","C":"Apenas um candidato apresentou recurso.","D":"O terço foi dividido.","E":"O triplo foi registrado."}'::jsonb,
   'C', '"Um" expressa quantidade. As demais são ordinal, multiplicativo e fracionário.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Na frase “O documento que foi protocolado está incompleto”, “que” é:',
   '{"A":"Conjunção integrante.","B":"Pronome relativo.","C":"Artigo definido.","D":"Preposição.","E":"Advérbio."}'::jsonb,
   'B', 'Retoma "documento" e introduz oração adjetiva.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O servidor trabalha como escrevente”, “como” expressa:',
   '{"A":"Causa.","B":"Comparação obrigatória.","C":"Função ou condição.","D":"Tempo.","E":"Conclusão."}'::jsonb,
   'C', 'Indica a função exercida (escrevente).'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a frase em que “só” é advérbio.',
   '{"A":"O servidor ficou só na sala.","B":"A candidata estava só.","C":"Só o diretor assinou o documento.","D":"Os servidores estavam sós.","E":"A servidora permaneceu só."}'::jsonb,
   'C', '"Só" = somente (advérbio, invariável). Nas demais, = sozinho (adjetivo).'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Na frase “A decisão judicial foi publicada”, “judicial” é:',
   '{"A":"Substantivo.","B":"Advérbio.","C":"Adjetivo.","D":"Pronome.","E":"Verbo."}'::jsonb,
   'C', 'Caracteriza o substantivo "decisão".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é uma preposição.',
   '{"A":"O servidor saiu quando terminou o expediente.","B":"O servidor saiu após a reunião.","C":"O servidor saiu porque estava atrasado.","D":"O servidor saiu, mas retornou.","E":"O servidor saiu embora estivesse chovendo."}'::jsonb,
   'B', '"Após" liga termos. As demais são conjunções.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “Embora estivesse cansado, o candidato continuou estudando”, “embora” é:',
   '{"A":"Conjunção subordinativa concessiva.","B":"Conjunção coordenativa conclusiva.","C":"Preposição essencial.","D":"Pronome relativo.","E":"Advérbio de modo."}'::jsonb,
   'A', 'Introduz oração subordinada concessiva.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Na frase “A servidora apresentou seus documentos”, “seus” é:',
   '{"A":"Artigo definido.","B":"Pronome possessivo.","C":"Pronome relativo.","D":"Numeral cardinal.","E":"Advérbio."}'::jsonb,
   'B', 'Indica posse.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é substantivo.',
   '{"A":"O candidato estudou muito.","B":"O estudo exige disciplina.","C":"O servidor trabalhou bem.","D":"O documento estava incompleto.","E":"O candidato chegou cedo."}'::jsonb,
   'B', '"Estudo" é o núcleo do sujeito.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em “Aquela decisão surpreendeu os candidatos”, “aquela” é:',
   '{"A":"Artigo.","B":"Pronome demonstrativo.","C":"Pronome relativo.","D":"Numeral ordinal.","E":"Conjunção."}'::jsonb,
   'B', 'Acompanha "decisão" e indica distanciamento.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Na frase “O servidor respondeu com atenção”, “com atenção” equivale a:',
   '{"A":"Uma locução adjetiva.","B":"Uma locução adverbial de modo.","C":"Uma oração subordinada.","D":"Um substantivo composto.","E":"Um pronome indefinido."}'::jsonb,
   'B', 'Equivale a "atentamente".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é adjetivo.',
   '{"A":"O responsável assinou o documento.","B":"O candidato respondeu corretamente.","C":"O documento sigiloso foi arquivado.","D":"O servidor chegou ontem.","E":"O processo tramita aqui."}'::jsonb,
   'C', '"Sigiloso" caracteriza "documento".'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “Ninguém compareceu à audiência”, “ninguém” é:',
   '{"A":"Pronome indefinido.","B":"Pronome pessoal.","C":"Artigo indefinido.","D":"Numeral.","E":"Advérbio."}'::jsonb,
   'A', 'Refere-se a pessoa de modo impreciso.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Na frase “O candidato chegou primeiro”, “primeiro” é:',
   '{"A":"Artigo.","B":"Numeral ordinal empregado com valor adverbial.","C":"Pronome possessivo.","D":"Preposição.","E":"Conjunção adversativa."}'::jsonb,
   'B', 'Indica ordem e modifica o verbo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “O servidor estava bastante satisfeito”, “bastante” é:',
   '{"A":"Pronome indefinido.","B":"Advérbio de intensidade.","C":"Adjetivo.","D":"Numeral.","E":"Substantivo."}'::jsonb,
   'B', 'Intensifica o adjetivo "satisfeito".'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “como” funciona como conjunção causal.',
   '{"A":"Trabalha como servidor.","B":"Como estava atrasado, correu.","C":"Agiu como o regulamento determina.","D":"É tão eficiente como o colega.","E":"Foi contratado como assistente."}'::jsonb,
   'B', 'Equivale a "porque estava atrasado".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Na frase “O candidato apresentou um recurso”, “um” pode ser classificado, no contexto mais neutro, como:',
   '{"A":"Artigo indefinido.","B":"Pronome relativo.","C":"Numeral ordinal.","D":"Advérbio.","E":"Preposição."}'::jsonb,
   'A', 'Introduz o substantivo sem especificá-lo.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada é pronome relativo.',
   '{"A":"Que o candidato seja aprovado é possível.","B":"O candidato que estudou foi aprovado.","C":"Espero que ele compareça.","D":"Disse que estava cansado.","E":"É necessário que todos estudem."}'::jsonb,
   'B', 'Retoma "candidato". Nas demais, "que" é conjunção integrante.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “O servidor permaneceu tranquilo durante a audiência”, “tranquilo” exerce classe gramatical de:',
   '{"A":"Substantivo.","B":"Adjetivo.","C":"Advérbio.","D":"Preposição.","E":"Conjunção."}'::jsonb,
   'B', 'Caracteriza o sujeito (predicativo).'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras destacadas estão corretamente classificadas.',
   '{"A":"Muito (advérbio) em “muito estudo”; meio (numeral) em “meio cansado”.","B":"Só (advérbio) em “só o diretor veio”; bastante (advérbio) em “trabalhou bastante”.","C":"Aquela (artigo) em “aquela decisão”; que (conjunção) em “o livro que li”.","D":"Um (numeral) em “um candidato chegou”; cedo (adjetivo) em “chegou cedo”.","E":"Como (preposição) em “como estava cansado, saiu”; ninguém (advérbio) em “ninguém veio”."}'::jsonb,
   'B', 'Só = somente (advérbio) e "bastante" modificando o verbo (advérbio).'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O servidor eficiente foi promovido”, “eficiente” é, quanto à classe e à função, respectivamente:',
   '{"A":"Adjetivo e adjunto adnominal.","B":"Advérbio e adjunto adverbial.","C":"Substantivo e sujeito.","D":"Adjetivo e predicativo.","E":"Pronome e aposto."}'::jsonb,
   'A', 'Classe: adjetivo; função: adjunto adnominal de "servidor".'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “O responsável assinou o documento”, “responsável” é:',
   '{"A":"Adjetivo.","B":"Substantivo.","C":"Advérbio.","D":"Preposição.","E":"Verbo."}'::jsonb,
   'B', 'Nomeia a pessoa: núcleo do sujeito.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “Havia bastante tempo para revisar”, “bastante” é:',
   '{"A":"Advérbio.","B":"Pronome indefinido.","C":"Adjetivo.","D":"Numeral.","E":"Conjunção."}'::jsonb,
   'B', 'Acompanha o substantivo "tempo" (quantidade).'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Bebeu meio copo”, “meio” é:',
   '{"A":"Advérbio.","B":"Numeral fracionário.","C":"Substantivo.","D":"Adjetivo.","E":"Pronome."}'::jsonb,
   'B', 'Indica metade do copo.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “Só o servidor compareceu”, “só” é:',
   '{"A":"Adjetivo.","B":"Advérbio.","C":"Substantivo.","D":"Pronome.","E":"Preposição."}'::jsonb,
   'B', 'Significa "somente" e é invariável.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “O servidor estava só”, “só” é:',
   '{"A":"Advérbio.","B":"Adjetivo.","C":"Substantivo.","D":"Conjunção.","E":"Interjeição."}'::jsonb,
   'B', 'Significa "sozinho" e varia (sós).'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “Certo candidato faltou”, “certo” é:',
   '{"A":"Adjetivo.","B":"Pronome indefinido.","C":"Verbo.","D":"Advérbio.","E":"Numeral."}'::jsonb,
   'B', 'Indica um candidato não especificado.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “O melhor foi aprovado”, “melhor” é:',
   '{"A":"Advérbio.","B":"Substantivo.","C":"Verbo.","D":"Preposição.","E":"Conjunção."}'::jsonb,
   'B', 'Substantivado, com artigo antes.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “O servidor saiu após a reunião”, “após” é:',
   '{"A":"Conjunção.","B":"Preposição.","C":"Advérbio de modo.","D":"Pronome.","E":"Interjeição."}'::jsonb,
   'B', 'Liga termos ("saiu" e "reunião").'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “O servidor cujo trabalho foi elogiado recebeu uma homenagem”, “cujo” é:',
   '{"A":"Pronome relativo, que indica posse.","B":"Pronome demonstrativo.","C":"Artigo definido.","D":"Conjunção integrante.","E":"Advérbio."}'::jsonb,
   'A', 'Relativo de posse (o trabalho do servidor).'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “Ufa! Finalmente terminei a prova”, “Ufa” é:',
   '{"A":"Interjeição.","B":"Advérbio.","C":"Substantivo.","D":"Pronome.","E":"Conjunção."}'::jsonb,
   'A', 'Expressa alívio.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O servidor trabalha à noite”, “à noite” é:',
   '{"A":"Locução adverbial de tempo.","B":"Locução adjetiva.","C":"Substantivo composto.","D":"Pronome.","E":"Oração subordinada."}'::jsonb,
   'A', 'Indica o tempo em que o servidor trabalha.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
