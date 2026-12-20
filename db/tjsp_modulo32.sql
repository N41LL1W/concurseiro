-- TJSP — Bloco I (Língua Portuguesa) — Módulo 32: orações subordinadas adverbiais (as nove classificações).
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 32 (Módulo 32).
delete from days where track = 'tjsp' and week = 101 and day_number = 32;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 32, 'Orações subordinadas adverbiais: causais, consecutivas, concessivas, condicionais, comparativas, conformativas, finais, temporais e proporcionais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceito, como identificar, causais e consecutivas', 30, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra a classificação gramatical e também a interpretação das relações de causa, consequência, condição, oposição, finalidade e tempo. Objetivos: identificar as adverbiais, reconhecer conjunções e locuções conjuntivas, diferenciar classificações parecidas, entender como a troca de conectivos altera o sentido, resolver questões de pontuação e reescrita.

O QUE SÃO
Orações que exercem função semelhante à de um advérbio, acrescentando circunstância à oração principal: causa, consequência, condição, concessão, comparação, conformidade, finalidade, tempo e proporção. "O servidor foi embora porque estava cansado." (1. O servidor foi embora; 2. porque estava cansado: causa). "Embora estivesse cansado, o servidor continuou trabalhando." (concessão).
Como identificar, perguntando qual relação a segunda oração estabelece com a primeira: por quê? (causa); com que resultado? (consequência); em que condição? (condição); apesar de quê? (concessão); em comparação com quê? (comparação); conforme o quê? (conformidade); com qual finalidade? (finalidade); quando? (tempo); à medida que o quê? (proporção). A técnica ajuda, mas não substitui a análise do contexto.

CAUSAIS
Causa ou motivo do fato da principal (por quê?). Conjunções e locuções: porque, como, já que, visto que, uma vez que, dado que, porquanto, pois que. "O candidato foi aprovado porque estudou bastante." "Como estava atrasado, o servidor saiu rapidamente." "A audiência foi adiada, visto que o juiz estava impossibilitado de comparecer."
Atenção ao COMO: "Como estava chovendo, a audiência foi adiada." (causal: porque estava chovendo) × "Faça como determina o regulamento." (conformativa: conforme determina) × "Ele trabalha como o irmão trabalhava." (comparativa). Nunca classifique pela conjunção isolada: analise o sentido.

CONSECUTIVAS
Consequência ou resultado, geralmente ligado a uma intensidade na principal. Estruturas: tão... que; tanto... que; tamanho... que; tal... que; de modo que; de maneira que; de forma que; de sorte que. "O candidato estudou tanto que conseguiu excelente resultado." "A situação era tão complicada que exigiu intervenção imediata." "O servidor explicou de tal maneira que todos compreenderam."
Causal × consecutiva: "O servidor faltou porque estava doente." (a doença é a causa) × "O servidor estava tão doente que precisou ser internado." (a internação é a consequência da intensidade). Causal apresenta o motivo; consecutiva apresenta o resultado. Pergunte: a oração explica por que algo aconteceu ou mostra o que aconteceu como resultado?$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Concessivas, condicionais e comparativas', 30, $$CONCESSIVAS
Ideia contrária à expectativa, que não impede a realização do fato da principal ("apesar de"). Conjunções: embora, ainda que, mesmo que, apesar de que, conquanto, posto que, se bem que, por mais que, por menos que, nem que. "Embora estivesse cansado, o candidato continuou estudando." "Ainda que a questão fosse difícil, o candidato conseguiu resolvê-la." "Mesmo que chova, a audiência será realizada."
Concessão × oposição: "Embora estivesse cansado, continuou trabalhando." (subordinada concessiva) × "Estava cansado, mas continuou trabalhando." (coordenada sindética adversativa). Ideias semelhantes, estruturas sintáticas diferentes; a banca explora isso.

CONDICIONAIS
Condição necessária para que o fato da principal aconteça ("caso isso aconteça"). Conjunções: se, caso, desde que, contanto que, salvo se, exceto se, a menos que, sem que e uma vez que (em certos contextos). "Se estudar diariamente, o candidato aumentará suas chances de aprovação." "Caso o documento esteja incompleto, o pedido será devolvido." "O servidor poderá participar da capacitação, desde que tenha autorização."
Cuidado com o SE: "Se houver necessidade, o prazo será prorrogado." (condicional) × "O servidor perguntou se o prazo seria prorrogado." (conjunção integrante; oração substantiva objetiva direta) × "Vendem-se imóveis." (partícula apassivadora).

