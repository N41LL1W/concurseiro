-- TJSP — Bloco I (Língua Portuguesa) — Módulo 29: orações coordenadas — assindéticas e sindéticas (aditivas, adversativas, alternativas, conclusivas e explicativas).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 29 (Módulo 29).
delete from days where track = 'tjsp' and week = 101 and day_number = 29;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 29, 'Orações coordenadas: assindéticas e sindéticas (aditivas, adversativas, alternativas, conclusivas e explicativas)')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Fundamentos da coordenação, orações assindéticas e sindéticas', 25, $$POR QUE ESTE MÓDULO IMPORTA
A banca explora a classificação das conjunções, a relação de sentido entre as orações e a possibilidade de substituir conectivos sem alterar o significado. O objetivo é identificar o sentido que cada oração estabelece no contexto, e não apenas decorar nomes.

O QUE SÃO ORAÇÕES COORDENADAS
Orações com independência sintática entre si: uma não exerce função sintática dentro da outra. "O candidato estudou bastante, mas não conseguiu aprovação." — (1) O candidato estudou bastante. (2) Não conseguiu aprovação. A segunda não é sujeito, objeto, complemento nominal nem adjunto da primeira; cada uma tem estrutura própria. Há, porém, relação de sentido: oposição, marcada por "mas". "O servidor abriu o processo e conferiu os documentos." — a segunda acrescenta informação à primeira (adição, marcada por "e").
Independência sintática não significa independência de sentido: "O candidato estudou, mas não foi aprovado." (oposição); "O servidor não compareceu, portanto a reunião foi cancelada." (conclusão). Independência sintática: uma oração não exerce função sintática dentro da outra. Dependência semântica: há relação de sentido entre as informações.

ORAÇÕES COORDENADAS ASSINDÉTICAS
Coordenadas sem conjunção coordenativa, separadas por vírgula, ponto e vírgula ou outro sinal. "O candidato chegou, sentou-se, abriu o caderno." (três orações assindéticas). "O servidor analisou os documentos; o juiz proferiu a decisão." (duas assindéticas). Macete: assindética = sem conjunção coordenativa; sindética = com conjunção coordenativa (síndeto = ligação).

ORAÇÕES COORDENADAS SINDÉTICAS
Ligadas por conjunção coordenativa; cinco classificações. Aditiva: acrescenta informação ("Estudou e resolveu os exercícios."). Adversativa: oposição ou contraste ("Estudou, mas não passou."). Alternativa: alternância ou escolha ("Ou estuda, ou desiste."). Conclusiva: conclusão ou consequência lógica ("Estudou bastante, portanto está preparado."). Explicativa: justificativa ou explicação ("Estude, pois a prova está próxima.").$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Orações sindéticas aditivas e adversativas', 25, $$ORAÇÕES ADITIVAS
Relação de adição, soma ou acréscimo. Conjunções: e, nem, não só... mas também, não apenas... como também, tanto... como, bem como. "O candidato estudou e resolveu questões." "O servidor não compareceu nem justificou sua ausência." (nem: adição negativa; equivale a "e também não justificou"). "O candidato não só estudou, mas também revisou o conteúdo." (adição com ênfase).
Atenção ao valor de "e": normalmente adição, mas o contexto pode trazer contraste. "Estudou muito e não conseguiu aprovação." — pela classificação tradicional, aditiva, embora o contexto sugira contraste; compare com "Estudou muito, mas não conseguiu aprovação.", em que o "mas" marca expressamente a oposição. Não analise só a palavra: observe a relação de sentido no período.

