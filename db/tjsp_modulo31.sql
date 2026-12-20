-- TJSP — Bloco I (Língua Portuguesa) — Módulo 31: orações subordinadas adjetivas — restritivas, explicativas, pronomes relativos e efeitos da pontuação.
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 31 (Módulo 31).
delete from days where track = 'tjsp' and week = 101 and day_number = 31;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 31, 'Orações subordinadas adjetivas: restritivas, explicativas, pronomes relativos e efeitos da pontuação')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceito, restritivas × explicativas e o efeito da vírgula', 30, $$POR QUE ESTE MÓDULO IMPORTA
A banca explora a diferença entre orações adjetivas restritivas e explicativas, o emprego dos pronomes relativos e as mudanças de sentido provocadas pelas vírgulas. Questões misturam sintaxe, pontuação, interpretação e reescrita.

O QUE SÃO
Orações subordinadas que exercem função semelhante à do adjetivo: caracterizam, explicam ou delimitam um substantivo ou pronome da principal; em geral introduzidas por pronome relativo. "O servidor dedicado recebeu elogios." → "O servidor que se dedica ao trabalho recebeu elogios." (principal: O servidor recebeu elogios; adjetiva: que se dedica ao trabalho; termo caracterizado: servidor). "Os documentos que estavam incompletos foram devolvidos." (a oração caracteriza e delimita quais documentos foram devolvidos).

RESTRITIVA
Delimita, restringe ou especifica o antecedente: informa de quais elementos se fala, separando-os de outros sem aquela característica. Não é separada por vírgulas. "Os candidatos que estudaram foram aprovados." (apenas os que estudaram; a oração restringe o grupo). "Os processos que apresentavam irregularidades foram encaminhados à corregedoria." (não significa que todos apresentavam irregularidades). A ausência de vírgulas participa da construção do sentido restritivo.

EXPLICATIVA
Acrescenta informação sobre termo já identificado, sem selecionar um subgrupo; é isolada por vírgulas. "Os candidatos, que estudaram bastante, foram aprovados." (o grupo já está identificado; a oração é informação adicional). "O Tribunal de Justiça de São Paulo, que possui diversas unidades judiciais, realiza concursos públicos."
Restritiva: sem vírgulas; delimita o antecedente; seleciona um grupo ou elemento. Explicativa: isolada por vírgulas; acrescenta explicação; apresenta informação complementar.

