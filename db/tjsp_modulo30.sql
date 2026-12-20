-- TJSP — Bloco I (Língua Portuguesa) — Módulo 30: orações subordinadas substantivas (subjetivas, objetivas diretas e indiretas, completivas nominais, predicativas e apositivas).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 30 (Módulo 30).
delete from days where track = 'tjsp' and week = 101 and day_number = 30;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 30, 'Orações subordinadas substantivas: subjetivas, objetivas, completivas nominais, predicativas e apositivas')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceito, conjunção integrante e teste do ISSO', 25, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra: identificação e classificação das orações; função sintática exercida pela oração; diferença entre subordinada substantiva e adjetiva; conjunções integrantes; substituição da oração por pronome substantivo; reescrita sem alterar o sentido. O objetivo é analisar a estrutura da frase, e não apenas decorar classificações.

O QUE SÃO ORAÇÕES SUBORDINADAS SUBSTANTIVAS
Orações que exercem funções próprias de um substantivo: sujeito, objeto direto, objeto indireto, complemento nominal, predicativo e aposto. "O candidato deseja aprovação." (substantivo: objeto direto) × "O candidato deseja que seja aprovado." (oração: objeto direto; subordinada substantiva objetiva direta). A oração inteira assume uma função normalmente exercida por um substantivo.
Subordinadas porque dependem sintaticamente de outra oração: "O servidor informou que o processo foi concluído." — a segunda completa o verbo "informou" e exerce função dentro da primeira. Substantivas porque desempenham funções típicas dos substantivos: "É necessário que todos compareçam." (sujeito); substituindo: "Isso é necessário."

CONJUNÇÃO INTEGRANTE
Introduz orações subordinadas substantivas: que e se. "O candidato afirmou que conhecia o conteúdo." "O servidor perguntou se o documento estava correto."
Nem todo "que" é conjunção integrante. "O candidato afirmou que estudou." (que: conjunção integrante; a oração é objeto direto) × "O candidato que estudou foi aprovado." (que: pronome relativo, retoma "candidato"; oração adjetiva — Módulo 31). Conjunção integrante: introduz oração substantiva, não retoma termo anterior, em muitos casos pode ser substituída por "isso" ("Espero que venha."). Pronome relativo: introduz oração adjetiva, retoma antecedente, não se substitui por "isso" ("O aluno que chegou.").

O TESTE DO ISSO
Substituir a oração inteira por "isso". "O servidor percebeu que havia um erro." → "O servidor percebeu isso." "É importante que os candidatos estudem." → "Isso é importante." Se funciona, a oração é substantiva. O teste ajuda a identificar a natureza substantiva, mas não classifica sozinho: é preciso verificar a função sintática.
Método: 1) localize a oração introduzida por que ou se; 2) substitua-a por "isso"; 3) observe a função de "isso"; 4) classifique de acordo com essa função.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Subjetiva, objetiva direta e objetiva indireta', 35, $$SUBJETIVA (SUJEITO)
Exerce a função de sujeito da oração principal. "É necessário que todos compareçam." (o que é necessário? que todos compareçam; "Isso é necessário."). Estruturas frequentes: é necessário que, é importante que, é possível que, é provável que, convém que, parece que, sabe-se que, foi decidido que. "É fundamental que o servidor cumpra suas atribuições." "Convém que o candidato revise o conteúdo." "Foi determinado que os documentos fossem apresentados." A principal costuma não ter sujeito nominal expresso; não confunda com oração sem sujeito: o sujeito existe, é a oração inteira. "É importante a presença dos servidores." (sujeito: expressão nominal) × "É importante que os servidores estejam presentes." (sujeito oracional).

OBJETIVA DIRETA (OBJETO DIRETO)
Completa verbo transitivo direto, sem preposição obrigatória. "O candidato afirmou que estava preparado." (afirmou o quê? que estava preparado; "afirmou isso"). Verbos: afirmar, declarar, informar, acreditar, perceber, desejar, esperar, saber, verificar, reconhecer, considerar, garantir. "O servidor informou que o processo estava concluído." "O candidato espera que o resultado seja divulgado." "O juiz determinou que os documentos fossem apresentados."
Introduzida por "se": "O servidor perguntou se o documento estava correto." (perguntou isso). "Não sei se haverá atendimento amanhã." (completa o verbo "sei").