ORAÇÕES ADVERSATIVAS
Oposição, contraste, ressalva ou quebra de expectativa. Conjunções: mas, porém, contudo, todavia, entretanto, no entanto, não obstante. "O candidato estudou bastante, mas não conseguiu aprovação." "O processo estava completo; entretanto, faltava uma assinatura." "O servidor recebeu a orientação, contudo não realizou o procedimento." Mas, porém, contudo, todavia, entretanto e no entanto: oposição; "O candidato estava preparado, porém ficou nervoso." admite contudo, todavia ou entretanto.
Posição: "mas" costuma vir no início da oração que introduz ("Estudou, mas não passou."); porém, contudo, todavia e entretanto podem ser deslocadas ("Estudou; porém, não passou." "Estudou; não passou, contudo."). A posição e a pontuação devem respeitar a construção sintática; uma palavra não deixa de ser adversativa por aparecer no meio da oração. Na coordenação tradicional, "mas" é essencialmente adversativa; em contextos discursivos, pode marcar retomada ou mudança de direção argumentativa. Para a prova, priorize a identificação da oposição entre as ideias.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Orações alternativas, conclusivas e explicativas (pois e porque)', 35, $$ORAÇÕES ALTERNATIVAS
Alternância, escolha, exclusão, possibilidade ou sucessão. Conjunções: ou; ou... ou; ora... ora; quer... quer; seja... seja; já... já. "Ou o candidato estuda, ou não alcançará o resultado esperado." (duas possibilidades). "Ora o servidor concordava, ora apresentava objeções." (alternância de comportamentos). "Quer o candidato estude, quer revise o conteúdo, deverá manter a disciplina."
O "ou" pode indicar alternância exclusiva ("O candidato deverá escolher: ou fará a prova pela manhã, ou pela tarde.") ou inclusiva ("Você pode apresentar o documento impresso ou enviar a versão digital."); a classificação continua sendo alternativa quando liga orações coordenadas. Alternância não é oposição: "Estudou, mas não passou." (oposição) × "Ou estuda, ou não passa." (alternância).

ORAÇÕES CONCLUSIVAS
Conclusão, dedução ou consequência lógica em relação à oração anterior. Conjunções: portanto, logo, por isso, assim, então, por conseguinte, pois (posposto). "O candidato estudou durante meses; portanto, está preparado." "O prazo terminou; logo, não serão aceitos novos documentos." "O servidor cumpriu todas as exigências, por isso recebeu a autorização."
A palavra "pois": explicativa ("Não saia agora, pois está chovendo." — justifica a recomendação) ou conclusiva, quando deslocada e equivalente a "portanto" ("O prazo terminou; devemos, pois, encerrar o procedimento." "O candidato estudou bastante; está, pois, preparado."). Não memorize que "pois" é sempre explicativo: "pois" antes da justificativa, normalmente explicativo; "pois" deslocado ou posposto, com sentido de "portanto", conclusivo. O contexto decide.

ORAÇÕES EXPLICATIVAS
Explicação, justificativa ou motivo para ordem, pedido, conselho, afirmação ou recomendação anterior. Conjunções: porque, que, pois, porquanto. "Estude, porque a prova será difícil." "Não faça barulho, pois os candidatos estão concentrados." "Venha logo, que precisamos conversar."
Explicativa × causal (distinção muito cobrada): "Feche a janela, porque está frio." (explicativa: justifica a ordem; coordenada sindética explicativa) × "Fechei a janela porque estava frio." (causal: indica a causa de um fato efetivamente ocorrido; subordinada adverbial causal). Explicativa: justifica ordem, pedido ou afirmação; ligada a oração independente. Causal: indica a causa de um fato; exerce função adverbial em relação à principal. "Não corra, porque o piso está molhado." (explicativa) × "Ele escorregou porque o piso estava molhado." (causal). A conjunção "porque" é a mesma; a classificação, diferente.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Quadro completo, pontuação e substituição de conectivos', 20, $$QUADRO COMPLETO
Assindética: sem conjunção. Aditiva: adição (e, nem, não só... mas também). Adversativa: oposição (mas, porém, contudo, todavia). Alternativa: alternância (ou, ora... ora, quer... quer). Conclusiva: conclusão (portanto, logo, por isso, pois). Explicativa: justificativa (porque, que, pois, porquanto). Macete: aditiva acrescenta; adversativa contraria; alternativa oferece opções; conclusiva conclui; explicativa justifica.