A VÍRGULA MUDA O SENTIDO
"Os servidores que chegaram atrasados foram advertidos." (somente os que chegaram atrasados foram advertidos) × "Os servidores, que chegaram atrasados, foram advertidos." (os servidores mencionados chegaram atrasados e foram advertidos). A banca pode apresentar duas frases quase idênticas e perguntar se a retirada ou a inclusão das vírgulas preserva o sentido; não preserva: a oração deixa de selecionar o referente e passa a ser informação adicional sobre ele.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Pronomes relativos: que, quem, o qual, cujo, onde, quanto', 35, $$PRONOMES RELATIVOS
Principais: que; quem; o qual, a qual, os quais, as quais; cujo, cuja, cujos, cujas; onde; quanto, quanta, quantos, quantas. Retomam um termo anterior (o antecedente). "O servidor que protocolou o documento recebeu o comprovante." (antecedente: servidor; pronome: que; oração: que protocolou o documento).
QUE: o mais frequente; retoma pessoas, animais, objetos, ideias. "O candidato que chegou primeiro entrou na sala." "O documento que foi apresentado estava incompleto." "A decisão que foi publicada será analisada." Em muitos casos pode ser substituído por o qual, a qual, os quais, as quais, conforme gênero e número do antecedente.
QUEM: retoma pessoas, em geral precedido de preposição. "O servidor a quem entreguei os documentos foi atencioso." "A pessoa com quem conversei era a responsável pelo setor." "O candidato por quem fui atendido prestou informações." A preposição depende da regência do termo na oração subordinada.
O QUAL, A QUAL, OS QUAIS, AS QUAIS: podem substituir "que", úteis para evitar ambiguidade. "O diretor conversou com o servidor, o qual apresentou os documentos." "A decisão sobre a qual conversamos foi publicada." Concordam em gênero e número com o antecedente.
CUJO: relação de posse ("do qual", "da qual"...). "O servidor cujo relatório foi aprovado recebeu elogios." (o relatório do servidor). Concorda com o elemento possuído, que vem depois ("a servidora cuja documentação...", "os candidatos cujos pedidos...", "as candidatas cujas inscrições..."). Nunca se usa artigo depois de "cujo": errado "cujo o relatório"; certo "cujo relatório".
ONDE: indica lugar; equivale a "em que" ou "no qual". "A cidade onde moro é tranquila." "O prédio onde funciona o fórum passou por reformas." Na norma-padrão, o antecedente deve indicar lugar: evite "A situação onde ocorreu o problema" e prefira "A situação em que ocorreu o problema".
ONDE × AONDE: onde indica localização ou permanência; aonde indica movimento em direção a um lugar, com verbo que exige "a". "Onde você trabalha?" "Aonde você pretende chegar?" "Aonde o candidato se dirigiu?"
QUANTO: depois de tudo, todo, tanta, tantos. "Ele fez tudo quanto foi solicitado." "Aproveitou tantos recursos quantos estavam disponíveis." Menos frequente em prova.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Função sintática do relativo, "que" relativo × integrante e preposição', 35, $$FUNÇÃO SINTÁTICA DO PRONOME RELATIVO
O pronome relativo conecta orações e exerce função sintática dentro da oração subordinada. Sujeito: "O candidato que estudou foi aprovado." Objeto direto: "O documento que entreguei estava correto." (entreguei o quê?). Objeto indireto: "O assunto de que gosto é Português." ("de que" = do assunto; gostar de). Complemento nominal: "O assunto de que tenho necessidade foi discutido." ("de que" completa o nome "necessidade") — compare: "O assunto de que gosto." (OI de "gosto") × "O assunto de que tenho necessidade." (CN de "necessidade"). Adjunto adverbial: "A cidade onde nasci é pequena." (onde: adjunto adverbial de lugar). Agente da passiva: "O servidor por quem fui atendido era educado." ("por quem": agente da passiva).

QUE RELATIVO × QUE INTEGRANTE
Pronome relativo: retoma antecedente e exerce função na oração que introduz; introduz oração adjetiva; em muitos casos pode ser substituído por "o qual". "O documento que foi protocolado está correto." (que: sujeito de "foi protocolado"). Conjunção integrante: introduz oração substantiva; não retoma antecedente; não exerce função sintática; não pode ser substituída por "o qual". "O servidor afirmou que o documento estava correto." (oração substantiva objetiva direta). Três perguntas: há termo anterior que o "que" retoma? o "que" exerce função na oração que introduz? é possível trocar por "o qual"? Compare: "O servidor que apresentou o relatório foi elogiado." (relativo) × "O servidor afirmou que apresentou o relatório." (integrante; sujeito de "apresentou" oculto: o servidor).

PREPOSIÇÃO ANTES DO RELATIVO
A preposição vem da regência do verbo ou do nome da oração subordinada, não do pronome. "O assunto de que falei foi importante." (falar de). "O cargo a que aspirei foi conquistado." (aspirar a, no sentido de desejar). "A proposta com a qual concordei foi aprovada." (concordar com). "O servidor em quem confio é competente." (confiar em). Quadro: gostar de — "O assunto de que gosto."; precisar de — "O documento de que preciso."; referir-se a — "O tema a que me referi."; concordar com — "A proposta com que concordei."; confiar em — "A pessoa em quem confio."; depender de — "A decisão de que dependemos."; aspirar a — "O cargo a que aspiro." Errado: "O assunto que gosto." Certo: "O assunto de que gosto."$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Pontuação, orações reduzidas, pegadinhas e resumo', 15, $$PONTUAÇÃO
Restritivas sem vírgula ("Os processos que estavam atrasados foram priorizados."). Explicativas com vírgulas ("Os processos, que estavam atrasados, foram priorizados."), ou entre travessões ou parênteses ("O servidor — que estava de férias — retornou ao trabalho." "O servidor (que estava de férias) retornou ao trabalho."). A retirada das vírgulas altera a interpretação: "Os funcionários que receberam treinamento foram promovidos." (seleciona) × "Os funcionários, que receberam treinamento, foram promovidos." (informação adicional sobre o conjunto).