OBJETIVA INDIRETA (OBJETO INDIRETO)
Completa verbo transitivo indireto, com preposição exigida pela regência. "O candidato precisa de que todos os documentos estejam corretos." (precisa de quê?). "O servidor se lembrou de que deveria entregar o relatório." "O candidato insistiu em que a questão fosse anulada." "O funcionário duvidou de que o documento fosse autêntico." Verbos e preposições: precisar de; gostar de; duvidar de; insistir em; concordar com; lembrar-se de; esquecer-se de. Analise a regência conforme o sentido e a construção.
Objetiva direta × indireta: "O candidato afirmou que estudou." (afirmar não exige preposição: objetiva direta) × "O candidato duvidou de que estudou." (duvidar exige "de": objetiva indireta). Verifique se a oração complementa um verbo e se há preposição exigida pela regência.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Completiva nominal, predicativa e apositiva', 30, $$COMPLETIVA NOMINAL (COMPLEMENTO NOMINAL)
Completa o sentido de um substantivo abstrato, adjetivo ou advérbio. "O servidor tinha certeza de que o documento estava correto." (certeza de quê?). Outros: "O candidato estava consciente de que precisava estudar." (completa o adjetivo consciente). "Havia necessidade de que todos comparecessem." (completa o substantivo necessidade). "O servidor agiu independentemente de que o pedido fosse analisado." (completa o advérbio independentemente).
Objetiva indireta × completiva nominal: "O candidato precisa de que o edital seja publicado." (completa o verbo precisar) × "O candidato tem necessidade de que o edital seja publicado." (completa o substantivo necessidade). "Duvidou de que fosse verdade." (verbo) × "Tinha dúvida de que fosse verdade." (nome). Pegadinha: a preposição não basta: descubra se o termo anterior é verbo ou nome. Se completa verbo com preposição: objetiva indireta; se completa substantivo, adjetivo ou advérbio: completiva nominal.

PREDICATIVA (PREDICATIVO DO SUJEITO)
Normalmente aparece depois de verbo de ligação, em especial "ser". "A verdade é que o candidato não estudou." (sujeito: a verdade; verbo de ligação: é; predicativo: que o candidato não estudou; "A verdade é isso."). "Meu desejo é que todos sejam aprovados." "O problema é que o prazo terminou." "A questão era se haveria tempo suficiente." (introduzida por "se").
Subjetiva × predicativa: "É necessário que o servidor compareça." (subjetiva: sujeito) × "O necessário é que o servidor compareça." (predicativa; há sujeito nominal expresso: o necessário).

APOSITIVA (APOSTO)
Explica, esclarece, resume ou desenvolve o conteúdo de um termo anterior. "Tenho apenas um desejo: que todos sejam aprovados." "O juiz fez uma exigência: que os documentos fossem apresentados imediatamente." "Só havia uma alternativa: que o candidato aguardasse a próxima convocação." "O servidor tinha um objetivo: que o processo fosse concluído naquele dia." Costuma vir depois de dois-pontos, vírgula ou travessão ("Havia uma determinação — que todos permanecessem em silêncio."). Dois-pontos não significam automaticamente apositiva: verifique se a oração realmente exerce função de aposto.
Apositiva × predicativa: "Meu desejo é que você seja aprovado." (predicativa) × "Tenho um desejo: que você seja aprovado." (apositiva).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Quadro das seis classificações, método, diferenças, pontuação e reescrita', 20, $$QUADRO
Subjetiva — sujeito — "É necessário que compareçam." Objetiva direta — objeto direto — "Espero que compareçam." Objetiva indireta — objeto indireto — "Preciso de que compareçam." Completiva nominal — complemento nominal — "Tenho certeza de que comparecerão." Predicativa — predicativo — "Minha esperança é que compareçam." Apositiva — aposto — "Tenho um pedido: que compareçam." A classificação depende da função sintática exercida pela oração, não só da palavra que a introduz.

MÉTODO EM CINCO ETAPAS
"O servidor tinha certeza de que o processo seria concluído." 1) Oração subordinada: que o processo seria concluído. 2) Substituição: "O servidor tinha certeza disso." 3) Palavra que exige o complemento: certeza. 4) Função: completa o substantivo. 5) Classificação: completiva nominal. Outro: "O servidor informou que o processo foi concluído." — substituição "informou isso"; palavra: informou; função: objeto direto; objetiva direta.
Árvore de decisão: substituível por "isso" → substantiva. É sujeito? subjetiva. Completa verbo sem preposição? objetiva direta. Completa verbo com preposição? objetiva indireta. Completa nome com preposição? completiva nominal. Caracteriza o sujeito depois de verbo de ligação? predicativa. Explica um termo anterior? apositiva.