COMPARATIVAS
Comparação entre elementos, características ou ações. Estruturas: como, assim como, tal como, mais... do que, menos... do que, tão... quanto, tanto... quanto, que (em certas comparações). "O candidato estudou mais do que seus colegas estudaram." "O servidor trabalha tão cuidadosamente quanto seu supervisor." "A prova foi mais difícil do que imaginávamos." O verbo da segunda oração costuma ficar oculto: "O candidato estudou mais do que o colega." (= do que o colega estudou).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Conformativas, finais, temporais e proporcionais', 30, $$CONFORMATIVAS
Conformidade, acordo ou adequação a regra, orientação, informação ou circunstância (conforme, de acordo com, segundo). Conjunções: conforme, como, segundo, consoante. "O procedimento foi realizado conforme determina o regulamento." "Como estabelece a legislação, o prazo deverá ser respeitado." "A decisão foi tomada segundo orientações superiores." Cuidado com o COMO: "Como estava doente, não compareceu." (causal) × "Como determina a legislação, o prazo deve ser respeitado." (conformativa).

FINAIS
Finalidade, objetivo ou intenção (para quê?). Conjunções e locuções: para que, a fim de que, porque (em certos usos), que (em certas construções). "O candidato revisou a matéria para que pudesse melhorar seu desempenho." "O servidor organizou os documentos a fim de que a conferência fosse facilitada." "O diretor convocou a reunião para que todos fossem informados."
Final × consecutiva: "O servidor organizou os documentos para que a conferência fosse facilitada." (finalidade: era o objetivo) × "O servidor organizou tão bem os documentos que a conferência foi facilitada." (consequência: foi o resultado).

TEMPORAIS
Momento em que ocorre o fato da principal (quando?). Conjunções e locuções: quando, enquanto, assim que, logo que, depois que, antes que, desde que (em certos contextos), mal, sempre que, todas as vezes que. "Quando chegou ao fórum, o servidor procurou seu setor." "Enquanto aguardava atendimento, o candidato revisou suas anotações." (simultaneidade) "Assim que a decisão foi publicada, o prazo começou a correr." "Enquanto" normalmente indica simultaneidade ("Enquanto estudava, ouvia música."), mas pode ter efeito de contraste ("Enquanto alguns trabalham, outros descansam."): o contexto orienta a classificação.

PROPORCIONAIS
Relação de proporcionalidade: a alteração de um elemento acompanha a do outro. Conjunções e locuções: à medida que, à proporção que, ao passo que, quanto mais... mais, quanto menos... menos, quanto maior... maior, quanto menor... menor. "À medida que estudava, o candidato compreendia melhor a matéria." "Quanto mais revisava, mais confiante ficava." "À proporção que o prazo diminuía, aumentava a preocupação dos candidatos."
Proporcional × temporal: "Enquanto estudava, o candidato fazia anotações." (temporal: simultaneidade) × "À medida que estudava, o candidato fazia mais anotações." (proporcional: o aumento do estudo acompanha o das anotações).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Quadro geral, pontuação, diferenças cobradas, substituição de conectivos e pegadinhas', 30, $$QUADRO GERAL
Causal (motivo): porque, já que, visto que, como. Consecutiva (resultado): tão... que, tanto... que, de modo que. Concessiva (contrariedade que não impede): embora, ainda que, mesmo que. Condicional (hipótese ou condição): se, caso, contanto que. Comparativa: como, mais que, tão quanto. Conformativa: conforme, segundo, como. Final (objetivo): para que, a fim de que. Temporal: quando, enquanto, assim que. Proporcional: à medida que, quanto mais... mais. Os conectivos não têm um único valor em todos os contextos: a classificação depende da relação efetivamente estabelecida.

