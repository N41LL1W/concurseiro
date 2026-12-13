-- TJSP — Bloco I (Língua Portuguesa) — Módulo 23: frase, oração e período (início da análise sintática).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 23 (Módulo 23).
delete from days where track = 'tjsp' and week = 101 and day_number = 23;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 23, 'Frase, oração e período: conceitos, estrutura, contagem de orações e organização sintática')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Frase, oração, período e contagem de orações', 35, $$POR QUE ESTE MÓDULO IMPORTA
Início da análise sintática: base para sujeito, predicado, objetos, complementos, adjuntos, orações coordenadas e subordinadas. A banca cobra esses conceitos de modo direto e também em questões de interpretação, pontuação, concordância, regência e reescrita. O objetivo é identificar a estrutura de qualquer período, reconhecer quantas orações existem e como se relacionam.

FRASE
Enunciado que transmite mensagem com sentido completo em determinado contexto; não precisa ter verbo. "Silêncio!" "Que excelente notícia!" "Bom dia!" "O atendimento foi encerrado." "Você já terminou a prova?" Frase nominal: sem verbo ("Que situação complicada!" "Atenção, candidatos!" "Silêncio absoluto!" "Uma excelente oportunidade!"). Frase verbal: com verbo ou locução verbal ("O servidor chegou cedo." "A comissão está analisando os documentos." "O atendimento deverá começar amanhã."). Toda oração é uma frase verbal, mas nem toda frase é uma oração (há frases sem verbo).

ORAÇÃO
Estrutura organizada em torno de um verbo ou de uma locução verbal. Para identificá-la, procure o verbo: "O servidor trabalha." "O candidato estudou." "A comissão analisou o processo." "Os documentos foram encaminhados." "O atendimento deverá ser retomado." Exemplos: "O servidor analisou o processo." (1 oração); "O servidor analisou o processo e encaminhou o documento." (2); "Quando o servidor chegou, a reunião começou." (2). Regra inicial: em geral, cada verbo ou locução verbal corresponde a uma oração, atentando para locuções e formas nominais em orações reduzidas.

PERÍODO
Enunciado formado por uma ou mais orações, encerrado por pontuação final. Simples: uma oração ("O servidor chegou." "A prova começou." "A comissão está analisando os recursos."). Composto: duas ou mais ("O servidor chegou e iniciou o atendimento." "Quando a reunião terminou, todos foram embora." "O candidato estudou porque desejava ser aprovado." "A comissão informou que o resultado seria divulgado."). Pegadinha: não confunda quantidade de palavras com quantidade de orações; o que importa é a estrutura verbal.

COMO CONTAR AS ORAÇÕES
1) Localize todos os verbos. 2) Identifique as locuções verbais. 3) Separe as estruturas organizadas em torno de cada núcleo verbal. 4) Conte as orações.
"O candidato estudou, revisou e resolveu exercícios." — três verbos, três orações (mesmo sujeito, três núcleos verbais). "A comissão está analisando os documentos." — "está analisando" é locução verbal: uma oração. "O servidor afirmou que o processo estava concluído." — afirmou; estava: duas orações. "Os candidatos que estudaram foram aprovados." — estudaram; foram aprovados: duas orações (a segunda caracteriza os candidatos; será classificada nos módulos seguintes).
Atenção: construção como "Os documentos foram analisados e encaminhados" costuma ser analisada como duas locuções verbais (a segunda com o auxiliar subentendido), portanto como duas orações coordenadas; por ser ponto controverso, a banca tende a evitar a contagem nesses casos. "Os documentos foram entregues pelos candidatos." tem uma oração (locução verbal na voz passiva).