DIFERENÇAS COBRADAS
Objetiva direta × completiva nominal: "O candidato declarou que estava preparado." (completa o verbo) × "O candidato tinha certeza de que estava preparado." (completa o substantivo). Subjetiva × objetiva direta: "É importante que o candidato estude." (sujeito) × "O candidato sabe que precisa estudar." (objeto direto). Subjetiva × predicativa: "É fundamental que todos compareçam." × "O fundamental é que todos compareçam." Objetiva indireta × completiva nominal: "O candidato duvidou de que seria aprovado." (verbo) × "O candidato tinha dúvida de que seria aprovado." (nome). Apositiva × predicativa: "Meu desejo é que você seja aprovado." × "Tenho um desejo: que você seja aprovado."

PONTUAÇÃO E REESCRITA
Em regra, as substantivas não são separadas por vírgula do termo principal: "Espero que o resultado seja divulgado." "É necessário que todos compareçam." A apositiva vem após dois-pontos: "Tenho um pedido: que todos compareçam." Não use vírgula só porque há oração subordinada.
Reescrita por expressão nominal: "É necessário que os servidores compareçam." → "É necessário o comparecimento dos servidores." "O candidato afirmou que estava preparado." → "O candidato afirmou sua preparação." Nem toda transformação mantém exatamente o mesmo sentido: verifique sentido e correção.

PRINCIPAIS ERROS
Classificar só pela presença de que ou se; confundir complemento verbal com complemento nominal; confundir subjetiva com predicativa; confundir apositiva com predicativa; achar que toda oração iniciada por que é substantiva; ignorar a preposição exigida pelo verbo ou pelo nome; esquecer que uma oração inteira pode ser sujeito.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classificação das substantivas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Objetiva indireta × completiva nominal, subjetiva × predicativa e conjunção integrante.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: as seis classificações, o teste do isso, conjunção integrante e pontuação.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Identifico uma oração subordinada substantiva; uso o teste de substituição por "isso"; reconheço subjetiva, objetiva direta, objetiva indireta, completiva nominal, predicativa e apositiva; diferencio objetiva indireta de completiva nominal; diferencio conjunção integrante de pronome relativo. Os erros entram automaticamente no caderno de erros do app.

AJUSTE NO MATERIAL ORIGINAL
O exemplo de completiva nominal ligada a advérbio ("favoravelmente a que...") foi trocado por "independentemente de que o pedido fosse analisado", mais claro.