PONTUAÇÃO
Anteposta: em geral, vírgula ("Quando chegou ao fórum, o servidor iniciou suas atividades." "Embora estivesse cansado, o candidato continuou estudando." "Se houver necessidade, o prazo será prorrogado."). Posposta: a vírgula depende de extensão, clareza e destaque; muitas vezes sem vírgula, quando integrada à principal ("O servidor saiu porque estava doente."; "O candidato foi aprovado, embora tivesse enfrentado dificuldades."). Intercalada: entre vírgulas ("O servidor, quando recebeu a informação, comunicou imediatamente o diretor."). Quadro: anteposta — vírgula normalmente obrigatória; posposta — em geral sem vírgula; intercalada — isolada por vírgulas. Não confunda com as adjetivas restritivas, que não são isoladas por vírgulas.

DIFERENÇAS QUE A BANCA EXPLORA
Causal × consecutiva ("O candidato foi aprovado porque estudou." × "O candidato estudou tanto que foi aprovado."). Concessiva × condicional ("Embora chova, a audiência será realizada." × "Se chover, a audiência será realizada em outro local."). Final × consecutiva ("revisou o documento para que não houvesse erros" × "revisou o documento tantas vezes que não encontrou erros"). Temporal × proporcional ("Enquanto o servidor trabalhava, o telefone tocou." × "À medida que o servidor trabalhava, acumulava experiência."). Conformativa × comparativa ("conforme determina a norma" × "como seu supervisor executava").

SUBSTITUIÇÃO DE CONECTIVOS
Porque → já que (causal); embora → ainda que (concessivo); se → caso (condicional); para que → a fim de que (final); conforme → segundo (conformativo); quando → assim que (temporal, com diferença de precisão); à medida que → à proporção que (proporcional); tão... que → tanto... que (consecutivo, conforme a construção). "Embora estivesse cansado, continuou estudando." → "Ainda que estivesse cansado, continuou estudando." (preserva a concessão). "Porque estava cansado, foi embora." → trocar por "embora" mudaria de causa para concessão. Exemplo: "Se estudar, será aprovado." (condição); "Embora estude, poderá não ser aprovado." (concessão); "Porque estudou, foi aprovado." (causa); "Para que seja aprovado, precisa estudar." (finalidade). Verifique a relação lógica, não só a semelhança.

PEGADINHAS AVANÇADAS
1) "Como": causal, conformativa ou comparativa. 2) "Se": condicional, integrante ou partícula apassivadora. 3) Nem toda oração com "que" é consecutiva: "Estudou tanto que foi aprovado." (consecutiva) × "Disse que foi aprovado." (substantiva objetiva direta). 4) Concessiva não é adversativa. 5) Finalidade não é consequência. 6) A conjunção muda de valor conforme o contexto: compreenda a relação antes de classificar.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classificação das adverbiais', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Valores de como e se, pontuação e substituição de conectivos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Causa × consequência, proporção, finalidade e classificação em sequência.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: as nove classificações, concessão × oposição, pontuação e substituição por "caso".$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Associações, checklist e próximo módulo', 8, $$ASSOCIAÇÕES PARA MEMORIZAR
Porque, já que, visto que: causa. Tão... que, tanto... que: consequência. Embora, ainda que, mesmo que: concessão. Se, caso, contanto que: condição. Mais... do que, tão... quanto: comparação. Conforme, segundo: conformidade. Para que, a fim de que: finalidade. Quando, enquanto, assim que: tempo. À medida que, quanto mais... mais: proporção.

