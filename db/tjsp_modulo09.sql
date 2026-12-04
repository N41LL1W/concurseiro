-- TJSP — Bloco I (Língua Portuguesa) — Módulo 9: concordância verbal e nominal (aprofundamento).
-- Reforça o Módulo 6 e acrescenta casos novos: "ou", "nem... nem", "um dos que", porcentagem, verbo ser (horas, datas, distância),
-- dar/bater/soar horas, sujeito oracional, tal qual, possível, pronomes de tratamento.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 9 (Módulo 9).
delete from days where track = 'tjsp' and week = 101 and day_number = 9;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 9, 'Concordância verbal e nominal (aprofundamento): sujeito composto, ou/nem, um dos que, impessoais, SE, verbo ser e palavras especiais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Concordância verbal I: núcleo, sujeito composto, "ou", "nem... nem", partitivas, "mais de um", porcentagem e "um dos que"', 40, $$CONCORDÂNCIA: DOIS TIPOS
Concordância verbal: o verbo concorda com o sujeito em número e pessoa ("Os candidatos estudam diariamente."). Concordância nominal: artigos, adjetivos, pronomes e numerais concordam com o substantivo em gênero e número ("As candidatas preparadas foram aprovadas."). A banca cobra o tema em frases com sujeito composto, expressões partitivas, porcentagens, pronomes relativos, adjetivos e casos especiais.

REGRA GERAL
O verbo concorda com o núcleo do sujeito, geralmente um substantivo ou pronome. "Os servidores do tribunal chegaram cedo." (núcleo: servidores; não "tribunal"). Pegadinha: "A relação de documentos apresentados pelos candidatos foi analisada." (núcleo: relação, singular; o verbo não concorda com "documentos" nem com "candidatos"). "A quantidade de candidatos inscritos aumentou." (núcleo: quantidade).

SUJEITO COMPOSTO
Antes do verbo: plural — "O candidato e o fiscal conversaram." "A diretora e os servidores participaram da reunião." "Português e Matemática serão cobrados na prova." Depois do verbo: plural ou concordância com o núcleo mais próximo — "Chegaram o diretor e os servidores." / "Chegou o diretor e os servidores."; em prova, o plural é a opção mais segura. Pessoas gramaticais diferentes: prevalece a de maior prioridade (1ª sobre 2ª e 3ª; 2ª sobre 3ª): "Eu e você estudaremos." "Eu e os candidatos participaremos." "Tu e ele estudareis." (com "você", usa-se a 3ª pessoa do plural).

SUJEITO LIGADO POR "OU"
Exclusão (só um será escolhido): singular — "João ou Pedro será escolhido." Inclusão ou soma (ambos podem agir): plural é possível — "A falta de estudo ou de planejamento prejudicam o desempenho." Retificação (o segundo termo corrige o primeiro): concorda com o termo que corrige — "O responsável, ou melhor, os responsáveis foram comunicados."

"NEM... NEM"
Normalmente plural: "Nem o diretor nem os servidores compareceram." "Nem João nem Maria foram convocados." Com ideia de exclusão de uma alternativa individual, o contexto pode pedir o singular, mas o plural é a forma mais comum.

EXPRESSÕES PARTITIVAS
A maioria de, a maior parte de, grande parte de, boa parte de, metade de, uma parcela de, o restante de: o verbo pode concordar com o núcleo da expressão (singular) ou com o substantivo plural que vem depois de "de". "A maioria dos candidatos foi aprovada." / "A maioria dos candidatos foram aprovados." "Grande parte dos servidores participou da reunião." / "...participaram da reunião." Se a alternativa traz uma dessas expressões, verifique se a concordância é coerente com o núcleo ou com o termo plural; as duas costumam ser admitidas.

"MAIS DE UM"
Normalmente singular: "Mais de um candidato faltou à prova." "Mais de um servidor foi convocado." Plural com reciprocidade ("Mais de um candidato se cumprimentaram.") ou repetição da expressão ("Mais de um servidor, mais de um funcionário foram chamados.").

PORCENTAGEM
Sem substantivo: o verbo concorda com o número percentual ("1% faltou."; "20% faltaram."). Com substantivo: pode concordar com o percentual ou com o substantivo, conforme a construção ("1% dos candidatos faltou."; "30% dos candidatos foram aprovados."; "30% da turma foi aprovada."). Determinada por artigo ou pronome: "Os 20% dos candidatos foram convocados." Para a prova, observe a relação entre a porcentagem e o substantivo que vem depois; quando houver oscilação, a banca tende a evitar alternativas em que as duas formas seriam defensáveis.