LOCUÇÃO VERBAL
Verbo auxiliar + verbo principal, funcionando como núcleo de uma única estrutura verbal: está estudando; vai trabalhar; deverá apresentar; tinha realizado; foi convocado; está sendo analisado. Cada locução corresponde a uma oração. Uma oração: "O candidato está estudando." Duas: "O candidato está estudando porque deseja aprovação." (está estudando; deseja). Três: "O candidato afirmou que está estudando porque deseja aprovação." (afirmou; está estudando; deseja). Auxiliares comuns: ser, estar, ter, haver, ir, poder, dever, precisar: "O documento foi encaminhado." "O candidato havia estudado." "O servidor poderá solicitar revisão." "A comissão está analisando o pedido." Não conte auxiliar e principal como orações separadas.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Classificação dos períodos, oração sem sujeito, sujeito indeterminado, orações reduzidas e análise prática', 30, $$PERÍODO SIMPLES
Uma única oração, curta ou extensa: "A prova começou." "O servidor trabalha no tribunal." "Os documentos foram entregues." "O candidato deverá comparecer amanhã." "O servidor responsável pela conferência concluiu o trabalho durante a manhã." (muitas palavras, um núcleo verbal: concluiu). Pegadinha: períodos longos não são necessariamente compostos.

PERÍODO COMPOSTO
Por coordenação (orações independentes: "O candidato estudou e realizou os exercícios."); por subordinação (uma oração exerce função em relação à outra: "O servidor informou que o documento estava pronto." — a segunda completa o verbo "informou"); por coordenação e subordinação simultaneamente ("O servidor afirmou que o processo estava concluído e encaminhou o documento." — a segunda oração é subordinada à primeira e a terceira está coordenada à estrutura anterior). Serão aprofundados nos módulos seguintes.

ORAÇÃO SEM SUJEITO × SUJEITO INDETERMINADO
Oração sem sujeito (verbo impessoal): fenômenos da natureza ("Choveu durante a madrugada." "Nevou na região." "Ventou muito ontem."); haver = existir ("Havia muitos candidatos na sala." "Há documentos pendentes." "Houve problemas durante o atendimento."); fazer indicando tempo ou clima ("Faz dois anos que o servidor trabalha aqui." "Faz muito frio nesta região."); ser indicando tempo ou horário ("São dez horas." "É uma hora." "Hoje é domingo."). Não se procura sujeito que não existe, e a oração continua sendo oração.
Sujeito indeterminado: há quem pratique a ação, mas não se identifica quem ("Disseram que a prova será difícil." "Precisa-se de funcionários." "Trabalha-se muito naquele setor."). Compare: "Há muitos candidatos." (sem sujeito) × "Disseram que haverá mudanças." (sujeito indeterminado na primeira oração) × "Os servidores chegaram." (sujeito determinado). O estudo aprofundado será feito no Módulo 24.

ORAÇÕES REDUZIDAS
Oração com verbo em forma nominal: infinitivo ("Ao terminar a prova, o candidato saiu."), gerúndio ("Estudando diariamente, o candidato melhorará seu desempenho.") ou particípio ("Encerrada a reunião, os servidores deixaram a sala."). Mesmo sem conjunção explícita, podem constituir orações. Pegadinha: não considere que só há oração quando há verbo conjugado.

ANÁLISE PRÁTICA
"Quando o servidor chegou ao tribunal, os candidatos já aguardavam o início da prova." — verbos chegou e aguardavam: 2 orações, período composto. "A comissão deverá divulgar o resultado amanhã." — locução deverá divulgar: 1 oração, período simples. "O candidato afirmou que estudou bastante, mas reconheceu que precisava revisar alguns assuntos." — afirmou; estudou; reconheceu; precisava revisar (locução): 4 orações, período composto por subordinação e coordenação. "É necessário que todos apresentem os documentos antes que o prazo termine." — é; apresentem; termine: 3 orações, composto por subordinação.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Pegadinhas, quadro-resumo e método rápido', 10, $$PEGADINHAS
Período longo: conte os núcleos verbais, não as palavras. Locução verbal: auxiliar + principal formam uma oração. Infinitivo, gerúndio e particípio podem constituir orações reduzidas. Oração sem sujeito continua sendo oração. Sujeito indeterminado: existe sujeito, mas não é identificado. Duas orações com o mesmo sujeito podem formar período composto. Coordenação: orações sintaticamente independentes. Subordinação: uma oração depende sintaticamente de outra.
Sete erros a evitar: 1) achar que toda frase tem verbo; 2) confundir frase nominal com oração; 3) contar auxiliar e principal como duas orações; 4) achar que período longo é composto; 5) ignorar orações reduzidas; 6) confundir oração sem sujeito com sujeito indeterminado; 7) achar que todas as orações de um período composto têm a mesma função.

