-- TJSP — Bloco I (Língua Portuguesa) — Módulo 35: pronomes relativos e suas funções sintáticas (Parte 5 — sintaxe aplicada e construção textual).
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 35 (Módulo 35).
delete from days where track = 'tjsp' and week = 101 and day_number = 35;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 35, 'Pronomes relativos e suas funções sintáticas: que, quem, cujo, onde, o qual e suas flexões')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceito, principais pronomes relativos, QUE e QUEM', 30, $$O QUE A BANCA COBRA
Identificação e classificação dos pronomes relativos; reconhecimento do antecedente; função sintática do relativo; emprego de que, quem, cujo, onde e o qual; regência verbal e nominal com relativos; substituição de expressões sem alterar o sentido; preposição antes do relativo. Retoma e aprofunda o Módulo 31.

O QUE SÃO
Palavras que retomam um termo anterior (antecedente) e introduzem oração subordinada adjetiva. "O servidor apresentou o documento. O documento estava incompleto." → "O servidor apresentou o documento que estava incompleto." O "que" retoma "documento", evita repetição, introduz oração adjetiva e exerce função sintática na oração que introduz. "A candidata que estudou foi aprovada." Estrutura: antecedente + pronome relativo + oração adjetiva ("O livro que comprei é interessante."; antecedente: livro; relativo: que; oração: que comprei).
Principais: que (pessoas ou coisas); quem (normalmente pessoas); o qual, a qual, os quais, as quais (variam em gênero e número); cujo, cuja, cujos, cujas (posse); onde (lugar físico, "em que"); quanto, quanta, quantos, quantas (depois de tudo, todos, tanto...); como (modo ou maneira); quando (tempo).

QUE
O mais frequente: pessoas, animais, objetos, situações, ideias. "O candidato que estudou conseguiu a aprovação." "O documento que apresentei foi aceito." "A decisão que foi publicada gerou dúvidas." "A lei que regulamenta o assunto foi atualizada." Para identificar o "que" relativo, verifique se retoma termo anterior: "O processo que foi analisado recebeu parecer favorável." (qual processo? o que foi analisado: relativo) × "Afirmou que estava preparado." (não retoma substantivo; introduz oração que completa "afirmou": conjunção integrante). Relativo: retoma antecedente e introduz oração adjetiva ("O documento que recebi chegou."); integrante: não retoma e introduz oração substantiva ("Afirmou que recebeu o documento."). "O servidor que chegou foi chamado." (relativo) × "O servidor afirmou que chegou." (integrante).

QUEM
Refere-se normalmente a pessoas; vem precedido de preposição exigida pela função sintática. "A candidata a quem entreguei o documento foi aprovada." "O servidor com quem conversei foi atencioso." "O funcionário de quem falei está de férias." "A pessoa por quem fui atendido foi muito educada." Raciocínio: "Entreguei o documento ao servidor." → "O servidor a quem entreguei o documento." (entregar exige "a"); "conversar com alguém" → "A pessoa com quem conversei".
Funções de "quem": "A pessoa que chegou saiu." (sujeito); "A pessoa a quem entreguei o documento saiu." (objeto indireto); "A pessoa de quem gosto chegou." (objeto indireto); "A pessoa com quem trabalho chegou." (adjunto adverbial de companhia). Analise o verbo e a relação com o pronome.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'O QUAL e CUJO', 30, $$O QUAL, A QUAL, OS QUAIS, AS QUAIS
Podem substituir "que" em vários contextos: "O documento que foi apresentado estava correto." / "O documento o qual foi apresentado estava correto." (mais formal; às vezes mais claro). Concordam em gênero e número com o antecedente: o processo — o qual; a decisão — a qual; os processos — os quais; as decisões — as quais. "A decisão à qual me referi foi publicada." "Os documentos aos quais fiz referência foram anexados." "As normas nas quais me baseei estavam atualizadas."
Evitam ambiguidade: "A mãe da candidata que foi aprovada compareceu." (quem foi aprovada?) → "A mãe da candidata, a qual foi aprovada, compareceu." (a referência fica clara, desde que pontuação e contexto confirmem que "a qual" retoma "candidata").

