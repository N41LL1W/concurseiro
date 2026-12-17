-- TJSP — Bloco I (Língua Portuguesa) — Módulo 28: período simples e período composto (retoma e aprofunda o Módulo 23).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 28 (Módulo 28).
delete from days where track = 'tjsp' and week = 101 and day_number = 28;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 28, 'Período simples e período composto: identificação, estrutura, contagem de orações e relações sintáticas')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Frase, oração e período', 25, $$OBJETIVOS
Diferenciar frase, oração e período; identificar períodos simples e compostos; contar corretamente as orações; reconhecer locuções verbais sem contar cada verbo como uma oração; identificar orações desenvolvidas e reduzidas; reconhecer relações iniciais de coordenação e subordinação. Este módulo retoma o Módulo 23 e prepara os módulos de orações coordenadas e subordinadas.

FRASE
Enunciado que transmite mensagem com sentido completo em determinada situação comunicativa, com ou sem verbo. Sem verbo (frase nominal): "Silêncio!" "Que excelente notícia!" "Atenção, servidores!" "Boa tarde!" Com verbo (frase verbal): "O candidato estudou bastante." "A prova será realizada amanhã." "Os servidores chegaram cedo." Nem toda frase apresenta uma oração.

ORAÇÃO
Estrutura sintática organizada em torno de um verbo ou de uma locução verbal: "O candidato estudou." "Os servidores chegaram." "A prova foi aplicada." "O funcionário estava trabalhando." A oração não precisa ter sujeito: "Choveu durante a madrugada." "Há muitos candidatos inscritos." (haver, no sentido de existir, é impessoal, mas continua sendo o núcleo verbal de uma oração).

PERÍODO
Frase constituída por uma ou mais orações e encerrada por pontuação final. Simples: uma oração. Composto: duas ou mais. "O candidato estudou." (simples); "O candidato estudou e foi aprovado." (composto); "Quando chegou, encontrou a sala vazia." (composto); "Silêncio!" (frase nominal, sem oração).
Quadro: frase = enunciado com sentido completo; oração = estrutura em torno de verbo ou locução verbal; período = frase formada por uma ou mais orações.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Período simples, período composto e contagem de orações', 35, $$PERÍODO SIMPLES
Apenas uma oração. "O escrevente analisou o documento." (verbo: analisou). "Os candidatos estavam bastante confiantes." (verbo: estavam). "O processo foi encaminhado ao setor responsável." (foi encaminhado é locução verbal passiva: uma oração).
Não confunda quantidade de termos com quantidade de orações. "O experiente servidor do tribunal analisou cuidadosamente todos os documentos apresentados pelo candidato." — construção extensa, mas há uma oração principal em torno de "analisou" (sujeito: o experiente servidor do tribunal; núcleo: servidor; objeto direto: todos os documentos apresentados pelo candidato; adjunto adverbial: cuidadosamente). O tamanho da frase não determina a quantidade de orações.

PERÍODO COMPOSTO
Duas ou mais orações. "O candidato estudou e resolveu os exercícios." (1. O candidato estudou. 2. O candidato resolveu os exercícios.) "Quando o fiscal chegou, os candidatos já estavam sentados." (1. Quando o fiscal chegou. 2. Os candidatos já estavam sentados — "estavam sentados" é verbo de ligação com predicativo, uma única oração.)

COMO CONTAR AS ORAÇÕES
1) Localize as formas verbais. 2) Identifique quais formam locução verbal. 3) Identifique as demais estruturas de predicação. 4) Verifique se há orações reduzidas. 5) Conte as orações, e não as palavras que parecem verbos.
Dois verbos podem formar uma só oração: "O candidato está estudando." "O documento foi assinado." "O servidor deverá comparecer." "A equipe tinha concluído o trabalho." "O funcionário começou a trabalhar." (construção perifrástica). Os verbos atuam juntos numa única estrutura verbal, sem duas predicações independentes. "Os documentos haviam sido encaminhados." — haviam, sido, encaminhados: três formas verbais, uma só locução (tempo composto com voz passiva): uma oração.
Dois verbos podem formar duas orações: "O servidor chegou e iniciou o atendimento." (duas coordenadas) "O candidato afirmou que estudaria mais." (principal + subordinada).