"UM DOS QUE"
Admite o verbo no plural, porque o "que" retoma o grupo: "Ele é um dos candidatos que estudaram bastante." "Maria é uma das servidoras que foram promovidas." "Ele foi um dos que mais se destacaram." A lógica: ele pertence ao grupo dos que estudaram. Quando a construção destaca um único indivíduo, a análise considera o sentido e a sintaxe.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Concordância verbal II: que/quem, impessoais, verbo ser, horas, sujeito oracional, coletivos e SE', 40, $$PRONOME RELATIVO "QUE"
O verbo concorda com o antecedente: "Fui eu que resolvi a questão." "Fomos nós que resolvemos a questão." "Foram os candidatos que apresentaram os documentos." "Foi a servidora que organizou o processo." Regra prática: identifique a palavra antes do "que"; ela determina a concordância do verbo da oração relativa.

PRONOME RELATIVO "QUEM"
O verbo pode ficar na 3ª pessoa do singular ou concordar com o antecedente: "Fui eu quem resolveu a questão." / "Fui eu quem resolvi a questão." / "Fomos nós quem resolveu (resolvemos)." A forma com a 3ª pessoa do singular é tradicionalmente aceita.

VERBOS IMPESSOAIS (SEM SUJEITO: 3ª PESSOA DO SINGULAR)
Haver = existir, ocorrer, acontecer: "Havia muitos candidatos na sala." "Houve problemas durante a aplicação da prova." "Haverá novas convocações." "Há documentos pendentes." Errado: "Haviam muitos candidatos". Mesmo com "candidatos" no plural, o verbo fica no singular.
Haver indicando tempo decorrido: "Há dois anos estudo para concursos." "Havia meses que o processo estava parado." "Há três dias não recebo notícias."
Fazer indicando tempo ou fenômeno da natureza: "Faz dois anos que estudo." "Fazia meses que aguardávamos." "Faz muito calor nesta região." Errado: "Fazem dois anos que estudo."
Existir é pessoal e concorda: "Existem muitos candidatos." "Existia um problema." "Existirão novas oportunidades." Comparação: Havia candidatos / Existiam candidatos; Houve problemas / Existiram problemas; Haverá mudanças / Existirão mudanças. É das comparações mais cobradas.
Fenômenos da natureza em sentido próprio: "Choveu durante a madrugada." "Nevou na região serrana." "Ventava muito." "Trovejou durante a tempestade." Em sentido figurado, têm sujeito e concordam: "Choveram reclamações contra o atendimento." "Trovejaram críticas após a decisão."

VERBO SER
Horas: concorda com o número de horas — "É uma hora." "São duas horas." "São dez horas da manhã." Datas: "Hoje é dia 3 de dezembro." / "Hoje são 3 de dezembro." Distância: "São dois quilômetros até o tribunal." Quantidade, preço, medida em sentido global ("é muito", "é pouco", "é suficiente"): singular — "Dez reais é pouco." "Dois metros é suficiente." "Três horas é muito para essa atividade."

DAR, BATER E SOAR (HORAS)
Concordam com o número de horas quando as horas são o sujeito: "Deu uma hora." "Deram duas horas." "Bateram três horas no relógio." "Soaram dez horas." Se o sujeito for outro (o relógio): singular — "O relógio deu duas horas."

SUJEITO ORACIONAL
Quando o sujeito é uma oração inteira, o verbo da principal fica no singular: "É necessário que todos estudem." "Convém que os documentos sejam apresentados." "Basta que o candidato compareça." "Parece que haverá mudanças."

COLETIVOS
Singular: "A multidão gritou." "O grupo chegou cedo." "A equipe venceu a competição." "A maioria compareceu." Com complemento plural: "A multidão de pessoas gritou." / "gritaram." (a primeira forma destaca o coletivo; a segunda, os indivíduos).

