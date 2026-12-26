-- TJSP — Bloco I (Língua Portuguesa) — Módulo 34: valores e funções das conjunções (início da Parte 5 — sintaxe aplicada e construção textual).
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 34 (Módulo 34).
delete from days where track = 'tjsp' and week = 101 and day_number = 34;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 34, 'Valores e funções das conjunções: causa, consequência, condição, concessão, oposição, conclusão e finalidade')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conjunções, causa e consequência', 25, $$POR QUE ESTE MÓDULO IMPORTA
Conjunções são palavras invariáveis que conectam orações ou termos semelhantes, estabelecendo relações sintáticas e semânticas. O foco é compreender como estabelecem relações de sentido entre orações e ideias: conteúdo central para questões de identificação de sentido, substituição de conectivos e reescrita sem alteração de significado. Retoma os Módulos 29 e 32 com foco em interpretação.
"O candidato estudou e resolveu exercícios." (adição). "O candidato estudou, mas não resolveu exercícios." (oposição). "O candidato estudou porque queria ser aprovado." (causa). "O candidato estudou para que pudesse ser aprovado." (finalidade). Não basta decorar uma lista: uma mesma palavra pode ter valores diferentes conforme o contexto.

CAUSA
Motivo ou razão de um acontecimento. Conjunções e locuções: porque, já que, visto que, uma vez que, como, porquanto, dado que, pois (em certos contextos). "O candidato foi aprovado porque estudou bastante." "Já que estava preparado, realizou a prova com tranquilidade." "O servidor não compareceu, visto que estava doente." "Como não havia documentos suficientes, o pedido foi indeferido." (o "como" causal normalmente inicia a oração.)
Causa × explicação: "O chão ficou molhado porque choveu." (causa: a chuva explica o fato) × "Feche a janela, porque está chovendo." (explicação: justifica a ordem). A diferença está na relação lógica, não na palavra. Pegadinha: não classifique toda oração com "porque" como causal; veja se apresenta a causa de um fato ou justifica uma afirmação, ordem ou conselho.

CONSEQUÊNCIA
Resultado de uma ação, situação ou intensidade, muitas vezes em estruturas correlativas. Tão... que; tanto... que; tamanho... que; tal... que; de modo que; de maneira que; de forma que. "O candidato estudou tanto que conseguiu excelente resultado." "A prova estava tão difícil que muitos candidatos não terminaram." "O servidor explicou de tal maneira que todos compreenderam."
Causa × consequência: "O candidato foi aprovado porque estudou." (o estudo é o motivo da aprovação) × "O candidato estudou tanto que foi aprovado." (a aprovação é resultado da intensidade do estudo).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Condição, concessão e oposição', 30, $$CONDIÇÃO
Hipótese ou circunstância necessária para que outro fato aconteça. Conjunções: se, caso, desde que, contanto que, a menos que, salvo se, sem que (em certos contextos). "Se estudar, terá mais chances de aprovação." "Caso seja convocado, deverá apresentar os documentos." "Será aprovado desde que alcance a pontuação mínima." "Poderá participar, contanto que cumpra os requisitos." "Não haverá alteração, a menos que surja uma nova determinação."
Correlação verbal: se + presente do indicativo ("Se estudo, aprendo."); se + futuro do subjuntivo ("Se estudar, aprenderá."); se + imperfeito do subjuntivo ("Se estudasse, aprenderia."); se + mais-que-perfeito do subjuntivo ("Se tivesse estudado, teria aprendido."). Assim: "Se eu estudar, serei aprovado." / "Se eu estudasse, seria aprovado." / "Se eu tivesse estudado, teria sido aprovado." A troca inadequada dos tempos prejudica a correção e altera o sentido.
"Desde que": condição ("Você poderá participar, desde que apresente os documentos." = contanto que) ou tempo ("Não o vejo desde que me mudei." = a partir do momento em que). O contexto decide.