ADJETIVAS REDUZIDAS
Podem vir sem pronome relativo e sem verbo conjugado, com particípio, gerúndio ou infinitivo. "Os documentos apresentados serão analisados." = "Os documentos que foram apresentados serão analisados." (particípio). "Os candidatos aguardando atendimento devem permanecer na sala." = "Os candidatos que estão aguardando atendimento..." (gerúndio). Aprofundamento no módulo de orações reduzidas.

PEGADINHAS
1) Confundir restritiva com explicativa (sem vírgulas: restringe; com vírgulas: explica). 2) Achar que todo "que" é relativo (também é integrante). 3) Esquecer a preposição ("O assunto de que gosto"). 4) Usar "cujo" com artigo. 5) Usar "onde" fora de ideia de lugar. 6) Confundir a função do relativo: sujeito, objeto direto, objeto indireto, complemento nominal, adjunto adverbial ou agente da passiva.

RESUMO
Oração adjetiva: caracteriza substantivo ou pronome. Restritiva: delimita, sem vírgulas. Explicativa: acrescenta informação, com vírgulas. "Que" relativo: retoma antecedente e tem função sintática; "que" integrante: introduz oração substantiva. Cujo: posse, concorda com o possuído, sem artigo depois. Onde: lugar. Aonde: direção, com verbo que exige "a". A preposição depende da regência do verbo ou do nome da subordinada.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Restritivas, explicativas e relativos', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Onde, cujo, aonde, função do relativo e alteração de sentido pela pontuação.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Pontuação, retomada correta, adjetiva reduzida, função do relativo e classificação mista.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: concordância de cujo, explicativa, relativo com preposição, reduzida de particípio, onde e função do que.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Diferencio oração adjetiva restritiva de explicativa; explico como a vírgula muda o sentido; identifico o antecedente de um pronome relativo; diferencio "que" relativo de "que" integrante; emprego corretamente cujo, onde e aonde; identifico a preposição exigida pela regência; reconheço a função sintática do pronome relativo. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 32 — orações subordinadas adverbiais: causais, consecutivas, concessivas, condicionais, comparativas, conformativas, finais, temporais e proporcionais, com conjunções, pontuação, substituição de conectivos e pegadinhas.
Marque este bloco como concluído para fechar o Módulo 31.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que há uma oração subordinada adjetiva restritiva.',
   '{"A":"Os servidores, que participaram da reunião, receberam orientações.","B":"Os documentos que estavam incompletos foram devolvidos.","C":"O diretor afirmou que a reunião seria adiada.","D":"Embora estivesse cansado, o candidato continuou estudando.","E":"Quando chegou ao fórum, o servidor procurou seu setor."}'::jsonb,
   'B', 'Sem vírgulas, "que estavam incompletos" delimita quais documentos foram devolvidos. A: explicativa; C: substantiva; D e E: adverbiais.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “Os candidatos, que apresentaram os documentos, foram convocados”, a oração destacada é:',
   '{"A":"Subordinada substantiva subjetiva.","B":"Subordinada adverbial causal.","C":"Subordinada adjetiva explicativa.","D":"Subordinada adjetiva restritiva.","E":"Coordenada sindética explicativa."}'::jsonb,
   'C', 'Isolada por vírgulas, acrescenta informação sobre os candidatos.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na frase “O servidor que assinou o documento saiu”, o pronome “que” retoma:',
   '{"A":"Documento.","B":"Saiu.","C":"Servidor.","D":"Assinou.","E":"O servidor e o documento."}'::jsonb,
   'C', 'O antecedente é "servidor", sujeito de "assinou".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo destacado é uma conjunção integrante.',
   '{"A":"O livro que comprei é interessante.","B":"A cidade onde moro é tranquila.","C":"O servidor afirmou que o sistema estava indisponível.","D":"A pessoa a quem me referi chegou.","E":"A proposta com a qual concordei foi aprovada."}'::jsonb,
   'C', '"Que" introduz o conteúdo da afirmação e não retoma antecedente.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego de “cujo”.',
   '{"A":"O servidor cujo o relatório foi aprovado recebeu elogios.","B":"O servidor cuja relatório foi aprovado recebeu elogios.","C":"O servidor cujo relatório foi aprovado recebeu elogios.","D":"O servidor que cujo relatório foi aprovado recebeu elogios.","E":"O servidor cujos relatório foi aprovado recebeu elogios."}'::jsonb,
   'C', '"Cujo" concorda com o possuído ("relatório") e não admite artigo depois.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Na frase “A cidade onde nasci é pequena”, o pronome “onde” exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Adjunto adverbial de lugar.","E":"Complemento nominal."}'::jsonb,
   'D', 'Equivale a "em que": indica o lugar do nascimento.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que a preposição foi empregada corretamente.',
   '{"A":"O assunto que gosto foi discutido.","B":"O cargo que aspirei foi conquistado.","C":"A proposta com que concordei foi aprovada.","D":"O tema que me referi foi debatido.","E":"A pessoa que confio chegou."}'::jsonb,
   'C', 'Concordar com. Os demais exigem "de que", "a que", "a que" e "em quem".'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O documento que entreguei estava correto”, o pronome relativo “que” exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Adjunto adverbial.","E":"Agente da passiva."}'::jsonb,
   'B', 'Entreguei o quê? O documento.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome relativo exerce função de sujeito.',
   '{"A":"O relatório que analisei estava correto.","B":"A pessoa a quem telefonei não respondeu.","C":"O candidato que chegou primeiro foi atendido.","D":"O tema de que necessito é complexo.","E":"A proposta com a qual concordei foi aceita."}'::jsonb,
   'C', 'Quem chegou primeiro? O candidato: o relativo é sujeito.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “O assunto de que gosto foi discutido”, a expressão “de que” exerce função de:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Sujeito.","D":"Agente da passiva.","E":"Predicativo."}'::jsonb,
   'B', 'Gostar de: "de que" é objeto indireto.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de ONDE está inadequado segundo a norma-padrão.',
   '{"A":"A escola onde estudei foi reformada.","B":"A cidade onde moro cresceu.","C":"A situação onde ocorreu o erro foi esclarecida.","D":"O prédio onde funciona o fórum é antigo.","E":"A sala onde ocorreu a audiência estava vazia."}'::jsonb,
   'C', '"Situação" não indica lugar: o correto é "em que".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A frase “Os servidores que fizeram o curso receberam certificados” indica que:',
   '{"A":"Todos os servidores fizeram o curso.","B":"Todos os servidores receberam certificados, sem exceção.","C":"Somente os servidores que fizeram o curso são identificados como destinatários dos certificados.","D":"Nenhum servidor fez o curso.","E":"A oração é explicativa."}'::jsonb,
   'C', 'Oração restritiva: delimita o grupo.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome relativo está corretamente flexionado.',
   '{"A":"As decisões o qual foram publicadas.","B":"Os processos a qual foram arquivados.","C":"A servidora cujos documentos foram analisados.","D":"Os candidatos cuja inscrições foram aceitas.","E":"A decisão os quais foi anulada."}'::jsonb,
   'C', '"Cujos" concorda com "documentos" (possuído). Em D, o correto seria "cujas inscrições".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Na frase “O servidor por quem fui atendido foi gentil”, a expressão “por quem” exerce função de:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Agente da passiva.","D":"Sujeito.","E":"Complemento nominal."}'::jsonb,
   'C', '"Fui atendido" está na voz passiva; "por quem" indica quem pratica a ação.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração subordinada adjetiva explicativa.',
   '{"A":"Os livros que estavam na mesa desapareceram.","B":"Os alunos que faltaram deverão justificar a ausência.","C":"A lei, que foi publicada ontem, entrou em vigor.","D":"O candidato que estudou foi aprovado.","E":"Os documentos que chegaram serão analisados."}'::jsonb,
   'C', 'É a única isolada por vírgulas.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A substituição de “O assunto de que falei” por “O assunto sobre o qual falei” é:',
   '{"A":"Incorreta, pois o pronome relativo não admite preposição.","B":"Correta, preservando a relação de sentido.","C":"Incorreta, pois “que” não pode ser substituído por “o qual”.","D":"Correta apenas se houver vírgula.","E":"Incorreta, pois “falar” não exige preposição."}'::jsonb,
   'B', '"Que" pode ser substituído por "o qual", e a preposição acompanha o pronome.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “O servidor afirmou que precisava de ajuda”, o “que” é:',
   '{"A":"Pronome relativo, pois retoma servidor.","B":"Pronome relativo, pois exerce função de sujeito.","C":"Conjunção integrante, pois introduz oração substantiva.","D":"Pronome interrogativo.","E":"Conjunção coordenativa adversativa."}'::jsonb,
   'C', 'Introduz o conteúdo da afirmação: oração substantiva objetiva direta.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que AONDE está corretamente empregado.',
   '{"A":"Aonde fica o fórum?","B":"Aonde você mora?","C":"Aonde o servidor se dirigiu após a reunião?","D":"Aonde está o documento?","E":"Aonde ocorreu a audiência?"}'::jsonb,
   'C', '"Dirigir-se a" indica movimento. As demais indicam localização: "onde".'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O tema de que tenho necessidade foi incluído na pauta”, a expressão “de que” exerce função de:',
   '{"A":"Objeto indireto de “tenho”.","B":"Complemento nominal de “necessidade”.","C":"Objeto direto de “tenho”.","D":"Adjunto adverbial.","E":"Sujeito."}'::jsonb,
   'B', 'Completa o substantivo "necessidade".'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta alteração de sentido decorrente da pontuação.',
   '{"A":"O servidor que chegou saiu. / O servidor, que chegou, saiu.","B":"O candidato estudou. / O candidato estudou bastante.","C":"A reunião terminou. / A reunião foi encerrada.","D":"O documento foi lido. / O documento foi analisado.","E":"O juiz decidiu. / O magistrado decidiu."}'::jsonb,
   'A', 'A primeira é restritiva (identifica o servidor); a segunda é explicativa (acrescenta informação).'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “O relatório, que foi elaborado pelo servidor, apresentou falhas”, a oração subordinada adjetiva:',
   '{"A":"Restringe quais relatórios apresentaram falhas.","B":"Explica ou acrescenta informação sobre o relatório.","C":"Exerce função de objeto direto.","D":"É uma oração substantiva completiva nominal.","E":"Indica uma circunstância de causa."}'::jsonb,
   'B', 'Entre vírgulas: explicativa.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome relativo retoma corretamente um termo anterior.',
   '{"A":"O servidor cujo o chefe foi promovido saiu.","B":"A sala onde ocorreu a prova estava cheia.","C":"A decisão onde foi publicada ontem será revista.","D":"O candidato aonde estudou foi aprovado.","E":"O relatório que de que falei desapareceu."}'::jsonb,
   'B', '"Onde" retoma "sala" (lugar). As demais têm "cujo o", "onde" sem lugar, "aonde" sem movimento e duplicação de "que".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Os documentos apresentados serão conferidos”, a expressão “apresentados” pode ser desenvolvida como:',
   '{"A":"Que apresentam.","B":"Que apresentaram.","C":"Que foram apresentados.","D":"Que apresentariam.","E":"Que apresentassem."}'::jsonb,
   'C', 'Particípio com valor passivo: "que foram apresentados".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome relativo exerce função de objeto indireto.',
   '{"A":"O candidato que chegou foi aprovado.","B":"O documento que li estava incompleto.","C":"A pessoa a quem entreguei o formulário saiu.","D":"A cidade onde trabalho é grande.","E":"O relatório que foi publicado está disponível."}'::jsonb,
   'C', 'Entreguei o formulário a quem? "A quem" é objeto indireto.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “É necessário que os servidores revisem os documentos que foram recebidos”, a classificação das orações “que os servidores revisem os documentos” e “que foram recebidos” é, respectivamente:',
   '{"A":"As duas são subordinadas adjetivas.","B":"Substantiva subjetiva e adjetiva restritiva.","C":"As duas são subordinadas substantivas.","D":"Adverbial causal e coordenada.","E":"Adjetiva explicativa e substantiva objetiva direta."}'::jsonb,
   'B', 'A primeira é sujeito de "é necessário"; a segunda restringe quais documentos.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O servidor cujo relatório foi aprovado”, a palavra “cujo” concorda em gênero e número com:',
   '{"A":"O possuidor (servidor).","B":"O possuído (relatório).","C":"O verbo (foi aprovado).","D":"Nenhum termo.","E":"O adjunto adverbial."}'::jsonb,
   'B', '"Cujo" concorda com o elemento possuído, que vem depois dele.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “O Tribunal de Justiça de São Paulo, que possui diversas unidades, realiza concursos”, a oração destacada é:',
   '{"A":"Adjetiva restritiva.","B":"Adjetiva explicativa.","C":"Substantiva objetiva direta.","D":"Adverbial causal.","E":"Coordenada aditiva."}'::jsonb,
   'B', 'Acrescenta informação sobre um termo já identificado, entre vírgulas.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “A pessoa em quem confio é competente”, a expressão “em quem” exerce função de:',
   '{"A":"Sujeito.","B":"Objeto indireto.","C":"Objeto direto.","D":"Agente da passiva.","E":"Adjunto adnominal."}'::jsonb,
   'B', '"Confiar em alguém": objeto indireto.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"O documento que preciso chegou.","B":"O documento de que preciso chegou.","C":"O documento em que preciso chegou.","D":"O documento a que preciso chegou.","E":"O documento com que preciso chegou."}'::jsonb,
   'B', '"Precisar de": a preposição "de" precede o relativo.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência com pronome relativo.',
   '{"A":"O cargo que aspiro é de escrevente.","B":"O cargo a que aspiro é de escrevente.","C":"O cargo de que aspiro é de escrevente.","D":"O cargo em que aspiro é de escrevente.","E":"O cargo com que aspiro é de escrevente."}'::jsonb,
   'B', 'Aspirar (desejar) exige "a": "a que".'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Os servidores, que fizeram o curso, receberam certificados”, a pontuação indica que:',
   '{"A":"Só alguns servidores fizeram o curso.","B":"Os servidores mencionados fizeram o curso e receberam certificados.","C":"Nenhum servidor fez o curso.","D":"A oração é restritiva.","E":"Os certificados foram negados."}'::jsonb,
   'B', 'Oração explicativa: informação adicional sobre todos os servidores mencionados.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “O servidor — que estava de férias — retornou ao trabalho”, a oração entre travessões é:',
   '{"A":"Adjetiva restritiva.","B":"Adjetiva explicativa.","C":"Substantiva objetiva direta.","D":"Adverbial temporal.","E":"Coordenada explicativa."}'::jsonb,
   'B', 'Os travessões isolam a informação adicional, como as vírgulas.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Os documentos apresentados serão analisados”, “apresentados” constitui uma oração adjetiva reduzida de:',
   '{"A":"Infinitivo.","B":"Gerúndio.","C":"Particípio.","D":"Indicativo.","E":"Subjuntivo."}'::jsonb,
   'C', 'Verbo no particípio, equivalente a "que foram apresentados".'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “O prédio onde funciona o fórum é antigo”, o pronome “onde” equivale a:',
   '{"A":"De que.","B":"Em que.","C":"Cujo.","D":"A que.","E":"Por que."}'::jsonb,
   'B', 'Indica lugar: "no qual", "em que".'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “A decisão que foi publicada será analisada”, o pronome relativo “que” exerce função de:',
   '{"A":"Objeto direto.","B":"Sujeito.","C":"Agente da passiva.","D":"Adjunto adverbial.","E":"Objeto indireto."}'::jsonb,
   'B', 'Sujeito de "foi publicada": a decisão foi publicada.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O diretor conversou com o servidor, o qual apresentou os documentos”, o pronome “o qual” retoma:',
   '{"A":"Diretor.","B":"Servidor.","C":"Documentos.","D":"Conversou.","E":"O diretor e o servidor."}'::jsonb,
   'B', 'Concorda com "servidor" (masculino singular) e resolve a possível ambiguidade.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O livro que comprei é interessante”, o pronome “que” exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Agente da passiva.","E":"Predicativo."}'::jsonb,
   'B', 'Comprei o quê? O livro.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
