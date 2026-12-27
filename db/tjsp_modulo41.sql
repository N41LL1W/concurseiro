-- TJSP — Bloco I (Língua Portuguesa) — Módulo 41: paralelismo sintático e semântico.
-- O texto original não trazia gabarito e as 25 questões vinham com 4 alternativas: foi acrescentada uma 5ª alternativa (E) a cada uma, no padrão dos demais módulos, e 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 41 (Módulo 41).
delete from days where track = 'tjsp' and week = 101 and day_number = 41;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 41, 'Paralelismo sintático e semântico: estruturas equivalentes, correção de construções e clareza textual')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Paralelismo e paralelismo sintático', 30, $$OBJETIVO
Identificar e corrigir construções com estruturas gramaticais incompatíveis ou ideias sem relação lógica equilibrada.

O QUE É PARALELISMO
Correspondência entre estruturas que exercem funções semelhantes dentro de uma frase. Ao coordenar elementos relacionados, procure manter construção gramatical equivalente. Inadequada: "O candidato precisa de estudar, disciplina e que resolva questões." (mistura "de estudar" — oração reduzida de infinitivo; "disciplina" — substantivo; "que resolva questões" — oração subordinada). Melhor: "O candidato precisa estudar, manter a disciplina e resolver questões." (três verbos no infinitivo). Paralelismo não exige que todas as palavras sejam da mesma classe em qualquer situação: o importante é que as estruturas relacionadas mantenham organização sintática e semântica coerente.

PARALELISMO SINTÁTICO
Elementos com funções semelhantes têm estruturas gramaticais correspondentes.
Entre substantivos: "O servidor demonstrou responsabilidade, ser pontual e comprometimento." (mistura substantivos e infinitivo) → "O servidor demonstrou responsabilidade, pontualidade e comprometimento."
Entre verbos: "O candidato pretende estudar, a resolução de questões e revisar a matéria." → "O candidato pretende estudar, resolver questões e revisar a matéria." (todos no infinitivo).
Entre orações: "A comissão afirmou que analisaria os documentos e a divulgação do resultado ocorreria depois." (a segunda parte muda abruptamente a estrutura) → "A comissão afirmou que analisaria os documentos e que divulgaria o resultado posteriormente." (duas subordinadas equivalentes).
Em enumerações: "O edital exige conhecimento de Português, estudar Matemática e conhecimentos de Informática." → "O edital exige conhecimentos de Português, de Matemática e de Informática." ou "O edital exige estudar Português, estudar Matemática e estudar Informática."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Conjunções correlativas e paralelismo semântico', 25, $$CONJUNÇÕES CORRELATIVAS
Estabelecem relação entre dois elementos: não só... mas também (adição); tanto... quanto (adição); não apenas... mas também (adição); ou... ou (alternância); seja... seja (alternância); quer... quer (alternância); não... nem (negação aditiva).
"O candidato não só estudou a legislação, mas também resolveu exercícios." "Tanto a interpretação quanto a gramática são importantes." "Ou o candidato revisa o conteúdo, ou continuará cometendo os mesmos erros." "Seja pela leitura, seja pela resolução de exercícios, o candidato precisa manter uma rotina."
Pegadinha: a banca apresenta a primeira parte da estrutura e pergunta qual alternativa preserva a construção. "O servidor não apenas conferiu os documentos, ______ organizou os arquivos." → "mas também". Não troque uma estrutura aditiva por outra que indique oposição ou conclusão.