CHECKLIST
Identifico as nove classificações; diferencio causa de consequência, concessão de oposição, condição de concessão, finalidade de consequência e conformidade de comparação; reconheço relações temporais e proporcionais; identifico os valores de "como" e "se"; aplico a pontuação; reconheço substituições de conectivos sem alteração indevida do sentido. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 33 — orações reduzidas: infinitivo, gerúndio e particípio; desenvolvimento e classificação. Encerra a Parte 4 (sintaxe e análise sintática); a Parte 5 trata de sintaxe aplicada e construção textual.
Marque este bloco como concluído para fechar o Módulo 32.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Em “O candidato foi aprovado porque estudou diariamente”, a oração “porque estudou diariamente” expressa:',
   '{"A":"Condição.","B":"Consequência.","C":"Causa.","D":"Concessão.","E":"Finalidade."}'::jsonb,
   'C', 'Apresenta o motivo da aprovação.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração subordinada adverbial consecutiva.',
   '{"A":"Embora estivesse cansado, continuou trabalhando.","B":"Estudou tanto que conseguiu a aprovação.","C":"Se estudar, poderá ser aprovado.","D":"Quando chegou, iniciou a prova.","E":"Estudou para que fosse aprovado."}'::jsonb,
   'B', '"Tanto... que" introduz o resultado da intensidade.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “Embora estivesse doente, o servidor compareceu ao trabalho”, a oração “Embora estivesse doente” é:',
   '{"A":"Causal.","B":"Condicional.","C":"Consecutiva.","D":"Concessiva.","E":"Conformativa."}'::jsonb,
   'D', 'A doença seria um obstáculo, mas não impediu o comparecimento.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada expressa condição.',
   '{"A":"Como estava atrasado, saiu rapidamente.","B":"Caso o documento esteja incompleto, será devolvido.","C":"Embora estivesse atrasado, compareceu.","D":"O servidor saiu quando terminou o expediente.","E":"Estudou tanto que foi aprovado."}'::jsonb,
   'B', '"Caso" introduz condição.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “O servidor agiu conforme determina o regulamento”, a oração “conforme determina o regulamento” é:',
   '{"A":"Causal.","B":"Comparativa.","C":"Conformativa.","D":"Consecutiva.","E":"Temporal."}'::jsonb,
   'C', 'Expressa conformidade com o regulamento.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que expressa finalidade.',
   '{"A":"O candidato estudou porque desejava aprovação.","B":"O candidato estudou tanto que foi aprovado.","C":"O candidato estudou para que pudesse ser aprovado.","D":"Embora estudasse, não foi aprovado.","E":"Se estudasse, seria aprovado."}'::jsonb,
   'C', '"Para que" indica o objetivo.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “Quando a audiência terminou, os servidores organizaram os documentos”, a oração inicial é:',
   '{"A":"Temporal.","B":"Causal.","C":"Final.","D":"Concessiva.","E":"Comparativa."}'::jsonb,
   'A', 'Indica o momento da organização dos documentos.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta relação de proporcionalidade.',
   '{"A":"Se o prazo terminar, o processo será arquivado.","B":"Embora o prazo fosse curto, o trabalho foi concluído.","C":"À medida que o prazo diminuía, aumentava a preocupação.","D":"O prazo terminou porque houve atraso.","E":"O prazo era tão curto que impediu a conclusão."}'::jsonb,
   'C', '"À medida que" expressa proporção entre dois processos.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “Como estava chovendo, a audiência foi adiada”, a conjunção “como” expressa:',
   '{"A":"Comparação.","B":"Conformidade.","C":"Causa.","D":"Concessão.","E":"Finalidade."}'::jsonb,
   'C', 'Equivale a "porque estava chovendo".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “O procedimento foi realizado como determina a legislação”, a conjunção “como” expressa:',
   '{"A":"Causa.","B":"Conformidade.","C":"Consequência.","D":"Condição.","E":"Tempo."}'::jsonb,
   'B', 'Equivale a "conforme determina a legislação".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração é subordinada adverbial comparativa.',
   '{"A":"Trabalhou tanto que adoeceu.","B":"Trabalhou para que fosse promovido.","C":"Trabalhou mais do que seu colega trabalhava.","D":"Trabalhou porque precisava de dinheiro.","E":"Embora trabalhasse, não foi promovido."}'::jsonb,
   'C', '"Mais do que" estabelece comparação.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A oração “Se houver necessidade, o prazo será prorrogado” expressa:',
   '{"A":"Concessão.","B":"Condição.","C":"Causa.","D":"Finalidade.","E":"Conformidade."}'::jsonb,
   'B', '"Se" introduz condição.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada é concessiva.',
   '{"A":"Já que estava doente, faltou.","B":"Tão cansado estava que adormeceu.","C":"Ainda que fosse difícil, resolveu a questão.","D":"Quando chegou, foi atendido.","E":"Para que estudasse, recebeu material."}'::jsonb,
   'C', '"Ainda que" é conjunção concessiva.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “O candidato revisou a matéria a fim de que evitasse erros”, a oração “a fim de que evitasse erros” expressa:',
   '{"A":"Consequência.","B":"Finalidade.","C":"Causa.","D":"Conformidade.","E":"Comparação."}'::jsonb,
   'B', 'Indica o objetivo da revisão.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada adverbial está corretamente classificada.',
   '{"A":"“Porque estava doente” — concessiva.","B":"“Embora estivesse doente” — causal.","C":"“Assim que chegou” — temporal.","D":"“Para que estudasse” — consecutiva.","E":"“Caso compareça” — conformativa."}'::jsonb,
   'C', '"Assim que" é locução temporal.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O servidor explicou tão claramente que todos compreenderam”, a oração introduzida por “que” é:',
   '{"A":"Causal.","B":"Consecutiva.","C":"Condicional.","D":"Conformativa.","E":"Final."}'::jsonb,
   'B', '"Tão... que" expressa consequência.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “se” introduz oração subordinada adverbial condicional.',
   '{"A":"O servidor perguntou se haveria expediente.","B":"Não se sabe se o documento foi enviado.","C":"Se o sistema voltar, o atendimento será retomado.","D":"Vendem-se formulários no setor.","E":"O candidato não sabia se deveria esperar."}'::jsonb,
   'C', 'Introduz condição para a retomada do atendimento. Em A, B e E é conjunção integrante; em D, partícula apassivadora.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “Enquanto aguardava atendimento, o candidato revisava as anotações”, a oração inicial é:',
   '{"A":"Proporcional.","B":"Concessiva.","C":"Temporal.","D":"Causal.","E":"Consecutiva."}'::jsonb,
   'C', 'Indica simultaneidade das ações.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração adverbial está anteposta à principal e corretamente pontuada.',
   '{"A":"O servidor, saiu quando terminou o expediente.","B":"Quando terminou o expediente o servidor, saiu.","C":"Quando terminou o expediente, o servidor saiu.","D":"O servidor saiu, quando terminou, o expediente.","E":"Quando, terminou o expediente o servidor saiu."}'::jsonb,
   'C', 'A oração anteposta é seguida de vírgula, sem separar sujeito e verbo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'A substituição de “Embora estivesse cansado” por “Ainda que estivesse cansado” preserva:',
   '{"A":"A relação causal.","B":"A relação consecutiva.","C":"A relação concessiva.","D":"A relação condicional.","E":"A relação temporal."}'::jsonb,
   'C', 'As duas conjunções são concessivas.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração destacada NÃO expressa causa.',
   '{"A":"Como estava doente, faltou.","B":"Não compareceu porque estava doente.","C":"Faltou, já que estava doente.","D":"Estava tão doente que precisou de atendimento.","E":"Visto que estava doente, permaneceu em casa."}'::jsonb,
   'D', 'Em D, "que precisou de atendimento" é consequência.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Quanto mais estudava, mais compreendia a matéria”, a relação estabelecida é:',
   '{"A":"Temporal.","B":"Comparativa apenas.","C":"Proporcional.","D":"Consecutiva.","E":"Concessiva."}'::jsonb,
   'C', '"Quanto mais... mais" expressa proporção.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada expressa consequência, e não finalidade.',
   '{"A":"Organizou os documentos para que fossem conferidos.","B":"Fez silêncio a fim de que a reunião prosseguisse.","C":"Estudou tanto que conseguiu resolver todas as questões.","D":"Saiu mais cedo para que chegasse no horário.","E":"Revisou o texto para que não houvesse erros."}'::jsonb,
   'C', '"Tanto... que" apresenta resultado. As demais expressam objetivo.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “O servidor cumpriu as determinações, conforme havia sido orientado”, a oração introduzida por “conforme” é:',
   '{"A":"Causal.","B":"Conformativa.","C":"Concessiva.","D":"Temporal.","E":"Comparativa."}'::jsonb,
   'B', 'Indica conformidade com a orientação recebida.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta, respectivamente, uma oração causal, uma concessiva e uma condicional.',
   '{"A":"Porque estava cansado, saiu; embora chovesse, saiu; se houver tempo, voltará.","B":"Embora estivesse cansado, saiu; porque choveu, faltou; quando chegar, avisará.","C":"Se estudar, passará; porque estudou, passou; embora estudasse, passou.","D":"Quando chegou, saiu; caso chova, ficará; para que estude, descansará.","E":"Como determina a norma, agiu; tão cansado que dormiu; embora chova, sairá."}'::jsonb,
   'A', 'Porque (causa), embora (concessão), se (condição), nessa ordem.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O servidor foi embora porque estava cansado”, a oração “porque estava cansado” é:',
   '{"A":"Adverbial causal.","B":"Adverbial consecutiva.","C":"Adverbial concessiva.","D":"Coordenada explicativa.","E":"Adverbial final."}'::jsonb,
   'A', 'Indica a causa do fato (a saída).'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “A situação era tão complicada que exigiu intervenção imediata”, a oração “que exigiu intervenção imediata” é:',
   '{"A":"Causal.","B":"Consecutiva.","C":"Condicional.","D":"Final.","E":"Temporal."}'::jsonb,
   'B', 'Apresenta o resultado da intensidade (tão complicada).'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “Ainda que a questão fosse difícil, o candidato conseguiu resolvê-la”, a oração inicial é:',
   '{"A":"Condicional.","B":"Concessiva.","C":"Causal.","D":"Final.","E":"Conformativa."}'::jsonb,
   'B', 'A dificuldade não impediu a resolução.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Caso o documento esteja incompleto, o pedido será devolvido”, a oração inicial é:',
   '{"A":"Concessiva.","B":"Condicional.","C":"Causal.","D":"Temporal.","E":"Comparativa."}'::jsonb,
   'B', '"Caso" introduz condição.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “O candidato estudou mais do que o colega”, a expressão “do que o colega” corresponde a uma oração:',
   '{"A":"Adverbial comparativa, com verbo oculto.","B":"Adverbial consecutiva.","C":"Adverbial final.","D":"Adverbial temporal.","E":"Substantiva subjetiva."}'::jsonb,
   'A', 'Equivale a "do que o colega estudou".'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Como estabelece a legislação, o prazo deverá ser respeitado”, a conjunção “como” expressa:',
   '{"A":"Causa.","B":"Conformidade.","C":"Comparação.","D":"Condição.","E":"Concessão."}'::jsonb,
   'B', 'Equivale a "conforme estabelece a legislação".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “O diretor convocou a reunião para que todos fossem informados”, a oração “para que todos fossem informados” é:',
   '{"A":"Causal.","B":"Consecutiva.","C":"Final.","D":"Concessiva.","E":"Temporal."}'::jsonb,
   'C', 'Expressa a finalidade da convocação.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Assim que a decisão foi publicada, o prazo começou a correr”, a oração inicial é:',
   '{"A":"Causal.","B":"Temporal.","C":"Proporcional.","D":"Condicional.","E":"Final."}'::jsonb,
   'B', 'Marca o momento em que o prazo começou.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “Quanto mais revisava, mais confiante ficava”, a relação é:',
   '{"A":"Temporal.","B":"Proporcional.","C":"Causal.","D":"Concessiva.","E":"Final."}'::jsonb,
   'B', 'A revisão e a confiança aumentam juntas.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “Estava cansado, mas continuou trabalhando”, a oração introduzida por “mas” é:',
   '{"A":"Subordinada adverbial concessiva.","B":"Coordenada sindética adversativa.","C":"Subordinada adverbial causal.","D":"Coordenada sindética conclusiva.","E":"Subordinada substantiva."}'::jsonb,
   'B', 'Com "mas", a relação é de coordenação (oposição), e não de subordinação concessiva.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Quando chegou ao fórum o servidor, iniciou suas atividades.","B":"Quando chegou ao fórum, o servidor iniciou suas atividades.","C":"Quando chegou, ao fórum o servidor iniciou suas atividades.","D":"Quando chegou ao fórum o servidor iniciou, suas atividades.","E":"Quando, chegou ao fórum o servidor iniciou suas atividades."}'::jsonb,
   'B', 'A temporal anteposta é seguida de vírgula.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'A conjunção “se” de “Se estudar, será aprovado” pode ser substituída, preservando a relação de sentido, por:',
   '{"A":"Caso.","B":"Embora.","C":"Porque.","D":"Para que.","E":"Conforme."}'::jsonb,
   'A', '"Caso" também é conjunção condicional.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