O SE
Partícula apassivadora: o verbo concorda com o sujeito paciente — "Vendem-se casas." (= Casas são vendidas.) "Alugam-se imóveis." "Analisam-se os documentos." "Publicaram-se os resultados." "Entregaram-se os certificados." Dica: se der para passar para a voz passiva analítica, o "se" provavelmente é apassivador.
Índice de indeterminação do sujeito: verbo no singular, com verbos intransitivos, transitivos indiretos e de ligação — "Precisa-se de funcionários." "Necessita-se de servidores." "Vive-se bem naquela cidade." "Trata-se de assuntos importantes." "Confia-se nos resultados." Contraste: Vendem-se casas × Precisa-se de casas; Analisam-se documentos × Necessita-se de documentos; Publicam-se editais × Trata-se de editais. Pegadinha: "Precisam-se de funcionários" está errado; o correto é "Precisa-se de funcionários".

QUADRO-RESUMO
Sujeito simples: concorda com o núcleo. Composto antes do verbo: plural. Composto depois: plural ou núcleo mais próximo. Haver = existir: singular. Fazer (tempo): singular. Existir: concorda. Mais de um: geralmente singular. Um dos que: geralmente plural. SE apassivador: concorda com o sujeito paciente. SE indeterminador: singular. Sujeito oracional: singular. Fenômeno da natureza: singular no sentido próprio.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Concordância nominal: adjetivos, anexo, obrigado, meio, bastante, só, é proibido, menos, alerta, tal qual, possível e tratamento', 35, $$REGRA GERAL
Os termos que acompanham o substantivo concordam com ele em gênero e número: "O candidato preparado." "A candidata preparada." "Os candidatos preparados." "As candidatas preparadas." "O servidor dedicado / A servidora dedicada / Os servidores dedicados / As servidoras dedicadas."

ADJETIVO LIGADO A VÁRIOS SUBSTANTIVOS
Depois dos substantivos: pode ir ao plural (masculino plural, se os gêneros forem diferentes) ou concordar com o mais próximo — "Comprei livros e revistas novos." / "Comprei livros e revistas novas." "O servidor e a diretora atentos participaram da reunião." Antes dos substantivos: concorda com o mais próximo — "Excelente atendimento e organização." "Excelente organização e atendimento." Gêneros diferentes, adjetivo referido aos dois: masculino plural — "A servidora e o funcionário dedicados foram elogiados."
Um substantivo e vários adjetivos: "A administração pública federal e estadual." / "...federal e a estadual." "Os setores administrativo e financeiro." / "O setor administrativo e o financeiro." A repetição do artigo ajuda a mostrar que são elementos diferentes.

ANEXO, INCLUSO, APENSO
Variam com o substantivo: "Segue anexo o documento." "Seguem anexos os documentos." "Segue anexa a declaração." "Seguem anexas as declarações." "O comprovante está incluso." "As taxas estão inclusas." "O processo está apenso." "As informações estão apensas." A expressão "em anexo" é invariável: "Segue em anexo o documento." "Seguem em anexo os documentos."

OBRIGADO, MESMO, PRÓPRIO, QUITE
Obrigado concorda com quem agradece: obrigado, obrigada, obrigados, obrigadas. Mesmo (= próprio) varia — "Ela mesma resolveu a questão." "Eles mesmos resolveram." Como advérbio ("realmente", "até"), é invariável — "Eles estavam mesmo cansados." Próprio varia — "Ela própria elaborou o documento." "Eles próprios organizaram o evento." Quite varia — "Estou quite com minhas obrigações." "Estamos quites."

MEIO
Numeral (metade): varia — "meia garrafa", "meia hora", "meio quilo", "meio livro". Advérbio (um pouco): invariável — "A candidata estava meio nervosa." "Os candidatos estavam meio nervosos." "As servidoras ficaram meio preocupadas." Errado: "meias nervosas".

BASTANTE, MUITO, POUCO, CARO, BARATO
Bastante (acompanha substantivo, = muitos): varia — "Havia bastantes candidatos." Bastante advérbio (modifica adjetivo ou verbo): invariável — "Estavam bastante preparados." "Estudaram bastante." Muito e pouco: determinantes variam ("muitos documentos", "poucas propostas"); advérbios são invariáveis ("muito preparadas", "pouco preparadas", "estudaram muito"). Caro e barato: adjetivos variam ("Os livros são caros."); advérbios são invariáveis ("Os livros custaram caro.", "As apostilas custaram barato.").

SÓ × SÓS
Só = sozinho: varia — "O servidor estava só." "Os servidores estavam sós." Só = somente: invariável — "Só os candidatos aprovados serão convocados." "Elas só estudaram Português."