PARALELISMO SEMÂNTICO
Coerência entre as ideias relacionadas. Uma frase gramaticalmente correta pode apresentar associação de ideias inadequada. "O candidato valoriza a honestidade, a pontualidade e a aprovação." (mistura valores pessoais e um resultado desejado). Mais coerente: "O candidato valoriza a honestidade, a pontualidade e a responsabilidade." ou "O candidato busca agir com honestidade, manter a pontualidade e alcançar a aprovação." Uma diferença de sentido não torna automaticamente incorreta a frase: analise o contexto e a relação lógica pretendida.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Paralelismo e regência, comparações e preposições', 30, $$PARALELISMO E REGÊNCIA
A regência também pode comprometer o paralelismo. "O candidato gosta de Português e Matemática." (aceitável: a preposição "de" abrange os dois substantivos). "O candidato gosta de Português e tem interesse em Matemática." (correta: cada expressão tem sua regência). Problemática: "O candidato gosta de Português e tem interesse de Matemática." ("interesse" exige "em", neste sentido).
Inadequada → adequada: "Prefiro estudar do que descansar." → "Prefiro estudar a descansar."; "Assisti o julgamento." → "Assisti ao julgamento."; "Obedeceu o regulamento." → "Obedeceu ao regulamento."; "Tenho necessidade em revisar." → "Tenho necessidade de revisar."; "É favorável com a proposta." → "É favorável à proposta." Em reescrita, a banca pode exigir simultaneamente correção de regência e manutenção do sentido.

COMPARAÇÕES
Os elementos comparados devem ser compatíveis. "Estudar legislação é mais importante do que a resolução de exercícios." (compara oração reduzida de infinitivo com expressão nominal) → "Estudar legislação é mais importante do que resolver exercícios." ou "O estudo da legislação é mais importante do que a resolução de exercícios." Estruturas frequentes: mais... do que; menos... do que; tão... quanto; tanto... quanto; melhor... do que; pior... do que. Observe se os elementos pertencem a categorias semanticamente compatíveis.

PREPOSIÇÕES COM VÁRIOS ELEMENTOS
"O servidor demonstrou interesse em estudar, em revisar e em resolver questões." (paralela) ou "...interesse em estudar, revisar e resolver questões." (a preposição é compartilhada pelos três infinitivos). Se os elementos exigem preposições diferentes, não force uma única regência: "O candidato gosta de Português e precisa de Matemática." (regências diferentes, mas correta).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Clareza textual, erros frequentes, método e resumo', 20, $$CLAREZA TEXTUAL
Compare: "A administração deve fiscalizar os contratos, a análise das despesas e que os serviços sejam executados corretamente." × "A administração deve fiscalizar os contratos, analisar as despesas e verificar se os serviços são executados corretamente." A segunda organiza os três elementos com infinitivos: maior clareza, melhor organização, leitura mais fluida, menos ambiguidade e maior precisão.

ERROS MAIS COBRADOS
1) Mistura de estruturas: "Estudar, a revisão e resolver questões." → "Estudar, revisar e resolver questões." 2) Falta de correspondência nas conjunções: "Não só estudou, como também a revisão." → "Não só estudou, mas também revisou." 3) Comparação inadequada: "Ler é mais útil do que a memorização." → "Ler é mais útil do que memorizar." 4) Regência incompatível: "O candidato gosta de Direito e precisa de estudar Português." → "O candidato gosta de Direito e precisa estudar Português." (forma mais fluente, com infinitivo). 5) Falta de coerência semântica: uma enumeração gramaticalmente correta pode reunir elementos sem relação lógica clara.

COMO RESOLVER
1) Identifique os elementos coordenados. 2) Observe a função sintática de cada um. 3) Verifique se as estruturas são equivalentes. 4) Confira a regência dos verbos e nomes. 5) Analise as conjunções e as relações. 6) Verifique se a reescrita preserva o sentido original. 7) Elimine alternativas que introduzam informações novas ou alterem a intenção do texto.

RESUMO
Paralelismo sintático: estruturas gramaticais equivalentes. Paralelismo semântico: ideias coerentes entre si. Enumerações: manter estruturas correspondentes. Correlativas: respeitar a relação entre os elementos. Regência: verificar as preposições. Comparações: elementos compatíveis. Reescrita: preservar o sentido.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Paralelismo', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Correlativas, regência, comparações e coerência semântica.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Quantificador, modalidade, adição com tanto... quanto e reescrita.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: correção de enumerações, regência, comparação, correlativas e coerência semântica.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico os elementos coordenados; verifico se têm estruturas equivalentes; confiro a regência verbal e nominal; observo as conjunções correlativas; analiso a coerência semântica; confiro se a reescrita preserva o sentido. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
As 25 questões vinham com 4 alternativas: foi acrescentada uma quinta (E) a cada uma, no padrão dos outros módulos (o gabarito não mudou). Na questão 20, a alternativa C ("planejar o atendimento, a organização dos documentos e a conferência dos dados") também parece paralela, mas altera o sentido (planejar a organização e a conferência, em vez de organizar e conferir): a resposta é a A. No texto, "precisa de estudar" foi tratado como forma menos fluente, e não como erro absoluto.