PRÓXIMO MÓDULO
Módulo 31 — orações subordinadas adjetivas: restritivas, explicativas, pronomes relativos, antecedente, efeitos de sentido da vírgula, pontuação e reescrita.
Marque este bloco como concluído para fechar o Módulo 30.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Em “É necessário que os candidatos apresentem os documentos”, a oração “que os candidatos apresentem os documentos” classifica-se como subordinada substantiva:',
   '{"A":"Objetiva direta.","B":"Objetiva indireta.","C":"Subjetiva.","D":"Predicativa.","E":"Apositiva."}'::jsonb,
   'C', 'Substituindo: "Isso é necessário": a oração é o sujeito.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O servidor informou que o processo estava concluído”, a oração “que o processo estava concluído” exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Complemento nominal.","E":"Predicativo."}'::jsonb,
   'B', 'Informou o quê? Que o processo estava concluído: objeto direto.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva objetiva indireta.',
   '{"A":"É importante que todos compareçam.","B":"O candidato afirmou que estudou.","C":"O servidor duvidou de que o documento fosse verdadeiro.","D":"A verdade é que o prazo terminou.","E":"Tenho um pedido: que todos compareçam."}'::jsonb,
   'C', '"Duvidar" exige "de": a oração completa o verbo com preposição.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “O candidato tinha certeza de que seria aprovado”, a oração “de que seria aprovado” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Completiva nominal.","E":"Predicativa."}'::jsonb,
   'D', 'Completa o substantivo "certeza".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “A verdade é que o processo foi concluído”, a oração “que o processo foi concluído” é:',
   '{"A":"Subjetiva.","B":"Predicativa.","C":"Objetiva direta.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'B', 'Depois do verbo de ligação "é", atribui conteúdo ao sujeito "a verdade".'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva apositiva.',
   '{"A":"É fundamental que todos estudem.","B":"Espero que todos estudem.","C":"Tenho um desejo: que todos sejam aprovados.","D":"O candidato sabe que precisa estudar.","E":"O servidor duvida de que haja tempo."}'::jsonb,
   'C', 'A oração, depois dos dois-pontos, explica o conteúdo de "um desejo".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “O juiz determinou que os documentos fossem apresentados”, a oração “que os documentos fossem apresentados” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Completiva nominal.","E":"Predicativa."}'::jsonb,
   'B', 'Determinou o quê? Isso: objeto direto, sem preposição.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que o “que” é conjunção integrante.',
   '{"A":"O servidor que chegou iniciou o atendimento.","B":"O documento que foi enviado estava correto.","C":"O candidato afirmou que conhecia o edital.","D":"A pessoa que estudou foi aprovada.","E":"O processo que estava parado voltou a tramitar."}'::jsonb,
   'C', 'Introduz oração substantiva e não retoma antecedente. Nas demais, "que" é pronome relativo.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “O servidor precisava de que todos colaborassem”, a oração “de que todos colaborassem” exerce função de:',
   '{"A":"Objeto direto.","B":"Sujeito.","C":"Complemento nominal.","D":"Objeto indireto.","E":"Predicativo."}'::jsonb,
   'D', '"Precisar" exige "de": objeto indireto.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração destacada completa um adjetivo.',
   '{"A":"O candidato declarou que estava preparado.","B":"O servidor tinha certeza de que venceria.","C":"O candidato estava consciente de que precisava revisar.","D":"É necessário que todos compareçam.","E":"A verdade é que o prazo terminou."}'::jsonb,
   'C', '"De que precisava revisar" completa o adjetivo "consciente".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “Convém que os candidatos cheguem cedo”, a oração “que os candidatos cheguem cedo” é:',
   '{"A":"Objetiva direta.","B":"Subjetiva.","C":"Objetiva indireta.","D":"Apositiva.","E":"Predicativa."}'::jsonb,
   'B', '"Isso convém": a oração é sujeito.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que há oração subordinada substantiva predicativa.',
   '{"A":"É importante que o servidor compareça.","B":"O servidor deseja que o processo termine.","C":"Meu desejo é que o processo termine.","D":"O servidor duvida de que o processo termine.","E":"O servidor tinha certeza de que terminaria."}'::jsonb,
   'C', 'Depois de "é", atribui conteúdo ao sujeito "meu desejo".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “Não sei se haverá atendimento amanhã”, a oração “se haverá atendimento amanhã” é:',
   '{"A":"Subordinada substantiva objetiva direta.","B":"Subordinada substantiva subjetiva.","C":"Subordinada substantiva objetiva indireta.","D":"Subordinada adjetiva restritiva.","E":"Subordinada adverbial temporal."}'::jsonb,
   'A', 'Completa o verbo "sei" sem preposição.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração é completiva nominal.',
   '{"A":"O candidato espera que o resultado seja divulgado.","B":"O servidor afirmou que o processo terminou.","C":"O juiz insistiu em que a audiência fosse realizada.","D":"Havia esperança de que o pedido fosse aceito.","E":"É possível que haja alteração."}'::jsonb,
   'D', 'Completa o substantivo "esperança". C é objetiva indireta; E, subjetiva.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em “Foi decidido que a prova seria aplicada em outra data”, a oração “que a prova seria aplicada em outra data” exerce função de:',
   '{"A":"Objeto direto.","B":"Predicativo.","C":"Sujeito.","D":"Aposto.","E":"Objeto indireto."}'::jsonb,
   'C', '"Isso foi decidido": a oração é sujeito.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração destacada exerce função de objeto indireto.',
   '{"A":"O candidato afirmou que estava pronto.","B":"O servidor perguntou se havia vagas.","C":"O funcionário insistiu em que o pedido fosse analisado.","D":"É provável que o resultado saia hoje.","E":"A verdade é que houve um erro."}'::jsonb,
   'C', '"Insistir em": objeto indireto.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “A preocupação dos servidores era que o prazo não fosse cumprido”, a oração “que o prazo não fosse cumprido” é:',
   '{"A":"Subjetiva.","B":"Predicativa.","C":"Objetiva direta.","D":"Completiva nominal.","E":"Apositiva."}'::jsonb,
   'B', 'Vem depois do verbo de ligação "era" e atribui conteúdo ao sujeito.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a classificação da oração está INCORRETA.',
   '{"A":"“É importante que compareçam.” — subjetiva.","B":"“Espero que compareçam.” — objetiva direta.","C":"“Preciso de que compareçam.” — objetiva indireta.","D":"“Tenho certeza de que comparecerão.” — objetiva indireta.","E":"“Meu desejo é que compareçam.” — predicativa."}'::jsonb,
   'D', 'Em D, "de que comparecerão" completa o substantivo "certeza": completiva nominal.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O servidor tinha uma preocupação: que todos recebessem os documentos”, a oração “que todos recebessem os documentos” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Apositiva.","E":"Predicativa."}'::jsonb,
   'D', 'Explica o conteúdo do termo anterior, "uma preocupação": aposto.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta corretamente a diferença entre objetiva indireta e completiva nominal.',
   '{"A":"A objetiva indireta completa um substantivo; a completiva nominal completa um verbo.","B":"Ambas completam sempre verbos transitivos diretos.","C":"A objetiva indireta completa um verbo com preposição; a completiva nominal completa um nome.","D":"A objetiva indireta funciona como sujeito; a completiva nominal como predicativo.","E":"Não há diferença sintática entre elas."}'::jsonb,
   'C', 'A diferença está no termo completado: verbo (objetiva indireta) ou nome (completiva nominal).'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “Foi determinado que os documentos fossem apresentados”, a oração “que os documentos fossem apresentados” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Predicativa.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'A', '"Isso foi determinado": a oração é sujeito.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O servidor perguntou se o documento estava correto”, a oração introduzida por “se” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Predicativa.","E":"Adjetiva restritiva."}'::jsonb,
   'B', '"Perguntou isso": objeto direto.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Insisto em que todos participem”, a oração “em que todos participem” é:',
   '{"A":"Objetiva direta.","B":"Objetiva indireta.","C":"Subjetiva.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'B', '"Insistir em": objeto indireto.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Havia necessidade de que todos comparecessem”, a oração “de que todos comparecessem” é:',
   '{"A":"Objetiva indireta.","B":"Subjetiva.","C":"Completiva nominal.","D":"Predicativa.","E":"Apositiva."}'::jsonb,
   'C', 'Completa o substantivo "necessidade".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O problema é que o prazo terminou”, a oração “que o prazo terminou” é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Predicativa.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'C', 'Atribui conteúdo ao sujeito "o problema", depois do verbo de ligação.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “Só havia uma alternativa: que o candidato aguardasse a próxima convocação”, a oração após os dois-pontos é:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Predicativa.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'D', 'Explica "uma alternativa": aposto.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “O candidato afirmou que estudou”, a palavra “que” é:',
   '{"A":"Pronome relativo.","B":"Conjunção integrante.","C":"Pronome interrogativo.","D":"Conjunção coordenativa.","E":"Advérbio."}'::jsonb,
   'B', 'Introduz oração substantiva objetiva direta e não retoma antecedente.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O servidor percebeu que havia um erro”, substituindo a oração por “isso” (“O servidor percebeu isso”), a oração exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Predicativo.","E":"Aposto."}'::jsonb,
   'B', '"Isso" é objeto direto de "percebeu".'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “O necessário é que o servidor compareça”, a oração “que o servidor compareça” é:',
   '{"A":"Subjetiva.","B":"Predicativa.","C":"Objetiva direta.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'B', 'Há sujeito nominal expresso ("o necessário"); a oração é predicativo do sujeito.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “O candidato tem necessidade de que o edital seja publicado”, a oração “de que o edital seja publicado” é:',
   '{"A":"Objetiva indireta.","B":"Objetiva direta.","C":"Completiva nominal.","D":"Subjetiva.","E":"Predicativa."}'::jsonb,
   'C', 'Completa o substantivo "necessidade".'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Espero, que o resultado seja divulgado.","B":"Espero que o resultado seja divulgado.","C":"Espero que, o resultado seja divulgado.","D":"Espero que o resultado, seja divulgado.","E":"Espero; que o resultado seja divulgado."}'::jsonb,
   'B', 'A substantiva objetiva direta não é separada do verbo por vírgula.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Em “Convém que o candidato revise o conteúdo”, a oração “que o candidato revise o conteúdo” é:',
   '{"A":"Objetiva direta.","B":"Subjetiva.","C":"Objetiva indireta.","D":"Apositiva.","E":"Predicativa."}'::jsonb,
   'B', '"Isso convém": sujeito oracional.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