CONCESSÃO
Circunstância contrária à expectativa, que não impede a realização do fato principal. Conjunções: embora, ainda que, mesmo que, conquanto, se bem que, apesar de que, posto que, por mais que, não obstante. "Embora estivesse cansado, continuou estudando." "Ainda que chova, a prova será realizada." "Mesmo que tenha dificuldades, não desistirá." "Por mais que estude, ainda precisa revisar alguns assuntos." Estar cansado poderia levar a parar os estudos; isso não aconteceu: quebra de expectativa.
Concessão × oposição: "O candidato estudou, mas não conseguiu aprovação." (conjunção coordenativa adversativa; une orações coordenadas) × "Embora tenha estudado, o candidato não conseguiu aprovação." (conjunção subordinativa concessiva; introduz oração subordinada adverbial). As duas apresentam contraste, mas a classificação sintática é diferente. Não confunda a relação semântica de oposição com a classificação sintática da conjunção.

OPOSIÇÃO (ADVERSIDADE)
Contraste, ressalva ou quebra de expectativa. Mas, porém, contudo, todavia, entretanto, no entanto, não obstante. "O candidato estudou, mas não passou." "A prova era extensa; porém, estava dentro do conteúdo previsto." "O servidor apresentou os documentos; contudo, o pedido foi indeferido." "A medida parecia adequada; entretanto, não resolveu o problema."
Posição: "mas" costuma iniciar a oração; as demais podem se deslocar ("Estudou bastante, porém não conseguiu a aprovação." / "Estudou bastante; não conseguiu, porém, a aprovação." / "Estudou bastante; não conseguiu a aprovação, entretanto."). A pontuação respeita a estrutura. Mas × embora: o sentido de contraste é semelhante, mas a construção gramatical muda; na reescrita, observe a organização das orações e os tempos verbais.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Conclusão, finalidade e conjunções com mais de um valor', 30, $$CONCLUSÃO
Ideia que decorre logicamente das informações anteriores. Portanto, logo, por conseguinte, assim, então, por isso, pois (em certas posições). "O candidato cumpriu todos os requisitos; portanto, poderá participar." "A documentação está incompleta; logo, o pedido não poderá ser deferido." "O servidor não apresentou justificativa; por conseguinte, deverá prestar esclarecimentos." "O prazo terminou; assim, não será possível realizar a inscrição."
"Pois": explicativo ou causal ("Não saia agora, pois está chovendo.") ou conclusivo, deslocado e entre vírgulas ("O candidato estudou muito; será, pois, aprovado." = portanto). A posição é uma pista, não regra absoluta: considere o contexto.

FINALIDADE
Objetivo ou propósito da ação. Para que; a fim de que; que (em certos contextos); para + infinitivo; a fim de + infinitivo. "O candidato estudou para que pudesse ser aprovado." "O servidor organizou os documentos a fim de que fossem analisados." "A administração publicou o aviso para informar os interessados." "O funcionário compareceu a fim de resolver o problema."
Finalidade × consequência: "O servidor explicou novamente para que todos compreendessem." (finalidade: compreender é o objetivo) × "O servidor explicou tão bem que todos compreenderam." (consequência: compreender é o resultado).

CONJUNÇÕES COM MAIS DE UM VALOR
COMO: causal ("Como estava doente, faltou." = já que), comparativo ("Ele trabalha como o irmão trabalha."), conformativo ("Fiz como você recomendou." = conforme). SE: condicional ("Se estudar, será aprovado."), integrante ("Não sei se ele virá." "O candidato perguntou se havia vagas." — oração substantiva objetiva direta, sem ideia de condição). QUE: conjunção integrante ("Espero que você passe." "Pedi que aguardasse."), consecutivo ("Estudou tanto que passou."), explicativo ("Faça silêncio, que a prova começou."), pronome relativo ("O livro que comprei é excelente." — retoma "livro"; não confundir com a integrante).
E: normalmente adição ("O servidor abriu o processo e conferiu os documentos."); o contexto pode sugerir contraste ("Ele se esforçou muito e não conseguiu o resultado esperado.") ou consequência ("Você não estudou, e não será aprovado."). A classificação tradicional continua aditiva; a banca pode explorar a diferença entre classificação gramatical e efeito de sentido.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Substituição de conectivos, modos verbais, pontuação e quadro geral', 25, $$SUBSTITUIÇÃO SEM ALTERAR O SENTIDO
Três passos: 1) identifique a relação lógica; 2) procure uma conjunção que estabeleça a mesma relação; 3) verifique se a substituição preserva a correção gramatical e a estrutura verbal. Exemplos: "Como estava cansado, descansou." → "Já que estava cansado, descansou." "Embora estivesse cansado, continuou." → "Ainda que estivesse cansado, continuou." "Estudou muito, portanto passou." → "Estudou muito, logo passou." "Caso chova, não sairemos." → "Se chover, não sairemos." "Estudou para que fosse aprovado." → "Estudou a fim de que fosse aprovado."
Cuidado: "Embora estivesse doente, compareceu." (concessão) × "Porque estava doente, compareceu." (causa): a troca muda a relação lógica. "Estudou tanto que foi aprovado." (consequência) × "Estudou muito para que fosse aprovado." (finalidade).