PRÓXIMO MÓDULO
Módulo 42 — ambiguidade sintática: identificação, causas, resolução e reescrita de períodos ambíguos.
Marque este bloco como concluído para fechar o Módulo 41.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta paralelismo sintático adequado.',
   '{"A":"O candidato gosta de estudar, disciplina e resolver questões.","B":"O candidato gosta de estudar, de revisar e de resolver questões.","C":"O candidato gosta de estudar, a revisão e resolver questões.","D":"O candidato gosta estudar, de revisão e questões.","E":"O candidato gosta de estudar e de revisão e questões."}'::jsonb,
   'B', 'Três infinitivos regidos por "de".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Qual alternativa apresenta uma enumeração com estruturas paralelas?',
   '{"A":"A função exige atenção, ser organizado e responsabilidade.","B":"A função exige atenção, organização e responsabilidade.","C":"A função exige atentar, organização e responsável.","D":"A função exige atenção, organizar e responsabilidade.","E":"A função exige atenção, organizar e responsável."}'::jsonb,
   'B', 'Três substantivos.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Complete corretamente: “O servidor não apenas conferiu os dados, ______ organizou os documentos.”',
   '{"A":"porém","B":"mas também","C":"portanto","D":"embora","E":"pois"}'::jsonb,
   'B', 'Correlação aditiva: "não apenas... mas também".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a frase com paralelismo adequado.',
   '{"A":"O candidato pretende estudar, revisar e resolver questões.","B":"O candidato pretende estudar, a revisão e resolver questões.","C":"O candidato pretende o estudo, revisar e questões.","D":"O candidato pretende estudar, revisão e a resolução.","E":"O candidato pretende estudar, revisar e a resolução."}'::jsonb,
   'A', 'Três infinitivos.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Qual alternativa apresenta comparação estruturalmente equilibrada?',
   '{"A":"Ler é mais eficiente do que a memorização.","B":"Ler é mais eficiente do que memorizar.","C":"A leitura é mais eficiente do que memorizar.","D":"Ler é mais eficiente do que a revisão.","E":"Ler é mais eficiente do que a memorizar."}'::jsonb,
   'B', 'Compara dois infinitivos.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência.',
   '{"A":"O candidato prefere estudar do que descansar.","B":"O candidato prefere estudar a descansar.","C":"O candidato prefere mais estudar que descansar.","D":"O candidato prefere estudar em vez a descansar.","E":"O candidato prefere mais estudar do que descansar."}'::jsonb,
   'B', 'Preferir uma coisa a outra.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'A frase “O servidor demonstrou interesse em estudar, revisar e resolver questões” está:',
   '{"A":"Incorreta, pois falta repetir “em” antes de cada verbo.","B":"Correta, pois a preposição pode reger os elementos coordenados.","C":"Incorreta, pois “interesse” exige a preposição “de”.","D":"Correta apenas se houver vírgula antes de cada verbo.","E":"Correta, pois “interesse” não admite preposição."}'::jsonb,
   'B', 'A preposição é compartilhada pelos três infinitivos.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa que mantém paralelismo com “Tanto a interpretação quanto a gramática são importantes”.',
   '{"A":"A interpretação é importante e a gramática também.","B":"A interpretação é importante, mas a gramática não.","C":"A interpretação é importante porque a gramática é difícil.","D":"A interpretação é importante ou a gramática é importante.","E":"A interpretação é importante, entretanto a gramática, não."}'::jsonb,
   'A', 'Mantém a adição e a equivalência entre os dois termos.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Qual alternativa apresenta construção inadequada de acordo com a norma-padrão?',
   '{"A":"O candidato gosta de Português e de Matemática.","B":"O candidato tem interesse em estudar e revisar.","C":"O candidato gosta de Português e tem interesse de Matemática.","D":"O candidato pretende estudar e resolver questões.","E":"O candidato precisa estudar e revisar."}'::jsonb,
   'C', '"Interesse" exige "em".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa com paralelismo adequado entre orações.',
   '{"A":"A comissão afirmou que analisaria os recursos e que publicaria o resultado.","B":"A comissão afirmou que analisaria os recursos e a publicação do resultado.","C":"A comissão afirmou a análise dos recursos e que publicaria o resultado.","D":"A comissão afirmou que os recursos e publicar o resultado.","E":"A comissão afirmou analisar os recursos e que o resultado."}'::jsonb,
   'A', 'Duas subordinadas com "que".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na frase “Ou o candidato revisa o conteúdo, ou continuará cometendo erros”, a correlação indica:',
   '{"A":"Adição.","B":"Conclusão.","C":"Alternância.","D":"Concessão.","E":"Condição."}'::jsonb,
   'C', '"Ou... ou" expressa alternância.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta paralelismo semântico mais adequado.',
   '{"A":"O servidor valoriza a pontualidade, a responsabilidade e a honestidade.","B":"O servidor valoriza a pontualidade, o computador e a honestidade.","C":"O servidor valoriza a responsabilidade, a aprovação e a honestidade.","D":"O servidor valoriza a honestidade, o expediente e a pontualidade.","E":"O servidor valoriza a pontualidade, a responsabilidade e o computador."}'::jsonb,
   'A', 'Todos são valores pessoais.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A reescrita “O edital exige conhecimentos de Português, Matemática e Informática” é adequada porque:',
   '{"A":"Elimina a necessidade de qualquer preposição.","B":"Organiza os complementos em uma enumeração coordenada.","C":"Transforma os substantivos em verbos.","D":"Altera a relação de sentido entre os termos.","E":"Mistura substantivos e verbos."}'::jsonb,
   'B', 'Três substantivos coordenados, complementos de "conhecimentos".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa que mantém a estrutura de “Seja pela leitura, seja pela resolução de exercícios”.',
   '{"A":"Seja pela leitura, seja pela prática de exercícios.","B":"Seja pela leitura, mas pela prática de exercícios.","C":"Seja pela leitura, portanto pela prática de exercícios.","D":"Seja pela leitura, porque pela prática de exercícios.","E":"Seja pela leitura, nem pela prática de exercícios."}'::jsonb,
   'A', 'Mantém a correlação "seja... seja".'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Qual alternativa apresenta paralelismo adequado?',
   '{"A":"A administração deve fiscalizar contratos, analisar despesas e verificar serviços.","B":"A administração deve fiscalizar contratos, a análise de despesas e verificar serviços.","C":"A administração deve a fiscalização dos contratos, analisar despesas e serviços.","D":"A administração deve fiscalizar contratos, análise de despesas e a verificação.","E":"A administração deve fiscalizar contratos, a análise de despesas e a verificação."}'::jsonb,
   'A', 'Três infinitivos.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O candidato não só estudou, mas também resolveu exercícios”, a expressão destacada estabelece relação de:',
   '{"A":"Oposição.","B":"Adição.","C":"Condição.","D":"Explicação.","E":"Concessão."}'::jsonb,
   'B', 'Adição com reforço.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa correta segundo a regência e o paralelismo.',
   '{"A":"O servidor obedeceu o regulamento e assistiu o julgamento.","B":"O servidor obedeceu ao regulamento e assistiu ao julgamento.","C":"O servidor obedeceu ao regulamento e assistiu o julgamento.","D":"O servidor obedeceu o regulamento e assistiu ao julgamento.","E":"O servidor obedeceu com o regulamento e assistiu em julgamento."}'::jsonb,
   'B', 'Obedecer a e assistir a (presenciar).'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Qual alternativa apresenta uma comparação semanticamente coerente e estruturalmente equilibrada?',
   '{"A":"A leitura do edital é tão importante quanto resolver questões.","B":"A leitura do edital é tão importante quanto a resolução de questões.","C":"Ler o edital é tão importante quanto a resolução de questões.","D":"A leitura do edital é tão importante quanto resolver.","E":"Ler o edital é tão importante quanto a resolver questões."}'::jsonb,
   'B', 'Compara dois sintagmas nominais.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'A frase “O candidato precisa estudar, disciplina e resolver exercícios” apresenta problema principalmente de:',
   '{"A":"Concordância nominal.","B":"Paralelismo sintático.","C":"Acentuação gráfica.","D":"Colocação pronominal.","E":"Regência verbal."}'::jsonb,
   'B', 'Mistura infinitivos e substantivo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa que corrige a frase “A equipe deve planejar o atendimento, a organização dos documentos e conferir os dados”.',
   '{"A":"A equipe deve planejar o atendimento, organizar os documentos e conferir os dados.","B":"A equipe deve o planejamento do atendimento, organizar os documentos e conferência dos dados.","C":"A equipe deve planejar o atendimento, a organização dos documentos e a conferência dos dados.","D":"A equipe deve planejamento, organizar documentos e a conferência dos dados.","E":"A equipe deve planejar o atendimento, organização dos documentos e conferir."}'::jsonb,
   'A', 'Três infinitivos. C parece paralela, mas muda o sentido (planejar a organização e a conferência).'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em uma reescrita, uma alternativa apresenta estruturas perfeitamente paralelas, mas substitui “alguns servidores” por “todos os servidores”. O problema é:',
   '{"A":"Ausência de paralelismo sintático.","B":"Alteração semântica do quantificador.","C":"Erro de concordância verbal.","D":"Uso inadequado de pronome relativo.","E":"Uso inadequado de crase."}'::jsonb,
   'B', 'Altera o alcance da afirmação.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'A substituição de “pode apresentar” por “deve apresentar” preserva necessariamente o sentido?',
   '{"A":"Sim, pois ambos são verbos auxiliares.","B":"Sim, pois ambos indicam possibilidade.","C":"Não, pois “pode” expressa possibilidade ou permissão, enquanto “deve” pode expressar obrigação ou probabilidade.","D":"Não, pois a substituição sempre torna a frase incorreta.","E":"Sim, pois “deve” é sinônimo de “pode”."}'::jsonb,
   'C', 'As modalidades são diferentes.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa que mantém a relação de adição e o paralelismo.',
   '{"A":"O candidato tanto estudou a teoria quanto resolveu questões.","B":"O candidato tanto estudou a teoria quanto a resolução de questões.","C":"O candidato tanto o estudo da teoria quanto resolveu questões.","D":"O candidato tanto estudando a teoria quanto as questões.","E":"O candidato tanto estudou a teoria quanto resolvendo questões."}'::jsonb,
   'A', 'Dois verbos no mesmo tempo, correlacionados por "tanto... quanto".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Considere: “A comissão analisou os documentos e a divulgação do resultado foi realizada posteriormente”. Qual reescrita melhora o paralelismo sem alterar a informação essencial?',
   '{"A":"A comissão analisou os documentos e divulgou o resultado posteriormente.","B":"A comissão analisou os documentos e a posterior divulgação.","C":"A comissão analisou os documentos, embora divulgasse o resultado.","D":"A comissão analisou os documentos ou divulgou o resultado.","E":"A comissão analisou os documentos; divulgação, o resultado."}'::jsonb,
   'A', 'Dois verbos com o mesmo sujeito, preservando a sequência.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em uma reescrita, a troca de “não apenas... mas também” por “ou... ou” causa:',
   '{"A":"Apenas uma alteração de estilo.","B":"A manutenção da relação de adição.","C":"A mudança da relação aditiva para uma relação de alternância.","D":"A correção automática do paralelismo.","E":"A eliminação da relação entre as ideias."}'::jsonb,
   'C', 'Soma passa a escolha.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Assinale a alternativa com enumeração paralela.',
   '{"A":"O servidor demonstrou responsabilidade, pontualidade e comprometimento.","B":"O servidor demonstrou responsabilidade, ser pontual e comprometimento.","C":"O servidor demonstrou ser responsável, pontualidade e comprometer-se.","D":"O servidor demonstrou responsabilidade, ser pontual e comprometer.","E":"O servidor demonstrou responsável, pontualidade e comprometimento."}'::jsonb,
   'A', 'Três substantivos.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Corrija: “O candidato pretende estudar, a resolução de questões e revisar a matéria.”',
   '{"A":"O candidato pretende estudar, resolver questões e revisar a matéria.","B":"O candidato pretende estudar, resolução de questões e revisão.","C":"O candidato pretende o estudo, resolver questões e a revisão.","D":"O candidato pretende estudar, a resolução de questões e a revisão.","E":"O candidato pretende estudar, resolve questões e revisando a matéria."}'::jsonb,
   'A', 'Três infinitivos.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'A forma correta de “Tenho necessidade em revisar” é:',
   '{"A":"Tenho necessidade de revisar.","B":"Tenho necessidade com revisar.","C":"Tenho necessidade a revisar.","D":"Tenho necessidade por revisar.","E":"Tenho necessidade para revisar."}'::jsonb,
   'A', '"Necessidade" exige "de".'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'A forma correta de “É favorável com a proposta” é:',
   '{"A":"É favorável à proposta.","B":"É favorável de a proposta.","C":"É favorável pela proposta.","D":"É favorável em a proposta.","E":"É favorável com à proposta."}'::jsonb,
   'A', '"Favorável a".'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Corrija a comparação: “Estudar legislação é mais importante do que a resolução de exercícios.”',
   '{"A":"Estudar legislação é mais importante do que resolver exercícios.","B":"Estudar legislação é mais importante do que a resolver exercícios.","C":"O estudar legislação é mais importante do que a resolução de exercícios.","D":"Estudar legislação é mais importante que de resolução.","E":"A estudar legislação é mais importante do que exercícios."}'::jsonb,
   'A', 'Compara dois infinitivos.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'A forma correta de “Assisti o julgamento” (no sentido de presenciar) é:',
   '{"A":"Assisti ao julgamento.","B":"Assisti do julgamento.","C":"Assisti com o julgamento.","D":"Assisti no julgamento.","E":"Assisti pelo julgamento."}'::jsonb,
   'A', 'Assistir a, no sentido de ver.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Corrija: “Não só estudou, como também a revisão.”',
   '{"A":"Não só estudou, mas também revisou.","B":"Não só estudou, portanto revisou.","C":"Não só estudou, embora revisão.","D":"Não só estudou, a revisão também.","E":"Não só estudou, contudo a revisão."}'::jsonb,
   'A', 'Correlação aditiva com verbos paralelos.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Quer pela leitura, quer pela prática, o candidato deve manter a rotina”, a correlação expressa:',
   '{"A":"Adição.","B":"Alternância.","C":"Conclusão.","D":"Concessão.","E":"Condição."}'::jsonb,
   'B', '"Quer... quer" é alternativa.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'A forma correta de “Prefiro estudar do que descansar” é:',
   '{"A":"Prefiro estudar a descansar.","B":"Prefiro mais estudar que descansar.","C":"Prefiro estudar em vez a descansar.","D":"Prefiro estudar antes do que descansar.","E":"Prefiro estudar que a descansar."}'::jsonb,
   'A', 'Preferir uma coisa a outra.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   '“O servidor demonstrou interesse em estudar, revisar e resolver questões” é uma construção:',
   '{"A":"Incorreta, pois falta a preposição antes de cada verbo.","B":"Correta, pois a preposição é compartilhada pelos infinitivos.","C":"Incorreta, pois “interesse” exige “de”.","D":"Correta apenas com pronome oblíquo.","E":"Incorreta, pois os verbos não são paralelos."}'::jsonb,
   'B', 'Três infinitivos regidos pela mesma preposição.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O candidato valoriza a honestidade, a pontualidade e a aprovação”, o problema principal é:',
   '{"A":"Concordância verbal.","B":"Paralelismo semântico, por misturar valores pessoais e um resultado desejado.","C":"Regência nominal.","D":"Acentuação.","E":"Colocação pronominal."}'::jsonb,
   'B', 'A gramática é possível, mas as ideias não são do mesmo tipo.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O servidor não compareceu nem justificou a ausência”, o par “não... nem” expressa:',
   '{"A":"Concessão.","B":"Negação aditiva.","C":"Conclusão.","D":"Alternância.","E":"Condição."}'::jsonb,
   'B', 'Nega as duas ações, somando-as.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