É PROIBIDO, É NECESSÁRIO, É PERMITIDO, É BOM
Sem artigo ou determinante: masculino singular — "É proibido entrada." "É necessário paciência." "É permitido entrada de funcionários." "É bom água durante o exercício." Com artigo ou determinante: concorda com o substantivo — "É proibida a entrada." "É necessária a paciência." "É permitida a entrada de funcionários." "É boa a água desta fonte." Mais natural: "É proibida a entrada." "É necessário o preenchimento do formulário." "É permitida a consulta ao edital."

ALERTA E MENOS
Alerta, como advérbio, permanece invariável: "Os servidores ficaram alerta." "As equipes permaneceram alerta." Como substantivo, pode variar: "Foram emitidos vários alertas." Menos é invariável: "menos candidatas", "menos candidatos", "menos preocupadas"; nunca "menas".

TAL QUAL
"Tal" concorda com o termo anterior; "qual" concorda com o posterior: "O filho é tal qual o pai." "Os filhos são tais quais os pais." "A filha é tal qual a mãe." "As filhas são tais quais as mães."

POSSÍVEL
Com "o mais ... possível", fica no singular: "Responda o mais rápido possível." Com expressão plural, concorda com o artigo plural: "As respostas mais completas possíveis." "Foram apresentadas as soluções mais simples possíveis." "O menor número de erros possível."

PRONOMES DE TRATAMENTO
O verbo fica na 3ª pessoa; o adjetivo concorda com a pessoa a quem o tratamento se refere: "Vossa Excelência decidirá o processo." "Vossa Senhoria recebeu o documento." "Vossa Excelência está convocada." / "Vossa Excelência está correto." / "...correta."

AS 15 REGRAS PRIORITÁRIAS
1) Haver = existir: singular (Havia candidatos). 2) Fazer = tempo: singular (Faz dois anos). 3) Existir concorda (Existem documentos). 4) Mais de um: geralmente singular. 5) Um dos que: geralmente plural no relativo. 6) Sujeito composto antes do verbo: plural. 7) A maioria: singular ou plural. 8) Vendem-se casas: concorda com o paciente. 9) Precisa-se de funcionários: singular. 10) Meio = um pouco: invariável. 11) Bastante + substantivo: variável. 12) Bastante + adjetivo: invariável. 13) Anexo: variável. 14) Em anexo: invariável. 15) Menos: invariável.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Concordância verbal', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Concordância nominal e revisão geral', 10, $$Atenção a anexo, meio, bastante, só, menos e "é proibido".$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Complementares (casos novos do módulo)', 12, $$Dez questões sobre os casos que o Módulo 6 não treinava: "ou", sujeito oracional, horas, dar/bater, tal qual, possível, tratamento, mesmo/próprio, caro/barato e "uma das que".$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'revisao', 'Ajustes no material, plano de estudo, autoavaliação e próximo módulo', 8, $$AJUSTES FEITOS NO MATERIAL ORIGINAL
Questão 2: a alternativa C ("A maioria dos candidatos foram aprovados") também estava correta; foi reescrita para que só a B fique correta. Texto: o exemplo de "quem" ("Foram os candidatos quem apresentou...") foi trocado por exemplo mais claro; o exemplo de "possível" foi reescrito para "Responda o mais rápido possível" e "as soluções mais simples possíveis", que seguem a regra do artigo. Este módulo retoma e amplia o Módulo 6: se estiver sem tempo, priorize os blocos de casos novos e as questões 21 a 30. Os erros entram automaticamente no caderno de erros do app.

PLANO DE ESTUDO (cerca de 3h20)
45 min — concordância verbal (regras gerais); 40 min — casos especiais e verbos impessoais; 40 min — concordância nominal; 35 min — tabelas e pegadinhas; 30 min — questões; 10 min — anotar os erros. Revisão: no dia seguinte, haver, fazer, existir e o "se"; em 7 dias, refazer as questões com dificuldade; em 30 dias, revisão geral de concordância.

AUTOAVALIAÇÃO (RESPONDA SEM CONSULTAR)
Por que "havia candidatos" fica no singular? Diferença entre "havia problemas" e "existiam problemas". Por que "vendem-se casas" e "precisa-se de funcionários". Como funciona a concordância com "a maioria dos candidatos". Regra de "mais de um". Como funciona "um dos que". Diferença entre "meio nervosa" e "meia hora". Quando "bastante" varia. Diferença entre "anexo" e "em anexo". Por que "menos" nunca varia. Como funcionam "é proibido" e "é proibida".