QUADRO
Frase: enunciado com sentido completo (Silêncio!). Frase nominal: sem verbo (Que maravilha!). Frase verbal: com verbo (O servidor chegou.). Oração: estrutura em torno de verbo ou locução (O candidato estudou.). Período: enunciado com uma ou mais orações. Simples: uma oração (A prova começou.). Composto: duas ou mais (A prova começou e os candidatos entraram.). Locução verbal: auxiliar + principal (Está estudando.). Oração reduzida: verbo em forma nominal (Ao terminar, saiu.).

MÉTODO RÁPIDO
1) Circule todos os verbos. 2) Identifique as locuções verbais. 3) Não conte auxiliar e principal separadamente. 4) Observe as formas nominais com valor de oração. 5) Conte as estruturas verbais restantes. 6) Classifique o período como simples ou composto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Frase, oração e período', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Reduzidas, oração sem sujeito, sujeito indeterminado e contagem de orações.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: frase nominal, contagem com locução e intercalação, sem sujeito, indeterminado, reduzidas e classificação do período.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'revisao', 'Ajustes, checklist e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
Questão 16: o original não tinha alternativa com três orações (e foi indicada como anulada); a alternativa E foi reescrita ("O candidato afirmou que estudou e revisou o conteúdo.", com três orações), e a questão passou a ter resposta E. Questão 4: a alternativa D também continha locução verbal ("foram entregues"); foi reescrita para sobrar só a C. Questão 15: o caso "foram entregues e analisados" é controverso (dois verbos principais para o mesmo auxiliar); foi trocado por "Os documentos foram entregues pelos candidatos.", que tem uma oração. No texto, o exemplo "deseja ser aprovado" foi substituído por "deseja aprovação", porque "ser aprovado" seria uma oração reduzida de infinitivo. Os erros entram automaticamente no caderno de erros do app.

CHECKLIST
Diferencio frase nominal e frase verbal; identifico uma oração; diferencio período simples e composto; identifico locuções verbais; conto orações em períodos extensos; reconheço orações reduzidas; diferencio oração sem sujeito e sujeito indeterminado; reconheço coordenação e subordinação.