SITUAÇÕES QUE MERECEM ATENÇÃO
Locução verbal: "O processo foi analisado pelo servidor." (uma). Mesmo sujeito: "O servidor analisou o processo e elaborou o relatório." (duas: o sujeito é o mesmo, mas há duas predicações). Sujeitos diferentes: "O servidor analisou o processo, e o juiz proferiu a decisão." (duas). Verbo impessoal: "Havia muitos candidatos na sala." (uma oração, sem sujeito). Infinitivo: "O candidato precisa estudar mais." (precisa estudar: locução de valor modal, uma oração) × "O candidato deseja estudar mais." (deseja; estudar mais completa o verbo: duas estruturas oracionais, em análise tradicional). Construções com infinitivo exigem análise do papel sintático e da integração entre os verbos; não há regra segura só pela presença de dois verbos. Verbo em subordinada: "O servidor informou que o documento estava pronto." (duas). Intercalada: "O candidato, que havia estudado bastante, conseguiu a aprovação." (duas: a intercalada é subordinada adjetiva explicativa).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Orações desenvolvidas e reduzidas; coordenação e subordinação', 25, $$ORAÇÃO DESENVOLVIDA E REDUZIDA
Desenvolvida: verbo conjugado em forma finita, em geral com conjunção ou pronome relativo quando subordinada. "O servidor afirmou que concluiria o trabalho." (concluiria: verbo conjugado).
Reduzida: verbo em forma nominal — infinitivo, gerúndio ou particípio. Infinitivo: "É necessário estudar diariamente." (1. É necessário. 2. Estudar diariamente: reduzida de infinitivo.) Gerúndio: "Chegando ao tribunal, o candidato procurou a sala." (1. Chegando ao tribunal. 2. O candidato procurou a sala.) Particípio: "Encerrada a sessão, os servidores deixaram a sala." (1. Encerrada a sessão. 2. Os servidores deixaram a sala.) A classificação específica será aprofundada no Módulo 37 do painel. Orações reduzidas também entram na contagem de orações.

COORDENAÇÃO E SUBORDINAÇÃO (INTRODUÇÃO)
Coordenadas: independência sintática entre si. "O candidato estudou, mas não conseguiu aprovação." "O servidor abriu o processo e conferiu os documentos." A segunda não exerce função dentro da primeira; pode haver relação de sentido (oposição, adição, conclusão).
Subordinadas: uma oração exerce função sintática em relação a outra. "O candidato espera que seja aprovado." (a segunda completa o verbo esperar: objeto direto.) "Quando a prova terminou, os candidatos saíram." (a primeira estabelece circunstância temporal em relação à principal.)
Comparação: coordenação — independência sintática, nenhuma exerce função na outra ("Estudou, mas não passou."); subordinação — dependência sintática ("Espero que passe."). Independência sintática não significa ausência de relação de sentido.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Esquemas de análise, pegadinhas e resumo', 10, $$ESQUEMAS
"Embora estivesse cansado, o servidor terminou o trabalho e foi para casa." — Oração 1: Embora estivesse cansado (subordinada adverbial concessiva). Oração 2: O servidor terminou o trabalho. Oração 3: (O servidor) foi para casa. Total: 3 orações; as orações 2 e 3 são coordenadas entre si.
"O juiz determinou que o processo fosse encaminhado ao setor competente." — 1. O juiz determinou. 2. Que o processo fosse encaminhado ao setor competente (completa o verbo determinou). Total: 2.
"Os documentos já tinham sido conferidos." — locução verbal: 1 oração.