CUJO, CUJA, CUJOS, CUJAS
Um dos assuntos mais cobrados: indica posse ou pertencimento. "O candidato cujo documento foi extraviado solicitou uma segunda via." (o documento é do candidato). Concordância: com a coisa possuída, e não com o possuidor: candidato/documento → cujo documento; candidata/documento → cujo documento (mesmo com possuidor feminino); candidato/inscrição → cuja inscrição; candidatos/documentos → cujos documentos; candidatas/inscrições → cujas inscrições.
Não admite artigo depois: errado "O candidato cujo o documento foi extraviado." "A servidora cuja a função foi alterada."; certo "cujo documento", "cuja função".
Não indica só posse material: autoria, característica, vínculo ("O escritor cuja obra foi premiada." "A empresa cujos funcionários participaram do evento." "O servidor cuja competência foi reconhecida."). Pode vir com preposição, conforme a regência: "O candidato a cuja inscrição me referi foi convocado." (referi-me à inscrição) "O servidor de cujas informações necessitamos foi localizado." "A empresa em cujo estabelecimento ocorreu o fato foi notificada."
Macete: 1) localize a ideia de posse; 2) identifique o possuidor; 3) identifique o possuído; 4) faça o pronome concordar com o possuído; 5) não coloque artigo depois de "cujo".$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'ONDE, AONDE, QUANTO, COMO e QUANDO', 20, $$ONDE
Indica lugar; equivale a "em que" ou "no qual". "A cidade onde nasci é tranquila." "A sala onde ocorreu a reunião estava cheia." "O prédio onde funciona o tribunal foi reformado."
Onde × aonde: ONDE indica permanência, localização ou situação ("Onde você trabalha?"); AONDE indica movimento em direção a um lugar, com verbo que exige "a" ("Aonde você vai?" "Aonde o candidato pretende chegar?" "Não sei aonde essa estrada conduz.").
Erro comum: "onde" para qualquer situação. Inadequado: "O assunto onde conversamos foi importante." (assunto não é lugar) → "O assunto sobre o qual conversamos..." ou "a respeito do qual". Inadequado: "A situação onde o servidor se encontra é delicada." → "A situação em que o servidor se encontra é delicada." Não use "onde" como substituto universal de "em que".

QUANTO, QUANTA, QUANTOS, QUANTAS
Depois de tudo, todos, todas, tanto, tanta, tantos, tantas: "Farei tudo quanto for necessário." "Foram analisados tantos processos quantos chegaram." "Recebeu tudo quanto havia solicitado." "Tudo quanto foi apresentado será analisado." A concordância acompanha o antecedente.