CORRELAÇÃO COM OS MODOS VERBAIS
Causa: "Como estava cansado, descansou." Condição: "Se estudar, será aprovado." Concessão: "Embora esteja cansado, continuará." Finalidade: "Estudou para que fosse aprovado." Tempo: "Quando terminar, avisará." O subjuntivo é frequente em hipótese, possibilidade, concessão e finalidade: "Embora esteja preparado...", "Caso seja aprovado...", "Para que possa participar...", "Ainda que tenha estudado...".

PONTUAÇÃO
Subordinada adverbial anteposta: vírgula ("Embora estivesse cansado, continuou estudando." "Se houver necessidade, o prazo será prorrogado." "Como não havia documentos, o pedido foi indeferido."). Posposta: a vírgula pode ser dispensada ("Continuou estudando embora estivesse cansado." "O prazo será prorrogado se houver necessidade." "O pedido foi indeferido porque faltavam documentos."). Adversativas: vírgula antes ("Estudou bastante, mas não passou." "A documentação estava correta, porém o prazo havia terminado."). Conclusivas: "O prazo terminou; portanto, não haverá prorrogação." Deslocada: "O servidor deverá, portanto, apresentar os documentos." "Estudou bastante; será, pois, aprovado." (isolado por vírgulas).

QUADRO GERAL
Causa: porque, já que, visto que, como. Consequência: tão... que, tanto... que, de modo que. Condição: se, caso, desde que, contanto que. Concessão: embora, ainda que, mesmo que, conquanto. Oposição: mas, porém, contudo, entretanto. Conclusão: portanto, logo, assim, por conseguinte. Finalidade: para que, a fim de que.
Estratégia: causa — por qual motivo?; consequência — qual foi o resultado?; condição — em qual hipótese?; concessão — apesar de quê?; oposição — qual é o contraste?; conclusão — o que se conclui?; finalidade — com qual objetivo?$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Relações de sentido', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Substituição de conectivos, pois, desde que e reescrita.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Relações semânticas, substituições que alteram a lógica, como causal e conectivos corretos.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: causa × explicação, correlação verbal, desde que, valor de e, que explicativo e as sete relações.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Revisão final e próximo módulo', 8, $$REVISÃO FINAL
Identifico conjunções causais e consecutivas; diferencio condição de concessão; reconheço oposição e conclusão; identifico finalidade; diferencio concessão de oposição; identifico os diferentes sentidos de "como", "se", "que" e "pois"; substituo conectivos sem alterar a relação lógica; reconheço os efeitos dos conectivos na construção do texto; aplico a pontuação. Os erros entram automaticamente no caderno de erros do app.

AJUSTE NO MATERIAL ORIGINAL
O exemplo "Há muito que não o vejo" (apresentado como "temporal") foi retirado, por ser discutível; o "que" explicativo e o consecutivo seguem com exemplos claros.