PEGADINHAS
Contar cada verbo como uma oração (identifique locuções). Achar que período longo é composto (conte estruturas oracionais). Ignorar infinitivo e gerúndio (podem formar orações reduzidas). Achar que oração sempre tem sujeito (pode ser sem sujeito). Achar que vírgula determina nova oração (a pontuação não determina a contagem). Confundir coordenação com subordinação (observe a função sintática). Contar auxiliares separadamente. Estratégia: sublinhe os verbos, circule as locuções, verifique orações reduzidas e confira se cada estrutura verbal constitui uma oração.

RESUMO
Frase: enunciado com sentido completo. Oração: estrutura em torno de verbo ou locução. Período simples: uma oração; composto: duas ou mais. Locução verbal: em geral uma única oração. Oração reduzida: infinitivo, gerúndio ou particípio. Coordenação: independência sintática; subordinação: dependência sintática. Oração sem sujeito continua sendo oração.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Período simples e composto', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Reduzidas, intercaladas, locuções e coordenação × subordinação.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: frase nominal, locução aspectual e modal, oração sem sujeito, coordenação, subordinação, reduzidas e contagem.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Diferencio frase, oração e período; identifico períodos simples e compostos; reconheço locuções verbais; não conto cada forma verbal como uma oração; reconheço orações reduzidas de infinitivo, gerúndio e particípio; identifico coordenadas e subordinadas em nível introdutório; sei que uma oração pode não ter sujeito.
Revise principalmente: 1) a contagem de orações (locuções verbais e infinitivos); 2) as orações reduzidas, que não podem ser ignoradas; 3) a diferença entre independência e dependência sintática. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 29 — orações coordenadas: assindéticas e sindéticas, valores das conjunções aditivas, adversativas, alternativas, conclusivas e explicativas, diferenças de sentido e pegadinhas de pontuação.
Marque este bloco como concluído para fechar o Módulo 28.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um período simples.',
   '{"A":"O servidor chegou e iniciou o atendimento.","B":"Quando a sessão terminou, todos saíram.","C":"O documento foi encaminhado ao setor competente.","D":"O candidato estudou porque desejava aprovação.","E":"Embora estivesse cansado, continuou trabalhando."}'::jsonb,
   'C', '"Foi encaminhado" é locução verbal: uma oração.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A construção “Que excelente resultado!” é classificada como:',
   '{"A":"Oração absoluta.","B":"Período composto.","C":"Frase nominal, sem oração.","D":"Período simples obrigatoriamente verbal.","E":"Oração subordinada."}'::jsonb,
   'C', 'Não há verbo: frase nominal.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um período composto por duas orações.',
   '{"A":"Os candidatos estavam confiantes.","B":"O processo foi concluído ontem.","C":"O servidor chegou e abriu o sistema.","D":"Havia muitos documentos sobre a mesa.","E":"A equipe estava bastante preparada."}'::jsonb,
   'C', 'Dois verbos independentes: chegou; abriu.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “Os documentos haviam sido examinados”, há:',
   '{"A":"Três orações.","B":"Duas orações.","C":"Uma oração.","D":"Quatro orações.","E":"Nenhuma oração."}'::jsonb,
   'C', '"Haviam sido examinados" é uma única locução verbal.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que há uma oração sem sujeito.',
   '{"A":"Os servidores chegaram cedo.","B":"Existem vagas disponíveis.","C":"Havia muitos candidatos inscritos.","D":"O juiz analisou o processo.","E":"Os candidatos estudaram bastante."}'::jsonb,
   'C', '"Haver" (existir) é impessoal. "Existem" tem sujeito: vagas.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “O candidato afirmou que conhecia o edital”, o período apresenta:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Uma frase nominal."}'::jsonb,
   'B', 'Verbos: afirmou; conhecia.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que a quantidade de orações está corretamente indicada.',
   '{"A":"“O servidor está analisando o processo.” — duas orações.","B":"“O documento foi assinado.” — duas orações.","C":"“A equipe chegou e iniciou a reunião.” — duas orações.","D":"“Os autos haviam sido enviados.” — três orações.","E":"“O candidato deverá comparecer.” — duas orações."}'::jsonb,
   'C', 'Em A, B, D e E há locuções verbais: uma oração cada.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “Ao terminar a prova, o candidato deixou a sala”, a expressão inicial constitui:',
   '{"A":"Uma frase nominal.","B":"Uma oração reduzida de infinitivo.","C":"Uma locução verbal.","D":"Um período simples.","E":"Uma oração sem verbo."}'::jsonb,
   'B', '"Terminar" está no infinitivo (equivale a "Quando terminou a prova").'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa que contém três orações.',
   '{"A":"O servidor estava trabalhando.","B":"O juiz leu o documento e assinou a decisão.","C":"Quando chegou, percebeu que havia esquecido os documentos.","D":"Os candidatos foram convocados.","E":"A prova será aplicada amanhã."}'::jsonb,
   'C', 'Chegou; percebeu; havia esquecido (locução): três orações.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “Embora estivesse nervoso, o candidato respondeu às questões”, há:',
   '{"A":"Uma oração.","B":"Duas orações.","C":"Três orações.","D":"Quatro orações.","E":"Uma frase nominal."}'::jsonb,
   'B', 'Verbos: estivesse; respondeu.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração reduzida de gerúndio.',
   '{"A":"Quando chegou, sentou-se.","B":"Ao estudar, aprendeu mais.","C":"Terminada a sessão, todos saíram.","D":"Estudando diariamente, o candidato melhorou seu desempenho.","E":"Espero que você compareça."}'::jsonb,
   'D', '"Estudando" é gerúndio. B é de infinitivo; C, de particípio.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O juiz determinou que os autos fossem encaminhados”, a segunda oração:',
   '{"A":"É coordenada sindética adversativa.","B":"Exerce função de complemento do verbo determinou.","C":"É uma oração sem sujeito.","D":"É uma oração reduzida.","E":"Não integra o período."}'::jsonb,
   'B', 'Subordinada que completa o verbo "determinou" (objeto direto).'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o período apresenta uma única oração, apesar de conter mais de uma forma verbal.',
   '{"A":"O servidor chegou e saiu.","B":"O candidato disse que estudaria.","C":"O processo foi analisado.","D":"Quando amanheceu, os candidatos chegaram.","E":"O juiz determinou que o documento fosse entregue."}'::jsonb,
   'C', '"Foi analisado" é locução verbal.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “Encerrada a audiência, os participantes deixaram o recinto”, há:',
   '{"A":"Uma oração, pois encerrada não é verbo.","B":"Duas orações, sendo uma reduzida de particípio.","C":"Três orações coordenadas.","D":"Uma frase nominal e uma oração sem sujeito.","E":"Duas locuções verbais."}'::jsonb,
   'B', '"Encerrada a audiência" é oração reduzida de particípio.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração intercalada.',
   '{"A":"O candidato estudou bastante.","B":"O servidor chegou e abriu a sala.","C":"O processo, que estava parado, voltou a tramitar.","D":"O juiz proferiu a sentença.","E":"Havia documentos na mesa."}'::jsonb,
   'C', '"Que estava parado" está intercalada entre vírgulas.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O servidor informou que o sistema estava indisponível e que o atendimento seria suspenso”, há:',
   '{"A":"Duas orações.","B":"Três orações.","C":"Quatro orações.","D":"Uma oração.","E":"Cinco orações."}'::jsonb,
   'B', 'Informou; estava; seria suspenso (locução): três orações.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração subordinada.',
   '{"A":"O candidato chegou e sentou-se.","B":"O servidor abriu o sistema, mas não concluiu o serviço.","C":"Espero que o resultado seja divulgado.","D":"A equipe trabalhou e finalizou a tarefa.","E":"O juiz leu os autos e proferiu a decisão."}'::jsonb,
   'C', '"Que o resultado seja divulgado" completa o verbo "espero". As demais são coordenações.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'No período “O servidor começou a revisar os documentos”, a análise mais adequada, na leitura de integração verbal, é:',
   '{"A":"Duas orações obrigatoriamente, pois existem dois verbos.","B":"Uma construção verbal integrada, com uma oração.","C":"Três orações.","D":"Uma oração sem verbo.","E":"Uma frase nominal."}'::jsonb,
   'B', '"Começou a revisar" forma uma locução verbal aspectual: uma oração.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O candidato percebeu que havia cometido um erro quando respondeu à questão”, o período apresenta:',
   '{"A":"Duas orações.","B":"Três orações.","C":"Quatro orações.","D":"Uma oração.","E":"Cinco orações."}'::jsonb,
   'B', 'Percebeu; havia cometido (locução); respondeu.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa correta sobre o período composto.',
   '{"A":"Toda oração precisa apresentar sujeito expresso.","B":"A presença de vírgula sempre indica uma nova oração.","C":"Orações reduzidas não são consideradas na contagem.","D":"Um período composto pode apresentar coordenação e subordinação simultaneamente.","E":"Uma locução verbal sempre corresponde a duas orações."}'::jsonb,
   'D', 'É possível combinar coordenação e subordinação. As demais afirmações são falsas.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   '“Boa tarde!” é:',
   '{"A":"Uma oração.","B":"Uma frase nominal.","C":"Um período simples.","D":"Um período composto.","E":"Uma locução verbal."}'::jsonb,
   'B', 'Enunciado sem verbo, com sentido completo.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O funcionário começou a trabalhar”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'A', '"Começou a trabalhar" é locução verbal.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O candidato precisa estudar mais”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'A', '"Precisa estudar" é locução verbal de valor modal.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   '“Choveu durante a madrugada” é:',
   '{"A":"Uma oração sem sujeito.","B":"Uma frase nominal.","C":"Um período composto.","D":"Um período de duas orações.","E":"Uma frase sem oração."}'::jsonb,
   'A', 'Verbo impessoal: oração sem sujeito.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'O período “O servidor analisou o processo, e o juiz proferiu a decisão” é composto por:',
   '{"A":"Subordinação.","B":"Coordenação.","C":"Uma oração.","D":"Frase nominal.","E":"Locução verbal."}'::jsonb,
   'B', 'Duas orações independentes sintaticamente.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'O período “Espero que o resultado seja divulgado” é composto por:',
   '{"A":"Coordenação.","B":"Subordinação.","C":"Um período simples.","D":"Frase nominal.","E":"Uma oração."}'::jsonb,
   'B', 'A segunda oração completa o verbo "espero".'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “É necessário estudar diariamente”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'B', 'É necessário; estudar diariamente (reduzida de infinitivo).'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “Chegando ao tribunal, o candidato procurou a sala”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'B', 'Chegando (reduzida de gerúndio) e procurou.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “O candidato, que havia estudado bastante, conseguiu a aprovação”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'B', 'Havia estudado (locução, intercalada) e conseguiu.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “Embora estivesse cansado, o servidor terminou o trabalho e foi para casa”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'C', 'Estivesse; terminou; foi.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “Os autos haviam sido enviados”, o número de orações é:',
   '{"A":"Uma.","B":"Duas.","C":"Três.","D":"Quatro.","E":"Nenhuma."}'::jsonb,
   'A', 'Uma só locução verbal.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Toda frase é oração.","B":"Toda oração é frase verbal.","C":"Toda frase tem verbo.","D":"Todo período é composto.","E":"Toda oração tem sujeito."}'::jsonb,
   'B', 'Oração é sempre estrutura com verbo; há frases nominais sem oração, e orações sem sujeito.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