COMO E QUANDO
Menos frequentes. COMO retoma modo ou maneira: "Não gostei da maneira como o processo foi conduzido." (= pela qual). QUANDO retoma tempo: "Lembro-me do dia quando fui aprovado." (uso menos recomendado); formas mais comuns e formais: "Lembro-me do dia em que fui aprovado." / "do dia no qual fui aprovado."$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Funções sintáticas do pronome relativo', 30, $$O PRONOME RELATIVO TEM FUNÇÃO SINTÁTICA
Além de ligar orações, exerce função dentro da oração subordinada: sujeito, objeto direto, objeto indireto, complemento nominal, predicativo do sujeito, adjunto adnominal, adjunto adverbial (e agente da passiva).
Sujeito: "O candidato que estudou foi aprovado." (quem estudou? o candidato). "Os servidores que participaram foram elogiados."
Objeto direto: "O documento que apresentei foi aceito." (apresentei o quê?). "O livro que comprei é interessante."
Objeto indireto: "O servidor a quem me referi foi localizado." (referi-me ao servidor). "A pessoa de quem gosto chegou." (gostar de alguém).
Complemento nominal: "A decisão a que sou favorável foi publicada." (favorável à decisão; "a que" completa o adjetivo). "O assunto em que tenho interesse será discutido." (interesse no assunto; completa o substantivo "interesse").
Predicativo do sujeito: "Não reconheço o profissional que ele se tornou." (ele se tornou profissional: "que" retoma "profissional" e é predicativo do sujeito "ele"). Menos frequente, mas pode aparecer.
Adjunto adnominal: "O candidato cuja inscrição foi cancelada apresentou recurso." (a inscrição do candidato; "cuja" é adjunto adnominal de "inscrição").
Adjunto adverbial: "A cidade onde nasci é pequena." (nasci na cidade: lugar). "O dia em que fui aprovado foi inesquecível." ("em que": tempo).
Agente da passiva: "O servidor por quem fui atendido era educado."
Quadro: sujeito — "O candidato que estudou." (quem estudou?); objeto direto — "O livro que comprei." (comprei o quê?); objeto indireto — "A pessoa de quem gosto." (gosto de quem?); complemento nominal — "A decisão a que sou favorável." (favorável a quê?); predicativo — "O profissional que ele se tornou."; adjunto adnominal — "O candidato cuja inscrição foi cancelada." (de quem é a inscrição?); adjunto adverbial — "A cidade onde nasci." (nasci onde?).$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Regência com relativos, restritivas e explicativas, reescrita e resumo', 30, $$REGÊNCIA E PRONOMES RELATIVOS
A preposição exigida pelo verbo ou nome é mantida antes do relativo. Gostar de — "A pessoa de quem gosto". Referir-se a — "O assunto a que me referi". Precisar de — "O documento de que preciso". Concordar com — "A proposta com a qual concordo". Obedecer a — "A norma a que obedeço". Confiar em — "A pessoa em quem confio". Assistir (ver) a — "O filme a que assisti". Favorável a — "A proposta a que sou favorável". Necessidade de — "O recurso de que tenho necessidade".
Erros comentados: "A lei que me referi foi publicada." → "A lei a que me referi" / "à qual me referi". "O documento que preciso foi extraviado." → "de que preciso" / "do qual preciso". "A pessoa que confio chegou." → "em quem confio".
Método: 1) isole a oração subordinada; 2) recoloque o antecedente no lugar do pronome; 3) verifique a regência do verbo ou nome; 4) mantenha a preposição. "O assunto a que me referi" → "Referi-me ao assunto": a preposição "a" é obrigatória.

RESTRITIVA E EXPLICATIVA
Restritiva: delimita o antecedente; sem vírgulas ("Os candidatos que estudaram foram aprovados."). Explicativa: acrescenta informação; entre vírgulas ("Os candidatos, que estudaram bastante, foram aprovados."). "Os servidores que participaram da reunião receberam certificados." (somente os que participaram) × "Os servidores, que participaram da reunião, receberam certificados." (todos os servidores mencionados participaram). A retirada ou inclusão de vírgulas pode alterar o sentido; a banca usa a pontuação para testar interpretação, restrição e explicação.

REESCRITA E SUBSTITUIÇÃO
"O livro que comprei" → "o livro o qual comprei"; "A cidade onde moro" → "a cidade em que moro"; "A pessoa de quem gosto" → "a pessoa da qual gosto"; "O assunto a que me referi" → "o assunto ao qual me referi"; "O candidato cuja inscrição foi cancelada" → "o candidato a quem pertence a inscrição que foi cancelada". A substituição deve respeitar preposição, concordância e sentido. "A proposta a que o servidor se referiu foi aprovada." → "A proposta à qual o servidor se referiu foi aprovada." (correta); "A proposta que o servidor se referiu..." (incorreta); "A proposta da qual o servidor se referiu..." (incorreta: referir-se a). O segredo é a regência de "referir-se a".

RESUMO
Que relativo: retoma antecedente; que integrante: não retoma, introduz oração substantiva. Quem: pessoas, com preposição. O qual: concorda com o antecedente. Cujo: posse, concorda com o possuído, sem artigo depois. Onde: lugar. Aonde: direção, com verbo que exige "a". A preposição exigida deve ser mantida antes do relativo. Restritiva: sem vírgulas; explicativa: com vírgulas.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Relativos, antecedente e função', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Concordância de cujo, regência com relativos, onde e aonde e pontuação.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Regência com relativo, predicativo, reescrita, adjunto adverbial e cujo com preposição.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: adjunto adnominal, agente da passiva, tudo quanto, explicativa, correção de regência e que integrante.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Diferencio pronome relativo de conjunção integrante; identifico o antecedente; emprego corretamente cujo e suas flexões; diferencio onde e aonde; identifico a função sintática do relativo; aplico regência verbal e nominal; reconheço adjetivas restritivas e explicativas; faço substituições preservando a correção gramatical. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
O exemplo "A pessoa a quem chamei" (com análise confusa) foi trocado por "A pessoa a quem entreguei o documento"; o exemplo de complemento nominal "O assunto sobre o qual tenho interesse" foi trocado por "O assunto em que tenho interesse" (interesse em/por).