PRÓXIMO MÓDULO
Módulo 35 — pronomes relativos e suas funções sintáticas: que, quem, cujo, onde, o qual e suas flexões; antecedente, função sintática dentro da oração, regência e substituição.
Marque este bloco como concluído para fechar o Módulo 34.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “Como não havia documentos suficientes, o pedido foi indeferido”, a conjunção “como” estabelece relação de:',
   '{"A":"Aditividade","B":"Causa","C":"Concessão","D":"Conclusão","E":"Finalidade"}'::jsonb,
   'B', 'Equivale a "já que não havia documentos suficientes".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O candidato estudou tanto que conseguiu excelente resultado”, a oração introduzida por “que” expressa:',
   '{"A":"Finalidade","B":"Condição","C":"Consequência","D":"Concessão","E":"Explicação"}'::jsonb,
   'C', '"Tanto... que" introduz o resultado da intensidade.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjunção estabelece sentido de condição.',
   '{"A":"Embora estivesse cansado, continuou.","B":"Como estava atrasado, correu.","C":"Se houver vagas, farei a inscrição.","D":"Estudou bastante, portanto passou.","E":"Saiu cedo para que chegasse a tempo."}'::jsonb,
   'C', '"Se" introduz a condição para a inscrição.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “Embora estivesse preparado, o candidato ficou nervoso”, a oração destacada expressa:',
   '{"A":"Causa","B":"Concessão","C":"Consequência","D":"Finalidade","E":"Conclusão"}'::jsonb,
   'B', 'Circunstância contrária à expectativa, que não impediu o fato principal.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que “mas” apresenta valor adversativo.',
   '{"A":"O servidor abriu o processo e conferiu os dados.","B":"O candidato estudou, mas não foi aprovado.","C":"Se estudar, será aprovado.","D":"Como estava cansado, descansou.","E":"Estudou para que fosse aprovado."}'::jsonb,
   'B', '"Mas" marca oposição à expectativa.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “O prazo terminou; portanto, não serão aceitas novas inscrições”, o conectivo destacado expressa:',
   '{"A":"Causa","B":"Condição","C":"Conclusão","D":"Concessão","E":"Finalidade"}'::jsonb,
   'C', '"Portanto" introduz a conclusão.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que há relação de finalidade.',
   '{"A":"Faltou porque estava doente.","B":"Embora estivesse doente, compareceu.","C":"Se estivesse doente, faltaria.","D":"Compareceu para que pudesse esclarecer os fatos.","E":"Estava tão doente que precisou faltar."}'::jsonb,
   'D', '"Para que" indica o objetivo do comparecimento.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “Caso seja convocado, deverá apresentar os documentos”, a expressão “caso” pode ser substituída, sem alteração essencial do sentido, por:',
   '{"A":"Embora","B":"Porque","C":"Se","D":"Portanto","E":"Conquanto"}'::jsonb,
   'C', '"Caso" e "se" são conjunções condicionais.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que “como” apresenta valor conformativo.',
   '{"A":"Como estava chovendo, ficou em casa.","B":"Trabalha como o irmão trabalha.","C":"Fiz o relatório como você orientou.","D":"Como não estudou, foi reprovado.","E":"Era tão dedicado como o colega."}'::jsonb,
   'C', 'Equivale a "conforme você orientou". A e D: causal; B e E: comparativo.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Na frase “Não sei se o servidor comparecerá”, o termo “se” é:',
   '{"A":"Conjunção subordinativa condicional","B":"Conjunção subordinativa concessiva","C":"Conjunção integrante","D":"Pronome reflexivo","E":"Conjunção coordenativa adversativa"}'::jsonb,
   'C', 'Introduz oração substantiva objetiva direta, sem ideia de condição.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição preserva o sentido concessivo.',
   '{"A":"Embora estivesse cansado → Porque estava cansado","B":"Ainda que estivesse cansado → Mesmo que estivesse cansado","C":"Embora estivesse cansado → Portanto estava cansado","D":"Ainda que estivesse cansado → Para que estivesse cansado","E":"Embora estivesse cansado → Caso estivesse cansado"}'::jsonb,
   'B', '"Ainda que" e "mesmo que" são concessivas.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O servidor não apresentou os documentos, pois o prazo já havia terminado”, o conectivo “pois” introduz, no contexto, uma ideia de:',
   '{"A":"Finalidade","B":"Explicação ou causa","C":"Conclusão deslocada","D":"Condição","E":"Concessão"}'::jsonb,
   'B', 'Justifica a falta de apresentação dos documentos.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a frase em que “pois” apresenta valor conclusivo.',
   '{"A":"Não saia, pois está chovendo.","B":"Estude, pois a prova será difícil.","C":"O prazo terminou; não será, pois, prorrogado.","D":"Não compareceu, pois estava doente.","E":"Feche a porta, pois há barulho."}'::jsonb,
   'C', '"Pois" deslocado, entre vírgulas, equivalente a "portanto".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “Por mais que se esforce, ainda comete erros”, a oração destacada expressa:',
   '{"A":"Condição","B":"Causa","C":"Concessão","D":"Consequência","E":"Finalidade"}'::jsonb,
   'C', '"Por mais que" é locução concessiva.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que “desde que” apresenta sentido temporal.',
   '{"A":"Você poderá participar desde que apresente os documentos.","B":"A inscrição será aceita desde que cumpra os requisitos.","C":"Não o vejo desde que me mudei.","D":"Será convocado desde que alcance a nota mínima.","E":"O pedido será deferido desde que esteja completo."}'::jsonb,
   'C', 'Indica o ponto de partida no tempo. Nas demais, expressa condição.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O candidato estudou para que fosse aprovado”, a oração subordinada expressa:',
   '{"A":"Consequência","B":"Finalidade","C":"Causa","D":"Condição","E":"Concessão"}'::jsonb,
   'B', 'A aprovação é o objetivo do estudo.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjunção “que” apresenta valor consecutivo.',
   '{"A":"Espero que você compareça.","B":"O livro que comprei chegou.","C":"Estava tão cansado que dormiu imediatamente.","D":"Pedi que aguardasse.","E":"Afirmou que estava preparado."}'::jsonb,
   'C', '"Tão... que" expressa consequência. A, D e E: integrante; B: pronome relativo.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'A frase “Estudou bastante, mas não foi aprovado” pode ser reescrita, mantendo o contraste, com oração subordinada concessiva, como:',
   '{"A":"Porque estudou bastante, não foi aprovado.","B":"Embora tenha estudado bastante, não foi aprovado.","C":"Para que estudasse bastante, não foi aprovado.","D":"Se estudasse bastante, não seria aprovado.","E":"Estudou tanto que não foi aprovado."}'::jsonb,
   'B', '"Embora" mantém o contraste, agora em subordinação concessiva.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que o conectivo estabelece relação de consequência, e não de finalidade.',
   '{"A":"Organizou os arquivos para que fossem encontrados.","B":"Estudou a fim de que fosse aprovado.","C":"Explicou novamente para que todos entendessem.","D":"Falou tão baixo que ninguém ouviu.","E":"Compareceu para resolver o problema."}'::jsonb,
   'D', '"Tão... que": resultado. As demais indicam objetivo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “A documentação estava incompleta; por conseguinte, o pedido foi devolvido”, a expressão destacada equivale a:',
   '{"A":"Embora","B":"Portanto","C":"Desde que","D":"Porque","E":"Para que"}'::jsonb,
   'B', '"Por conseguinte" é conclusiva, como "portanto".'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa cuja relação semântica está corretamente identificada.',
   '{"A":"“Embora estivesse cansado” — causa.","B":"“Se houver vagas” — concessão.","C":"“Para que seja aprovado” — finalidade.","D":"“Tanto que passou” — condição.","E":"“Portanto será convocado” — oposição."}'::jsonb,
   'C', '"Para que" indica finalidade. As demais estão trocadas.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em qual alternativa a substituição do conectivo altera a relação lógica original?',
   '{"A":"Já que faltavam documentos → Como faltavam documentos.","B":"Embora estivesse cansado → Ainda que estivesse cansado.","C":"Caso seja aprovado → Se for aprovado.","D":"Estudou tanto que passou → Estudou para que passasse.","E":"Portanto foi convocado → Logo foi convocado."}'::jsonb,
   'D', 'De consequência passa a finalidade.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração introduzida por “como” é causal.',
   '{"A":"O servidor agiu como havia sido orientado.","B":"Como não havia expediente, o atendimento foi suspenso.","C":"O candidato trabalha como o irmão.","D":"O documento foi preenchido como solicitado.","E":"Ele é conhecido como excelente profissional."}'::jsonb,
   'B', 'Equivale a "já que não havia expediente".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Considere: “Embora a medida fosse necessária, sua implementação foi adiada.” A substituição que mantém a relação de sentido é:',
   '{"A":"Porque a medida fosse necessária, sua implementação foi adiada.","B":"Já que a medida fosse necessária, sua implementação foi adiada.","C":"Ainda que a medida fosse necessária, sua implementação foi adiada.","D":"Para que a medida fosse necessária, sua implementação foi adiada.","E":"Se a medida fosse necessária, sua implementação foi adiada."}'::jsonb,
   'C', '"Ainda que" é concessiva, como "embora".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que o conectivo está corretamente empregado e a relação semântica identificada é adequada.',
   '{"A":"“Se estudou, será aprovado” — concessão.","B":"“Estudou, portanto passou” — conclusão.","C":"“Embora choveu, saiu” — condição.","D":"“Como passou, estudou” — finalidade.","E":"“Para que faltou, justificou” — consequência."}'::jsonb,
   'B', '"Portanto" expressa conclusão. As demais trazem relação errada ou verbo inadequado.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O chão ficou molhado porque choveu”, a oração “porque choveu” expressa:',
   '{"A":"Causa","B":"Explicação de uma ordem","C":"Concessão","D":"Finalidade","E":"Condição"}'::jsonb,
   'A', 'A chuva é a causa do fato (o chão molhado).'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Feche a janela, porque está chovendo”, a oração introduzida por “porque” expressa:',
   '{"A":"Causa de um fato","B":"Explicação ou justificativa da ordem","C":"Consequência","D":"Concessão","E":"Condição"}'::jsonb,
   'B', 'Justifica a ordem "feche a janela".'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Assinale a alternativa com correlação verbal adequada.',
   '{"A":"Se eu estudasse, seria aprovado.","B":"Se eu estudasse, serei aprovado.","C":"Se eu estudar, seria aprovado.","D":"Se eu tivesse estudado, serei aprovado.","E":"Se eu estudo, teria sido aprovado."}'::jsonb,
   'A', 'Imperfeito do subjuntivo + futuro do pretérito.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Não o vejo desde que me mudei”, a locução “desde que” expressa:',
   '{"A":"Condição","B":"Tempo","C":"Concessão","D":"Causa","E":"Finalidade"}'::jsonb,
   'B', 'Equivale a "a partir do momento em que me mudei".'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “Poderá participar, contanto que cumpra os requisitos”, a oração introduzida por “contanto que” expressa:',
   '{"A":"Concessão","B":"Condição","C":"Causa","D":"Consequência","E":"Finalidade"}'::jsonb,
   'B', '"Contanto que" é locução condicional.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “O servidor não compareceu, visto que estava doente”, a locução “visto que” expressa:',
   '{"A":"Causa","B":"Consequência","C":"Condição","D":"Concessão","E":"Finalidade"}'::jsonb,
   'A', 'Apresenta o motivo da ausência.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “O prazo terminou; assim, não será possível realizar a inscrição”, o conectivo “assim” expressa:',
   '{"A":"Oposição","B":"Concessão","C":"Conclusão","D":"Condição","E":"Finalidade"}'::jsonb,
   'C', 'Introduz a conclusão que decorre do prazo terminado.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Ele se esforçou muito e não conseguiu o resultado esperado”, a conjunção “e”, na classificação tradicional, é:',
   '{"A":"Adversativa","B":"Aditiva","C":"Conclusiva","D":"Explicativa","E":"Alternativa"}'::jsonb,
   'B', 'Classificação tradicional: aditiva, embora o contexto sugira contraste.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “A prova estava tão difícil que muitos candidatos não terminaram”, a oração “que muitos candidatos não terminaram” expressa:',
   '{"A":"Causa","B":"Consequência","C":"Finalidade","D":"Condição","E":"Concessão"}'::jsonb,
   'B', 'Resultado da dificuldade da prova.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “O servidor organizou os documentos a fim de que fossem analisados”, a locução “a fim de que” expressa:',
   '{"A":"Causa","B":"Consequência","C":"Finalidade","D":"Concessão","E":"Condição"}'::jsonb,
   'C', 'Indica o objetivo da organização dos documentos.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “A medida parecia adequada; entretanto, não resolveu o problema”, o conectivo “entretanto” expressa:',
   '{"A":"Conclusão","B":"Oposição","C":"Finalidade","D":"Condição","E":"Causa"}'::jsonb,
   'B', 'Marca o contraste com a ideia anterior.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “Faça silêncio, que a prova começou”, a conjunção “que” tem valor:',
   '{"A":"Explicativo","B":"Consecutivo","C":"Integrante","D":"Concessivo","E":"Condicional"}'::jsonb,
   'A', 'Justifica a ordem: equivale a "pois" ou "porque".')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