PRÓXIMO MÓDULO
Módulo 24 — termos essenciais da oração: sujeito e predicado, classificação do sujeito, sujeito inexistente, oculto, simples e composto.
Marque este bloco como concluído para fechar o Módulo 23.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma frase nominal.',
   '{"A":"O servidor chegou cedo.","B":"A prova começou.","C":"Silêncio absoluto!","D":"Os candidatos aguardaram.","E":"A comissão analisou os documentos."}'::jsonb,
   'C', '"Silêncio absoluto!" não tem verbo. As demais são frases verbais.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um período simples.',
   '{"A":"O servidor chegou e iniciou o atendimento.","B":"Quando chegou, o servidor iniciou o atendimento.","C":"O candidato estudou porque desejava aprovação.","D":"A comissão está analisando os recursos.","E":"O diretor afirmou que o prazo terminou."}'::jsonb,
   'D', '"Está analisando" é uma locução verbal: uma só oração.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'O período “Os candidatos estudaram e resolveram os exercícios” apresenta:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Nenhuma oração."}'::jsonb,
   'B', 'Dois verbos (estudaram; resolveram): duas orações.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma locução verbal.',
   '{"A":"O candidato estudou e revisou.","B":"O servidor chegou e saiu.","C":"A comissão deverá analisar o pedido.","D":"O candidato respondeu e comentou a prova.","E":"O diretor falou e explicou."}'::jsonb,
   'C', '"Deverá analisar" é verbo auxiliar + principal. (Alternativa D reescrita em relação ao material original.)'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “O servidor informou que o documento estava pronto”, há:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Cinco orações."}'::jsonb,
   'B', 'Verbos: informou; estava.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um período composto.',
   '{"A":"O candidato estava preparado.","B":"O atendimento foi encerrado.","C":"O servidor deverá comparecer amanhã.","D":"O candidato estudou e foi aprovado.","E":"A documentação estava completa."}'::jsonb,
   'D', 'Dois verbos (estudou; foi aprovado): duas orações.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “Quando o expediente terminou, os servidores deixaram o prédio”, há:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Cinco orações."}'::jsonb,
   'B', 'Verbos: terminou; deixaram.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que há uma frase verbal.',
   '{"A":"Que excelente notícia!","B":"Atenção, candidatos!","C":"O documento foi encaminhado.","D":"Silêncio na sala!","E":"Uma grande oportunidade!"}'::jsonb,
   'C', '"Foi encaminhado" é verbo (locução). As demais são frases nominais.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “O candidato afirmou que estava estudando porque desejava aprovação”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Cinco."}'::jsonb,
   'C', 'Afirmou; estava estudando (locução); desejava: três orações.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o período apresenta somente uma oração.',
   '{"A":"O servidor chegou e iniciou o trabalho.","B":"O documento foi analisado pela comissão.","C":"O candidato estudou porque desejava aprovação.","D":"A comissão afirmou que o processo terminou.","E":"Quando chegou, iniciou o atendimento."}'::jsonb,
   'B', '"Foi analisado" é uma locução verbal: uma oração.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “Estudando diariamente, o candidato melhorará seu desempenho”, o trecho “Estudando diariamente” representa:',
   '{"A":"Uma frase nominal.","B":"Uma oração reduzida de gerúndio.","C":"Uma oração coordenada sindética.","D":"Uma oração sem sujeito.","E":"Um período simples."}'::jsonb,
   'B', 'O verbo está no gerúndio: oração reduzida de gerúndio.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que há oração sem sujeito.',
   '{"A":"Os servidores chegaram cedo.","B":"Disseram que haverá mudanças.","C":"Há muitos documentos pendentes.","D":"Os candidatos aguardaram o resultado.","E":"A comissão publicou o edital."}'::jsonb,
   'C', '"Haver" (existir) é impessoal.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “Faz três anos que o servidor trabalha no tribunal”, há:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Nenhuma oração."}'::jsonb,
   'B', 'Verbos: faz (impessoal, tempo decorrido) e trabalha: duas orações.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito é indeterminado.',
   '{"A":"Há muitos candidatos na sala.","B":"Choveu durante a noite.","C":"Disseram que a prova será difícil.","D":"O candidato apresentou o recurso.","E":"Os documentos foram conferidos."}'::jsonb,
   'C', '"Disseram": 3ª pessoa do plural sem sujeito identificado. A e B: sem sujeito.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em “Os documentos foram entregues pelos candidatos”, há:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Cinco orações."}'::jsonb,
   'A', '"Foram entregues" é uma locução verbal (voz passiva): uma oração. (Questão reescrita em relação ao material original.)'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que o período apresenta três orações.',
   '{"A":"O candidato estudou e revisou o conteúdo.","B":"O servidor afirmou que o documento estava pronto.","C":"Quando chegou, o candidato iniciou a prova.","D":"A comissão informou que o prazo terminaria amanhã.","E":"O candidato afirmou que estudou e revisou o conteúdo."}'::jsonb,
   'E', 'Afirmou; estudou; revisou: três orações. As demais têm duas ou uma. (Alternativa E reescrita em relação ao material original.)'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “Encerrada a reunião, os servidores deixaram a sala”, o trecho inicial apresenta:',
   '{"A":"Uma frase nominal sem verbo.","B":"Uma oração reduzida de particípio.","C":"Uma oração coordenada explicativa.","D":"Um sujeito indeterminado.","E":"Uma locução verbal."}'::jsonb,
   'B', '"Encerrada" é particípio: oração reduzida de particípio.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que o período é composto por subordinação.',
   '{"A":"O candidato estudou e revisou a matéria.","B":"O servidor chegou, mas não iniciou o atendimento.","C":"A comissão informou que o resultado seria divulgado.","D":"O candidato leu o edital e resolveu questões.","E":"O servidor abriu o processo e conferiu os documentos."}'::jsonb,
   'C', '"Que o resultado seria divulgado" completa o verbo "informou": subordinação. As demais são coordenações.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O candidato afirmou que estudou bastante, mas reconheceu que precisava revisar alguns assuntos”, quantas orações há?',
   '{"A":"Duas.","B":"Três.","C":"Quatro.","D":"Cinco.","E":"Seis."}'::jsonb,
   'C', 'Afirmou; estudou; reconheceu; precisava revisar (locução): quatro orações.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a classificação do período está correta.',
   '{"A":"“O servidor chegou.” — período composto.","B":"“O candidato está estudando.” — período composto.","C":"“Quando a prova terminou, os candidatos saíram.” — período simples.","D":"“O servidor analisou o processo e encaminhou o relatório.” — período composto.","E":"“Silêncio!” — oração simples."}'::jsonb,
   'D', 'Dois verbos: período composto. A e B têm uma oração; C tem duas; E é frase nominal.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   '“Atenção, candidatos!” é:',
   '{"A":"Uma oração.","B":"Uma frase nominal.","C":"Um período composto.","D":"Uma locução verbal.","E":"Uma frase verbal."}'::jsonb,
   'B', 'Não há verbo: frase nominal.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O servidor deverá, se houver necessidade, apresentar os documentos”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'B', '"Deverá apresentar" (locução) e "houver": duas orações.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Havia muitos candidatos na sala”, ocorre:',
   '{"A":"Oração sem sujeito.","B":"Sujeito indeterminado.","C":"Sujeito composto.","D":"Sujeito oculto.","E":"Frase nominal."}'::jsonb,
   'A', '"Haver" (existir) é impessoal: oração sem sujeito.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Na oração “Disseram que a prova será difícil”, o sujeito de “Disseram” é:',
   '{"A":"Inexistente.","B":"Indeterminado.","C":"Simples.","D":"Composto.","E":"Oculto."}'::jsonb,
   'B', 'Verbo na 3ª pessoa do plural, sem agente identificado: indeterminado.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “Ao terminar a prova, o candidato saiu”, “Ao terminar a prova” é oração reduzida de:',
   '{"A":"Gerúndio.","B":"Infinitivo.","C":"Particípio.","D":"Indicativo.","E":"Subjuntivo."}'::jsonb,
   'B', '"Terminar" está no infinitivo (equivale a "Quando terminou a prova").'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “Terminada a prova, os candidatos saíram”, “Terminada a prova” é oração reduzida de:',
   '{"A":"Infinitivo.","B":"Gerúndio.","C":"Particípio.","D":"Indicativo.","E":"Subjuntivo."}'::jsonb,
   'C', '"Terminada" é particípio.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “Quando o servidor chegou ao tribunal, os candidatos já aguardavam o início da prova”, há:',
   '{"A":"Um período simples.","B":"Um período composto por duas orações.","C":"Um período composto por três orações.","D":"Uma frase nominal.","E":"Nenhuma oração."}'::jsonb,
   'B', 'Verbos: chegou; aguardavam.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “É necessário que todos apresentem os documentos antes que o prazo termine”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Cinco."}'::jsonb,
   'C', 'É; apresentem; termine.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'O período “O servidor afirmou que o processo estava concluído e encaminhou o documento” é composto por:',
   '{"A":"Coordenação apenas.","B":"Subordinação apenas.","C":"Coordenação e subordinação.","D":"Nenhuma delas.","E":"É um período simples."}'::jsonb,
   'C', '"Que o processo estava concluído" é subordinada; "e encaminhou o documento" está coordenada à principal.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   '“Silêncio!” classifica-se como:',
   '{"A":"Oração simples.","B":"Período simples.","C":"Frase nominal.","D":"Locução verbal.","E":"Período composto."}'::jsonb,
   'C', 'Enunciado sem verbo, com sentido completo: frase nominal.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “Estudando diariamente, o candidato melhorará seu desempenho”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'B', 'Estudando (reduzida de gerúndio) e melhorará.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito é indeterminado.',
   '{"A":"Choveu ontem.","B":"Há problemas.","C":"Trabalha-se muito naquele setor.","D":"Faz dois anos.","E":"São dez horas."}'::jsonb,
   'C', '"Trabalha-se" (SE de indeterminação): sujeito indeterminado. As demais são orações sem sujeito.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