PONTUAÇÃO
Adversativas: em geral, vírgula antes da conjunção ("Estudou bastante, mas não conseguiu aprovação." "O processo estava completo, porém faltava uma assinatura."). Conclusivas deslocadas ou intercaladas: isoladas por vírgulas ("O candidato estudou; portanto, estava preparado." "O servidor, portanto, deverá apresentar o documento."). Explicativas: precedidas de vírgula ("Não faça barulho, pois os candidatos estão realizando a prova."). Aditivas: em regra, sem vírgula antes de "e" ("O servidor abriu o processo e conferiu os documentos."); a vírgula aparece para separar sujeitos diferentes quando a clareza recomendar ("O candidato estudou bastante, e seus colegas preferiram descansar."), com intercalações, quando o "e" tem valor adversativo ou quebra de expectativa e em repetições expressivas. Alternativas: "Ou você apresenta o documento, ou o pedido será indeferido." "Ora estudava, ora descansava." Não memorize regra de pontuação como absoluta: conjunções, estrutura do período, sujeitos e posição dos conectivos interferem.

SUBSTITUIÇÃO DE CONECTIVOS
"O candidato estava preparado, mas ficou nervoso." — "mas" admite porém, contudo, entretanto, todavia (oposição mantida). "O candidato estava preparado, portanto conseguiu responder às questões." — "portanto" não pode ser trocado por "mas" sem mudar a relação. Substituições: mas → porém, contudo, entretanto, todavia; portanto → logo, por conseguinte, assim; porque (explicativo) → pois, que, porquanto; e → bem como, além disso, não só... mas também; ou → ora... ora, quer... quer, seja... seja. A possibilidade depende da construção e da posição. Com mudança de sentido: "O servidor não compareceu, portanto a reunião foi cancelada." trocando "portanto" por "entretanto" passa de conclusão a oposição; a frase continua correta gramaticalmente, mas a relação lógica mudou.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Análise de períodos com várias orações, pegadinhas e resumo', 15, $$ANÁLISE DE PERÍODOS COM VÁRIAS ORAÇÕES
"O candidato estudou, revisou o conteúdo e resolveu questões, mas ainda estava inseguro." — (1) estudou; (2) revisou o conteúdo; (3) resolveu questões; (4) ainda estava inseguro. As três primeiras se somam (a primeira e a segunda ligadas sem conjunção); a última é adversativa.
"O servidor não compareceu, pois estava doente, portanto a reunião foi adiada." — (1) não compareceu; (2) estava doente (explica a ausência); (3) a reunião foi adiada (conclusão).
"Ou o candidato apresenta o documento, ou deverá aguardar nova convocação, pois o prazo terminou." — (1) e (2) alternativas; (3) explicativa em relação à orientação anterior.
"O processo estava completo, contudo o servidor identificou uma falha e solicitou a correção." — (2) adversativa em relação à (1); (3) acrescenta informação à (2).

ERROS COMUNS
1) Explicativa × causal ("Estude, porque a prova está próxima." × "Estudou porque a prova estava próxima."). 2) Conclusiva × explicativa ("Estudou, portanto está preparado." × "Estude, pois a prova será difícil."). 3) Achar que "e" só expressa adição. 4) Achar que toda oração com "porque" é causal. 5) Achar que "pois" é sempre explicativo. 6) Confundir alternância com oposição. 7) Confundir independência sintática com ausência de relação lógica.