PRÓXIMO MÓDULO
Módulo 36 — vozes verbais: ativa, passiva analítica, passiva sintética e reflexiva; transformação de frases e valores do pronome SE.
Marque este bloco como concluído para fechar o Módulo 35.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “O servidor que apresentou o documento foi chamado”, a palavra “que” é:',
   '{"A":"Conjunção integrante","B":"Pronome demonstrativo","C":"Pronome relativo","D":"Conjunção causal","E":"Advérbio"}'::jsonb,
   'C', 'Retoma o antecedente "servidor" e introduz oração adjetiva.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que “que” é conjunção integrante.',
   '{"A":"O livro que comprei chegou.","B":"A pessoa que chegou foi atendida.","C":"O servidor afirmou que estava preparado.","D":"A cidade em que moro é tranquila.","E":"O documento que recebi foi arquivado."}'::jsonb,
   'C', 'Introduz o conteúdo da afirmação e não retoma antecedente.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na expressão “a pessoa de quem gosto”, a preposição “de” ocorre porque:',
   '{"A":"O pronome quem sempre exige a preposição de.","B":"O verbo gostar exige a preposição de.","C":"O antecedente pessoa é feminino.","D":"A oração é explicativa.","E":"O pronome relativo exige artigo."}'::jsonb,
   'B', 'A preposição vem da regência do verbo: gostar de.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de “cujo” está correto.',
   '{"A":"O candidato cujo o documento foi perdido.","B":"A servidora cuja função foi alterada.","C":"O processo cujo a análise terminou.","D":"A empresa cuja os funcionários participaram.","E":"O servidor cujos a inscrição foi cancelada."}'::jsonb,
   'B', '"Cuja" concorda com "função" e não há artigo depois.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “A cidade onde nasci é pequena”, o pronome “onde” retoma:',
   '{"A":"Uma pessoa","B":"Uma ideia abstrata","C":"Um lugar","D":"Uma ação","E":"Uma qualidade"}'::jsonb,
   'C', 'O antecedente "cidade" indica lugar.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição de “onde” está adequada.',
   '{"A":"O assunto onde conversei → o assunto no qual conversei.","B":"A cidade onde moro → a cidade em que moro.","C":"A proposta onde me referi → a proposta em que me referi.","D":"A pessoa onde confio → a pessoa na qual confio.","E":"O motivo onde ocorreu → o motivo no qual ocorreu."}'::jsonb,
   'B', 'Só "cidade" indica lugar. As demais têm antecedentes que não são lugar e regências erradas.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Na frase “O documento que apresentei foi aceito”, o pronome relativo exerce a função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Objeto indireto","D":"Complemento nominal","E":"Adjunto adverbial"}'::jsonb,
   'B', 'Apresentei o quê? O documento.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O candidato que estudou foi aprovado”, o pronome relativo exerce a função de:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Sujeito","D":"Complemento nominal","E":"Adjunto adverbial"}'::jsonb,
   'C', 'Quem estudou? O candidato.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Na frase “A pessoa de quem gosto chegou”, a expressão “de quem” exerce a função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Objeto indireto","D":"Predicativo","E":"Adjunto adverbial de lugar"}'::jsonb,
   'C', 'Gostar de alguém: objeto indireto.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “A decisão a que sou favorável foi publicada”, a expressão “a que” exerce função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Complemento nominal","D":"Adjunto adverbial","E":"Predicativo do sujeito"}'::jsonb,
   'C', 'Completa o adjetivo "favorável".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância de “cujo”.',
   '{"A":"A candidata cujo inscrição foi cancelada.","B":"O candidato cuja documento foi perdido.","C":"As servidoras cujas funções foram alteradas.","D":"Os candidatos cuja documentos foram extraviados.","E":"A empresa cujos diretoria foi substituída."}'::jsonb,
   'C', '"Cujas" concorda com "funções".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A alternativa que completa corretamente a frase “O assunto ______ me referi será discutido” é:',
   '{"A":"que","B":"de que","C":"a que","D":"com que","E":"onde"}'::jsonb,
   'C', 'Referir-se a: "a que".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a frase em que o pronome relativo está corretamente empregado.',
   '{"A":"A pessoa que confio chegou.","B":"O filme que assisti foi premiado.","C":"A norma a que obedecemos foi publicada.","D":"O assunto onde me referi foi encerrado.","E":"A proposta que sou favorável foi aceita."}'::jsonb,
   'C', 'Obedecer a: "a que". As demais omitem a preposição exigida ou usam "onde" indevidamente.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Na frase “O servidor com quem trabalho foi promovido”, a expressão “com quem” exerce função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Objeto indireto","D":"Adjunto adverbial de companhia","E":"Complemento nominal"}'::jsonb,
   'D', 'Indica companhia no trabalho.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que “o qual” está corretamente empregado.',
   '{"A":"A decisão o qual foi publicada.","B":"O documento a qual foi apresentado.","C":"As normas nas quais me baseei estavam atualizadas.","D":"Os processos a qual foram analisados.","E":"A candidata os quais foi convocada."}'::jsonb,
   'C', '"Nas quais" concorda com "normas".'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O candidato cuja inscrição foi cancelada apresentou recurso”, o pronome “cuja” estabelece relação de:',
   '{"A":"Causa","B":"Consequência","C":"Posse ou pertencimento","D":"Oposição","E":"Finalidade"}'::jsonb,
   'C', 'A inscrição pertence ao candidato.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que “aonde” está empregado adequadamente.',
   '{"A":"Aonde você mora?","B":"Aonde fica o tribunal?","C":"Aonde o candidato pretende chegar?","D":"Aonde está o documento?","E":"Aonde ocorreu a reunião?"}'::jsonb,
   'C', '"Chegar a" indica movimento; nas demais, localização: "onde".'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “Tudo quanto foi solicitado será analisado”, a palavra “quanto” é:',
   '{"A":"Conjunção integrante","B":"Pronome relativo","C":"Advérbio de intensidade","D":"Pronome pessoal","E":"Conjunção adversativa"}'::jsonb,
   'B', 'Retoma "tudo".'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração adjetiva é restritiva.',
   '{"A":"Os candidatos, que estudaram, foram aprovados.","B":"Os servidores, que participaram, receberam certificados.","C":"Os processos que chegaram ontem serão analisados.","D":"A lei, que foi publicada, entrou em vigor.","E":"O tribunal, que funciona no centro, foi reformado."}'::jsonb,
   'C', 'Sem vírgulas: delimita quais processos.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'A frase “Os servidores, que participaram da reunião, receberam certificados” indica, pela pontuação, que:',
   '{"A":"Somente alguns servidores participaram.","B":"Nenhum servidor participou.","C":"Todos os servidores referidos participaram da reunião.","D":"Os certificados foram entregues antes da reunião.","E":"A reunião foi cancelada."}'::jsonb,
   'C', 'Oração explicativa: informação sobre todos os servidores mencionados.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa que completa corretamente: “A proposta ______ concordo foi aprovada.”',
   '{"A":"que","B":"de que","C":"com a qual","D":"a qual","E":"onde"}'::jsonb,
   'C', 'Concordar com: "com a qual".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Na frase “Não reconheço o profissional que ele se tornou”, o pronome relativo exerce a função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Objeto indireto","D":"Predicativo do sujeito","E":"Adjunto adnominal"}'::jsonb,
   'D', '"Ele se tornou profissional": o relativo é predicativo do sujeito "ele".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a reescrita mantém a correção gramatical e o sentido.',
   '{"A":"O documento de que preciso → o documento que preciso.","B":"A pessoa em quem confio → a pessoa que confio.","C":"O assunto a que me referi → o assunto ao qual me referi.","D":"A norma a que obedeço → a norma que obedeço.","E":"A proposta com a qual concordo → a proposta a qual concordo."}'::jsonb,
   'C', 'A preposição acompanha o pronome. Nas demais, foi omitida ou trocada.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome relativo exerce função de adjunto adverbial de tempo.',
   '{"A":"A pessoa que chegou foi atendida.","B":"O livro que comprei chegou.","C":"O dia em que fui aprovado foi inesquecível.","D":"O servidor a quem me referi chegou.","E":"A proposta que apresentei foi aceita."}'::jsonb,
   'C', '"Em que" indica o tempo da aprovação.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Considere a frase: “O servidor de cujas informações necessitamos foi localizado.” A construção está correta porque:',
   '{"A":"Cujo sempre dispensa preposição.","B":"O verbo necessitar, no sentido empregado, exige a preposição de, e cujas concorda com informações.","C":"Cujo concorda com servidor.","D":"Informações é o sujeito da oração principal.","E":"O pronome cujas é uma conjunção integrante."}'::jsonb,
   'B', 'Necessitar de + "cujas" concordando com o possuído "informações".'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O candidato cuja inscrição foi cancelada apresentou recurso”, o pronome “cuja” exerce função de:',
   '{"A":"Sujeito","B":"Objeto direto","C":"Adjunto adnominal","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'C', 'É adjunto adnominal de "inscrição" (a inscrição do candidato).'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “O servidor por quem fui atendido era educado”, a expressão “por quem” exerce função de:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Agente da passiva","D":"Sujeito","E":"Adjunto adnominal"}'::jsonb,
   'C', '"Fui atendido" está na voz passiva: "por quem" indica o agente.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Complete: “O documento ______ preciso foi extraviado.”',
   '{"A":"que","B":"de que","C":"a que","D":"com que","E":"em que"}'::jsonb,
   'B', 'Precisar de: "de que".'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Tudo quanto foi apresentado será analisado”, o pronome “quanto” retoma:',
   '{"A":"Apresentado","B":"Tudo","C":"Analisado","D":"Será","E":"Nenhum termo"}'::jsonb,
   'B', 'O antecedente é "tudo".'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “Os servidores, que participaram da reunião, receberam certificados”, a oração adjetiva é:',
   '{"A":"Restritiva","B":"Explicativa","C":"Substantiva","D":"Adverbial","E":"Coordenada"}'::jsonb,
   'B', 'Isolada por vírgulas, acrescenta informação.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'A forma correta de “A lei que me referi foi publicada” é:',
   '{"A":"A lei a que me referi foi publicada.","B":"A lei de que me referi foi publicada.","C":"A lei onde me referi foi publicada.","D":"A lei com que me referi foi publicada.","E":"A lei cujo me referi foi publicada."}'::jsonb,
   'A', 'Referir-se a: "a que" (ou "à qual").'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “A candidata cujo documento foi extraviado”, a forma “cujo” concorda com:',
   '{"A":"Candidata","B":"Documento","C":"Foi","D":"Extraviado","E":"Nenhum termo"}'::jsonb,
   'B', '"Cujo" concorda com o possuído (documento, masculino).'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “O prédio onde funciona o tribunal foi reformado”, “onde” equivale a:',
   '{"A":"No qual","B":"Do qual","C":"Cujo","D":"A qual","E":"Por quem"}'::jsonb,
   'A', 'Indica lugar: "no qual", "em que".'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “O dia em que fui aprovado foi inesquecível”, a expressão “em que” exerce função de:',
   '{"A":"Adjunto adverbial de tempo","B":"Objeto direto","C":"Sujeito","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'A', 'Indica o tempo da aprovação.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'A forma correta de reescrever “A proposta a que o servidor se referiu foi aprovada” é:',
   '{"A":"A proposta à qual o servidor se referiu foi aprovada.","B":"A proposta que o servidor se referiu foi aprovada.","C":"A proposta da qual o servidor se referiu foi aprovada.","D":"A proposta onde o servidor se referiu foi aprovada.","E":"A proposta cuja o servidor se referiu foi aprovada."}'::jsonb,
   'A', 'Referir-se a: "à qual".'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O servidor afirmou que chegou”, a palavra “que” é:',
   '{"A":"Pronome relativo","B":"Conjunção integrante","C":"Pronome interrogativo","D":"Conjunção adversativa","E":"Advérbio"}'::jsonb,
   'B', 'Não retoma antecedente; introduz oração substantiva.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “Os documentos aos quais fiz referência foram anexados”, “aos quais” retoma:',
   '{"A":"Documentos","B":"Referência","C":"Fiz","D":"Anexados","E":"Nenhum termo"}'::jsonb,
   'A', 'Concorda em gênero e número com o antecedente "documentos".')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