PRÓXIMO MÓDULO
Módulo 10 — pontuação: vírgula (usos obrigatórios e proibidos), separação de sujeito e predicado, aposto e vocativo, orações coordenadas e subordinadas, orações adjetivas explicativas e restritivas, ponto e vírgula, dois-pontos, travessão e mudança de sentido, com 20 questões comentadas. Uma vírgula fora do lugar pode mudar o sentido de uma frase.
Marque este bloco como concluído para fechar o Módulo 9.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Haviam muitos candidatos aguardando a convocação.","B":"Fazem três anos que o servidor trabalha no tribunal.","C":"Existem documentos pendentes de análise.","D":"Houveram problemas durante a aplicação da prova.","E":"Faziam meses que o processo estava parado."}'::jsonb,
   'C', '"Existir" é pessoal e concorda com o sujeito. "Haver" (existir/ocorrer) e "fazer" (tempo) são impessoais: havia, faz, houve, fazia.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"A maioria dos candidatos foram aprovada.","B":"A maioria dos candidatos foi aprovada.","C":"A maioria dos candidato foram aprovados.","D":"A maioria dos candidatos será aprovados.","E":"A maioria dos candidatos estavam aprovado."}'::jsonb,
   'B', 'O núcleo é "maioria" (feminino singular): "foi aprovada". (Alternativa C reescrita: o original trazia "foram aprovados", também correto.)'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está de acordo com a norma-padrão.',
   '{"A":"Mais de um candidato faltaram à prova.","B":"Mais de um servidor foram convocados.","C":"Mais de um candidato faltou à prova.","D":"Mais de um documentos foram apresentados.","E":"Mais de uma candidata compareceram."}'::jsonb,
   'C', '"Mais de um" leva, em regra, o verbo ao singular.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Vendem-se casa naquela região.","B":"Aluga-se imóveis comerciais.","C":"Analisam-se os documentos apresentados.","D":"Precisam-se de funcionários.","E":"Necessitam-se de servidores."}'::jsonb,
   'C', '"Analisam-se os documentos": SE apassivador; o verbo concorda com o sujeito paciente. "Precisar de" e "necessitar de" pedem o singular (SE indeterminador).'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está corretamente empregado.',
   '{"A":"Houveram diversas reclamações.","B":"Haviam muitos documentos pendentes.","C":"Existia várias possibilidades.","D":"Existem várias possibilidades.","E":"Fazem dois meses que aguardo resposta."}'::jsonb,
   'D', '"Existir" concorda com "várias possibilidades". As demais usam "haver" e "fazer" impessoais no plural, ou "existia" no singular.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"Fui eu que resolveu o problema.","B":"Fomos nós que resolveu o problema.","C":"Fui eu que resolvi o problema.","D":"Foram eles que resolveu o problema.","E":"Fomos nós que resolveu os problemas."}'::jsonb,
   'C', 'Com o relativo "que", o verbo concorda com o antecedente: "eu que resolvi".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Um dos candidatos que mais se destacou foram convocados.","B":"Um dos candidatos que mais se destacaram foi convocado.","C":"Um dos candidatos que mais se destacou foram convocado.","D":"Um dos candidatos que mais se destacaram foram convocado.","E":"Um dos candidatos que mais se destacou foi convocados."}'::jsonb,
   'B', '"Que mais se destacaram" concorda com "candidatos" (plural); "foi convocado" concorda com "um" (singular).'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Nem o diretor nem os funcionários compareceu.","B":"Nem o diretor nem os funcionários compareceram.","C":"Nem os funcionários nem o diretor compareceram-se.","D":"Nem o diretor nem os funcionários comparecia.","E":"Nem o diretor nem os funcionários comparecerá."}'::jsonb,
   'B', 'Com "nem... nem" ligando termos do sujeito, o verbo normalmente vai ao plural.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"30% dos candidatos foi aprovado.","B":"30% dos candidatos foram aprovados.","C":"30% dos candidatos foi aprovados.","D":"30% dos candidato foram aprovado.","E":"30% dos candidatos foram aprovada."}'::jsonb,
   'B', 'Percentual e substantivo plural: verbo e particípio no plural.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Choveram durante toda a noite.","B":"Choveu reclamações contra o atendimento.","C":"Choveram reclamações contra o atendimento.","D":"Trovejaram durante a tempestade, sem sujeito expresso e em sentido próprio.","E":"Fazem muito calor nesta cidade."}'::jsonb,
   'C', 'Em sentido figurado, "chover" tem sujeito ("reclamações") e concorda. Em sentido próprio é impessoal (choveu, trovejou, faz calor).'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância nominal.',
   '{"A":"Segue anexo as declarações solicitadas.","B":"Seguem anexas as declarações solicitadas.","C":"Segue anexas as declarações solicitadas.","D":"Seguem anexo as declarações solicitadas.","E":"Segue anexado as declarações solicitadas."}'::jsonb,
   'B', '"Anexas" concorda com "declarações"; o verbo "seguem" também vai ao plural.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “meio” está corretamente empregada.',
   '{"A":"As candidatas estavam meias preocupadas.","B":"Os servidores estavam meios cansados.","C":"A servidora estava meio nervosa.","D":"As funcionárias estavam meias nervosas.","E":"Os candidatos estavam meios preparados."}'::jsonb,
   'C', '"Meio" (= um pouco) é advérbio e invariável.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Muito candidatos compareceram.","B":"Bastante candidatos foram convocados.","C":"Havia bastantes candidatos na sala.","D":"As candidatas estavam bastantes preparadas.","E":"Os servidores trabalharam bastantes."}'::jsonb,
   'C', '"Bastantes" acompanha o substantivo e equivale a "muitos". Como advérbio ("bastante preparadas", "trabalharam bastante") é invariável.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância nominal está correta.',
   '{"A":"As servidoras disseram obrigado.","B":"Os funcionários disseram obrigada.","C":"A candidata disse obrigada.","D":"Os candidatos disseram obrigadas.","E":"A servidora disse obrigado."}'::jsonb,
   'C', '"Obrigado(a)" concorda com quem agradece.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"É proibido a entrada de pessoas não autorizadas.","B":"É proibida entrada de pessoas não autorizadas.","C":"É proibida a entrada de pessoas não autorizadas.","D":"São proibido as entradas de pessoas não autorizadas.","E":"É proibidos a entrada de pessoas não autorizadas."}'::jsonb,
   'C', 'Com artigo ("a entrada"), a expressão concorda com o substantivo.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância nominal.',
   '{"A":"As servidoras estavam sós na sala.","B":"As servidoras estavam só na sala, no sentido de sozinhas.","C":"Os funcionários estavam sós na sala, no sentido de somente.","D":"Só os documentos estavam sós disponíveis.","E":"As candidatas estavam só, no sentido de sozinhas."}'::jsonb,
   'A', '"Sós" (= sozinhas) varia. "Só" (= somente) é invariável.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Havia menos candidatas do que o esperado.","B":"Havia menas candidatas do que o esperado.","C":"As servidoras estavam menas preocupadas.","D":"Os candidatos tinham menas informações.","E":"Foram convocadas menas pessoas."}'::jsonb,
   'A', '"Menos" é invariável; "menas" não existe na norma-padrão.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Os documentos seguem em anexos.","B":"Segue em anexo os documentos.","C":"Seguem em anexo os documentos.","D":"Seguem em anexas os documentos.","E":"Segue anexos os documentos."}'::jsonb,
   'C', '"Em anexo" é invariável; o verbo "seguem" concorda com "os documentos".'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente empregadas.',
   '{"A":"Os candidatos estavam bastante preparados e apresentaram bastantes documentos.","B":"Os candidatos estavam bastantes preparados e apresentaram bastante documentos.","C":"Os candidatos estavam bastantes preparados e apresentaram bastantes documentos.","D":"Os candidatos estavam bastante preparados e apresentaram bastante documentos.","E":"Os candidatos estavam bastantes preparado e apresentaram bastantes documentos."}'::jsonb,
   'A', '"Bastante preparados": advérbio, invariável. "Bastantes documentos": acompanha substantivo, varia.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Desafio VUNESP: assinale a alternativa em que todas as concordâncias estão de acordo com a norma-padrão.',
   '{"A":"Haviam muitos candidatos, e as declarações seguem anexo.","B":"Fazem dois anos que existem problemas no setor.","C":"Havia muitos candidatos, e seguem anexas as declarações.","D":"Precisam-se de funcionários, e as candidatas estavam meias nervosas.","E":"Existia muitos documentos, e os servidores estavam sós, no sentido de somente."}'::jsonb,
   'C', '"Havia" (impessoal), "seguem" e "anexas" concordam com "declarações". As demais contêm "haviam", "fazem", "precisam-se", "meias" ou "existia" com plural.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao sujeito ligado por “ou” com ideia de exclusão.',
   '{"A":"João ou Pedro serão escolhidos para a vaga única.","B":"João ou Pedro será escolhido para a vaga única.","C":"João ou Pedro foram escolhidos para a vaga única.","D":"João ou Pedro serão escolhido para a vaga única.","E":"João ou Pedro foi escolhidos para a vaga única."}'::jsonb,
   'B', 'Com "ou" excludente (só um ocupará a vaga única), o verbo fica no singular.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância com sujeito oracional.',
   '{"A":"São necessários que todos estudem.","B":"É necessário que todos estudem.","C":"São necessário que todos estudem.","D":"É necessários que todos estudem.","E":"Convêm que os documentos sejam apresentados."}'::jsonb,
   'B', 'O sujeito é a oração "que todos estudem": o verbo principal e o predicativo ficam no singular. Em E, o correto é "Convém".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância do verbo “ser” com horas.',
   '{"A":"Já é duas horas da tarde.","B":"Já são duas horas da tarde.","C":"Já é uma horas da tarde.","D":"Já são uma hora da tarde.","E":"Foi duas horas da tarde."}'::jsonb,
   'B', 'O verbo ser concorda com o número de horas: "são duas horas"; "é uma hora".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto a “dar”, “bater” e “soar” indicando horas.',
   '{"A":"O relógio deram duas horas.","B":"O relógio deu duas horas.","C":"Deu duas horas no relógio.","D":"Soou dez horas no relógio.","E":"Bateu três horas no relógio."}'::jsonb,
   'B', 'O sujeito é "o relógio" (singular): "deu". Quando as horas são o sujeito, o verbo concorda com elas ("Deram duas horas", "Soaram dez horas", "Bateram três horas").'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Complete: “Os filhos são ________ os pais.”',
   '{"A":"tal qual","B":"tais qual","C":"tais quais","D":"tal quais","E":"tal e qual"}'::jsonb,
   'C', '"Tal" concorda com o termo anterior (os filhos: tais) e "qual" com o posterior (os pais: quais).'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Complete: “Foram apresentadas as soluções mais simples ________.”',
   '{"A":"possível","B":"possíveis","C":"possívels","D":"possivel","E":"possivelmente"}'::jsonb,
   'B', 'Com expressão plural ("as soluções mais simples"), "possível" concorda: "possíveis". No singular: "o mais rápido possível".'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância com pronome de tratamento.',
   '{"A":"Vossa Excelência decidireis o processo.","B":"Vossa Excelência decidirá o processo.","C":"Vossa Excelência decidiremos o processo.","D":"Vossa Excelência decidiram o processo.","E":"Vossa Excelência decidis o processo."}'::jsonb,
   'B', 'Pronomes de tratamento exigem o verbo na 3ª pessoa.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância com “mesmo” ou “próprio” está correta.',
   '{"A":"Elas mesmo resolveram a questão.","B":"Elas mesmas resolveram a questão.","C":"Elas própria elaboraram o documento.","D":"Eles mesma resolveram a questão.","E":"As servidoras próprio revisaram o texto."}'::jsonb,
   'B', '"Mesmo" e "próprio" (reforço) concordam com o termo a que se referem: "elas mesmas".'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto a “caro” e “barato”.',
   '{"A":"As apostilas custaram caras.","B":"As apostilas custaram caro.","C":"Os livros são caro.","D":"Os livros custaram baratos.","E":"Os livros custaram baratas."}'::jsonb,
   'B', 'Com "custar", "caro" e "barato" são advérbios e invariáveis. Como adjetivos, variam ("os livros são caros").'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Complete: “Maria é uma das servidoras que ________ promovidas.”',
   '{"A":"foi","B":"foram","C":"fui","D":"fomos","E":"era"}'::jsonb,
   'B', 'Em "uma das que", o verbo da oração relativa concorda com o grupo (servidoras): "foram promovidas".')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