RESUMO
Assindética: "Chegou, sentou, esperou." Aditiva: "Estudou e revisou." Adversativa: "Estudou, mas errou." Alternativa: "Ou estuda, ou desiste." Conclusiva: "Estudou, portanto passou." Explicativa: "Estude, pois a prova é difícil." Prioridades: adversativas × conclusivas; explicativa × causal ("porque"); "pois" explicativo × conclusivo; estruturas alternativas; substituição de conectivos preservando a relação lógica.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classificação das coordenadas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Explicativa × causal, substituição de conectivos, pontuação e valores de e, pois e porque.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: assindéticas, nem, quer... quer, causal, pois conclusivo, que explicativo, no entanto, pontuação e vírgula antes de e.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Identifico coordenadas assindéticas e sindéticas; reconheço aditivas, adversativas e alternativas; identifico conclusões e o valor de portanto, logo e por isso; diferencio "pois" explicativo de "pois" conclusivo; distingo explicativa coordenada de causal subordinada; substituo conectivos sem alterar o sentido. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 30 — orações subordinadas substantivas: subjetivas, objetivas diretas, objetivas indiretas, completivas nominais, predicativas e apositivas; como substituir a oração por "isso" e as principais pegadinhas.
Marque este bloco como concluído para fechar o Módulo 29.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Em “O candidato estudou bastante, mas não conseguiu aprovação”, a oração introduzida por “mas” é:',
   '{"A":"Coordenada sindética aditiva.","B":"Coordenada sindética adversativa.","C":"Coordenada sindética conclusiva.","D":"Coordenada sindética explicativa.","E":"Subordinada causal."}'::jsonb,
   'B', '"Mas" marca oposição à expectativa criada pela primeira oração.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração coordenada sindética aditiva.',
   '{"A":"Estudou, porém não passou.","B":"Estude, pois a prova está próxima.","C":"O candidato chegou e iniciou a prova.","D":"Estava preparado; portanto, foi aprovado.","E":"Ou comparece, ou será eliminado."}'::jsonb,
   'C', '"E" soma uma ação a outra. A: adversativa; B: explicativa; D: conclusiva; E: alternativa.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “O prazo terminou; portanto, não serão aceitos novos documentos”, a conjunção “portanto” estabelece:',
   '{"A":"Oposição.","B":"Alternância.","C":"Explicação.","D":"Conclusão.","E":"Adição."}'::jsonb,
   'D', 'A segunda oração é consequência lógica da primeira.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração coordenada sindética alternativa.',
   '{"A":"O servidor abriu o processo e conferiu os dados.","B":"O candidato estudou, mas não passou.","C":"Ou você apresenta o documento, ou aguarda nova convocação.","D":"Não compareça, pois a reunião foi cancelada.","E":"Estudou bastante; logo, estava preparado."}'::jsonb,
   'C', '"Ou... ou" expressa alternância.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “Não faça barulho, pois os candidatos estão concentrados”, a oração introduzida por “pois” é:',
   '{"A":"Conclusiva.","B":"Adversativa.","C":"Aditiva.","D":"Explicativa.","E":"Alternativa."}'::jsonb,
   'D', 'Justifica a ordem expressa na primeira oração.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjunção apresenta valor adversativo.',
   '{"A":"Estudou e resolveu os exercícios.","B":"Não compareceu nem justificou a ausência.","C":"O servidor estava cansado, contudo concluiu o trabalho.","D":"Ou apresenta o documento, ou aguarda.","E":"Estava preparado, portanto iniciou a prova."}'::jsonb,
   'C', '"Contudo" marca oposição.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “O servidor chegou, abriu o sistema, conferiu os dados”, as orações são:',
   '{"A":"Subordinadas substantivas.","B":"Coordenadas assindéticas.","C":"Coordenadas sindéticas adversativas.","D":"Coordenadas sindéticas conclusivas.","E":"Subordinadas adverbiais."}'::jsonb,
   'B', 'Orações coordenadas sem conjunção.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração introduzida por “porque” é explicativa.',
   '{"A":"O candidato saiu porque terminou a prova.","B":"O servidor faltou porque estava doente.","C":"Feche a janela, porque está frio.","D":"O processo foi arquivado porque perdeu o objeto.","E":"A reunião terminou porque o horário acabou."}'::jsonb,
   'C', 'Justifica uma ordem. Nas demais, indica a causa de um fato: subordinada causal.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'A conjunção “pois” apresenta valor conclusivo em:',
   '{"A":"Não saia, pois está chovendo.","B":"Estude, pois a prova será difícil.","C":"O prazo terminou; devemos, pois, encerrar o procedimento.","D":"Não fale alto, pois há candidatos concentrados.","E":"Venha, pois precisamos conversar."}'::jsonb,
   'C', '"Pois" deslocado e equivalente a "portanto": conclusivo.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjunção “e” estabelece uma relação predominantemente aditiva.',
   '{"A":"Estudou muito e não conseguiu aprovação.","B":"O servidor abriu o processo e conferiu os documentos.","C":"Tentou resolver o problema e não conseguiu.","D":"Prometeu comparecer e faltou.","E":"Era experiente e cometeu um erro inesperado."}'::jsonb,
   'B', 'Soma duas ações. Nas demais, o contexto sugere contraste.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “O processo estava completo; entretanto, faltava uma assinatura”, “entretanto” pode ser substituída, sem alteração da relação de sentido, por:',
   '{"A":"Portanto.","B":"Logo.","C":"Contudo.","D":"Por conseguinte.","E":"Assim."}'::jsonb,
   'C', '"Entretanto" e "contudo" são adversativas.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração introduzida por “porque” é coordenada sindética explicativa.',
   '{"A":"O candidato foi aprovado porque acertou as questões.","B":"O servidor saiu porque terminou o expediente.","C":"Não interrompa a prova, porque os candidatos precisam de silêncio.","D":"O processo foi arquivado porque perdeu o objeto.","E":"A reunião foi cancelada porque o juiz não compareceu."}'::jsonb,
   'C', 'Justifica uma ordem (não interrompa). As demais são causais.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “O candidato não só estudou, mas também resolveu exercícios”, a relação estabelecida é:',
   '{"A":"Adversativa.","B":"Aditiva.","C":"Conclusiva.","D":"Explicativa.","E":"Alternativa."}'::jsonb,
   'B', '"Não só... mas também" expressa adição com ênfase.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta relação conclusiva.',
   '{"A":"O candidato estava nervoso, mas realizou a prova.","B":"O servidor chegou e iniciou o atendimento.","C":"O prazo terminou, logo o pedido não poderá ser apresentado.","D":"Ou estuda, ou não alcança o objetivo.","E":"Não faça isso, pois pode causar problemas."}'::jsonb,
   'C', '"Logo" introduz a conclusão.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em “Ora o servidor concordava, ora apresentava objeções”, as orações são:',
   '{"A":"Coordenadas sindéticas aditivas.","B":"Coordenadas sindéticas adversativas.","C":"Coordenadas sindéticas alternativas.","D":"Coordenadas sindéticas explicativas.","E":"Subordinadas causais."}'::jsonb,
   'C', '"Ora... ora" expressa alternância.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa cuja classificação está INCORRETA.',
   '{"A":"“Estudou, mas não passou.” — adversativa.","B":"“Estude, pois a prova será difícil.” — explicativa.","C":"“Estudou; portanto, estava preparado.” — conclusiva.","D":"“Ou comparece, ou justifica a ausência.” — alternativa.","E":"“O servidor chegou e abriu a sala.” — conclusiva."}'::jsonb,
   'E', 'Em E a conjunção "e" é aditiva, e não conclusiva.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “O servidor cumpriu as exigências, por isso recebeu autorização”, a expressão “por isso” estabelece relação de:',
   '{"A":"Oposição.","B":"Alternância.","C":"Conclusão ou consequência.","D":"Explicação de ordem.","E":"Adição."}'::jsonb,
   'C', 'Receber a autorização é consequência de cumprir as exigências.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação está adequada à construção coordenada.',
   '{"A":"O candidato estudou mas, não passou.","B":"O candidato estudou; portanto, estava preparado.","C":"O servidor abriu, e conferiu o processo.","D":"Não faça barulho pois, os candidatos estudam.","E":"Ou compareça portanto, aguarde."}'::jsonb,
   'B', 'A conclusiva vem após ponto e vírgula e é seguida de vírgula.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O servidor não compareceu, pois estava doente; portanto, a reunião foi adiada”, as relações expressas são, respectivamente:',
   '{"A":"Conclusiva e aditiva.","B":"Explicativa e conclusiva.","C":"Adversativa e explicativa.","D":"Alternativa e conclusiva.","E":"Aditiva e adversativa."}'::jsonb,
   'B', '"Pois estava doente" explica a ausência; "portanto" introduz a conclusão.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição do conectivo preserva a relação lógica original.',
   '{"A":"Estudou, mas não passou. → Estudou, portanto não passou.","B":"O prazo terminou; logo, o pedido foi indeferido. → O prazo terminou; por conseguinte, o pedido foi indeferido.","C":"Ou comparece, ou será eliminado. → Mas comparece, mas será eliminado.","D":"Não interrompa, pois há candidatos. → Portanto há candidatos.","E":"Estava preparado, contudo ficou nervoso. → Estava preparado, portanto ficou nervoso."}'::jsonb,
   'B', '"Logo" e "por conseguinte" são conclusivas. As demais trocam por conectivos de outra relação.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “O servidor analisou os documentos; o juiz proferiu a decisão”, as orações são:',
   '{"A":"Coordenadas assindéticas.","B":"Coordenadas sindéticas aditivas.","C":"Coordenadas sindéticas adversativas.","D":"Subordinadas.","E":"Coordenadas sindéticas explicativas."}'::jsonb,
   'A', 'Não há conjunção entre elas.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O servidor não compareceu nem justificou a ausência”, a oração “nem justificou a ausência” é:',
   '{"A":"Adversativa.","B":"Aditiva.","C":"Alternativa.","D":"Conclusiva.","E":"Explicativa."}'::jsonb,
   'B', '"Nem" é conjunção aditiva negativa.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Quer o candidato estude, quer revise o conteúdo, deverá manter a disciplina”, a estrutura “quer... quer” expressa:',
   '{"A":"Oposição.","B":"Conclusão.","C":"Alternância.","D":"Explicação.","E":"Adição."}'::jsonb,
   'C', '"Quer... quer" é conjunção alternativa.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Estudou porque a prova estava próxima”, a oração introduzida por “porque” é:',
   '{"A":"Coordenada explicativa.","B":"Subordinada adverbial causal.","C":"Coordenada conclusiva.","D":"Coordenada adversativa.","E":"Coordenada aditiva."}'::jsonb,
   'B', 'Indica a causa de um fato realizado.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O candidato estudou bastante; está, pois, preparado”, o “pois” é:',
   '{"A":"Explicativo.","B":"Conclusivo.","C":"Adversativo.","D":"Aditivo.","E":"Alternativo."}'::jsonb,
   'B', 'Deslocado e equivalente a "portanto": conclusivo.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “Venha logo, que precisamos conversar”, a oração introduzida por “que” é:',
   '{"A":"Coordenada explicativa.","B":"Subordinada substantiva.","C":"Coordenada conclusiva.","D":"Coordenada adversativa.","E":"Subordinada adjetiva."}'::jsonb,
   'A', 'Justifica o pedido: coordenada sindética explicativa.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “Estudou durante meses; no entanto, não foi aprovado”, “no entanto” expressa:',
   '{"A":"Conclusão.","B":"Oposição.","C":"Alternância.","D":"Explicação.","E":"Adição."}'::jsonb,
   'B', '"No entanto" é conjunção adversativa.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O candidato estava preparado, mas ficou nervoso”, a conjunção “mas” pode ser substituída por:',
   '{"A":"Portanto.","B":"Contudo.","C":"Logo.","D":"Pois.","E":"Ou."}'::jsonb,
   'B', '"Contudo" mantém a oposição.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   '“Ou estuda, ou desiste” expressa uma relação de:',
   '{"A":"Oposição.","B":"Alternância.","C":"Conclusão.","D":"Adição.","E":"Explicação."}'::jsonb,
   'B', 'Apresenta duas possibilidades: alternância, e não oposição.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Estudou bastante mas não passou.","B":"Estudou bastante, mas não passou.","C":"Estudou, bastante mas não passou.","D":"Estudou bastante mas, não passou.","E":"Estudou bastante, mas, não passou."}'::jsonb,
   'B', 'A vírgula vem antes da adversativa "mas", sem outras vírgulas indevidas.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “O candidato estudou bastante, e seus colegas preferiram descansar”, a vírgula antes de “e” justifica-se porque:',
   '{"A":"As orações têm sujeitos diferentes.","B":"A oposição é obrigatoriamente marcada pela vírgula.","C":"Antes de “e” a vírgula é sempre obrigatória.","D":"Separa sujeito e verbo.","E":"Isola um vocativo."}'::jsonb,
   'A', 'Os sujeitos são diferentes (o candidato / seus colegas), o que favorece a vírgula.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   '“Estudou bastante, portanto está preparado” é uma oração coordenada sindética:',
   '{"A":"Explicativa.","B":"Conclusiva.","C":"Adversativa.","D":"Aditiva.","E":"Alternativa."}'::jsonb,
   'B', '"Portanto" introduz a conclusão.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
