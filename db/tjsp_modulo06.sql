-- TJSP — Bloco I (Língua Portuguesa) — Módulo 6: concordância verbal e nominal.
-- Integra o texto do módulo + o conteúdo dos 7 resumos enviados em imagem (verbo ser, núcleos sinônimos, nomes plurais etc.).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 6 (Módulo 6).
delete from days where track = 'tjsp' and week = 101 and day_number = 6;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 6, 'Concordância verbal e nominal: sujeito, impessoais, SE, verbo ser, adjetivos e palavras especiais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Concordância verbal I: regra geral, sujeito simples, coletivos, partitivas e sujeito composto', 35, $$O QUE É CONCORDÂNCIA
Relação de harmonia gramatical entre palavras da oração. Concordância verbal: o verbo concorda com o sujeito em número e pessoa ("O servidor analisou o documento." / "Os servidores analisaram o documento."). Concordância nominal: artigos, adjetivos, numerais e pronomes concordam com o substantivo em gênero e número ("O documento correto." / "As decisões corretas.").
Dica dos seus resumos: verifique se todos os verbos estão flexionados corretamente e atente-se às orações longas — o verbo sempre concorda com o sujeito.

REGRA GERAL
O verbo concorda com o NÚCLEO do sujeito. Sujeito singular: "O funcionário compareceu ao tribunal." Plural: "Os funcionários compareceram ao tribunal." Composto: "O magistrado e o servidor analisaram o processo." (dois núcleos: plural). Exemplos de sujeito simples: "Os atletas se cumprimentaram." (3ª pessoa do plural); "Nós acordamos cedo." (1ª pessoa do plural); "As saúvas eram uma praga."; "Tu não és inimiga dele, não?"
Atenção ao núcleo: a banca coloca palavras entre o sujeito e o verbo para confundir. "O conjunto de documentos foi encaminhado." (núcleo: conjunto). "A quantidade de servidores aumentou." (núcleo: quantidade). "Os documentos do processo foram examinados." (núcleo: documentos). Macete: encontre o núcleo do sujeito antes de olhar para o verbo.
Exemplo de oração longa (resumo em imagem): "Ademais, a má organização espacial e a distribuição desigual de renda, geradas pela ineficiente gestão governamental, contribuem para o agravamento do problema." — o sujeito é composto (dois núcleos), logo o verbo vai ao plural: "contribuem", não "contribui".

COLETIVOS
O verbo geralmente fica no singular: "A equipe trabalhou." "O grupo compareceu." "A comissão analisou o recurso." Com termo plural depois: "A equipe de servidores compareceu." "O grupo de candidatos foi convocado." (singular é a concordância tradicional).
Coletivo especificado (acompanhado de expressão no plural): o verbo fica no singular ou vai ao plural — "Um bando de aves voou / voaram." "A multidão de fãs gritou / gritaram."

EXPRESSÕES PARTITIVAS
A maioria de, grande parte de, a maior parte de, metade de, uma parcela de, parte de: o verbo pode ir ao singular ou ao plural. Singular (enfatiza o conjunto): "A maioria dos candidatos foi aprovada." "Grande parte dos documentos estava correta." Plural (enfatiza os indivíduos): "A maioria dos candidatos foram aprovados." "Grande parte dos servidores participaram da reunião." As duas costumam ser admitidas.
Pegadinha: não confunda com estruturas cujo núcleo é obrigatoriamente singular — "A quantidade de documentos aumentou." (o núcleo é "quantidade").

NOMES PRÓPRIOS NO PLURAL
Sem artigo, o verbo geralmente fica no singular: "Estados Unidos é uma potência econômica." (com artigo plural, o verbo vai ao plural): "Os Estados Unidos são uma potência econômica." Títulos de obras: "Memórias Póstumas de Brás Cubas é uma obra importante." (sem artigo, singular) × "Os Lusíadas são uma obra importante." (com artigo plural, plural). Regra do seu resumo: com artigo = plural.

SUJEITO COMPOSTO
Antes do verbo: verbo no plural — "O servidor e o magistrado assinaram o documento."; "A esposa e o amigo seguem sua marcha."; "Maria e José conversaram até de madrugada." Não se concorda "por aproximação" quando o sujeito composto vem antes do verbo: errado "Pai e filho saiu"; certo "Pai e filho saíram".
Depois do verbo: o verbo vai ao plural ou concorda com o núcleo mais próximo (concordância atrativa) — "Compareceram o servidor e o magistrado." / "Compareceu o servidor e o magistrado."; "Discursaram diretor e professores." / "Discursou diretor e professores."; "Já chegaram a Curitiba o presidente e sua comitiva." / "Já chegou a Curitiba o presidente e sua comitiva."; "Aqui reina a paz e a alegria de futuros calouros." / "No Dom Bosco, reinam a paz e a alegria de futuros calouros."
Atenção: em uma das apostilas de origem aparece a frase "o verbo vai ao plural quando o sujeito composto aparece depois do verbo" — trata-se de imprecisão: a regra geral do plural vale para o sujeito ANTES do verbo; depois do verbo, admite-se o plural ou a concordância com o núcleo mais próximo (como mostram os próprios exemplos da apostila).
Núcleos sinônimos: com sujeito composto anteposto formado por núcleos sinônimos, o verbo pode ficar no singular ou ir ao plural — "A coragem e o destemor caracteriza / caracterizam seu comportamento."

PESSOAS GRAMATICAIS DIFERENTES
O verbo vai ao plural e concorda com a pessoa que tem prioridade: 1ª (eu, nós) prevalece sobre a 2ª (tu, vós) e a 3ª; a 2ª prevalece sobre a 3ª (ele, eles). 1ª + 2ª → 1ª plural; 1ª + 3ª → 1ª plural; 2ª + 3ª → 2ª plural. "Eu e o servidor analisaremos os documentos." "Eu e você resolveremos o problema." "Nós, vós e eles vamos à festa." "Foi o que fizemos Capitu e eu." "Tu e ele falais outra língua?" (2ª plural, na norma tradicional). "Eu, tu e ele vimos" (errado: viu). Na linguagem atual, com "vocês", o verbo vai à 3ª plural: "Você e o magistrado analisarão os documentos."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Concordância verbal II: expressões, que/quem, verbos impessoais e verbo ser', 35, $$EXPRESSÕES QUE EXIGEM ATENÇÃO
Mais de um: em regra, verbo no singular — "Mais de um candidato faltou." "Mais de um servidor compareceu." "Mais de um aluno foi aprovado." Plural quando há reciprocidade ("Mais de um candidato se cumprimentaram.") ou repetição da expressão ("Mais de um servidor, mais de um magistrado participaram da reunião."). Com expressões como "mais de cinco", "menos de", "cerca de", o verbo concorda com o numeral: "Mais de cinco alunos foram aprovados."
Um ou outro: singular — "Um ou outro candidato faltou."
Nem um nem outro: em regra singular — "Nem um nem outro compareceu." (forma mais segura; o plural aparece em certas construções, conforme o contexto.)
Cada um: singular — "Cada um dos servidores recebeu uma cópia." "Cada candidato deverá apresentar documento." Pegadinha: o plural depois de "de" não leva o verbo ao plural.

QUE E QUEM
Pronome relativo "que": o verbo concorda com o antecedente — "Fui eu que resolvi o problema." "Fomos nós que resolvemos." "Foram os servidores que analisaram os documentos." Atenção ao antecedente real: "Eles pertencem à comunidade árabe imigrante na França e na Bélgica, que vive em guetos nas grandes cidades." (o antecedente é "comunidade", singular; por isso "vive", e não "vivem").
Pronome relativo "quem": o verbo pode ficar na 3ª pessoa do singular ou concordar com o antecedente — "Fui eu quem resolveu o problema." / "Fui eu quem resolvi o problema."

VERBOS IMPESSOAIS (SEM SUJEITO: 3ª PESSOA DO SINGULAR)
HAVER com sentido de existir ou ocorrer: "Havia muitos candidatos na sala." "Há documentos pendentes." "Houve problemas no sistema." EXISTIR não é impessoal: "Existiam muitos candidatos." "Existem documentos pendentes." Haver × existir: Havia documentos / Existiam documentos; Há servidores / Existem servidores; Houve problemas / Ocorreram problemas. Errado: "Haviam muitos documentos."
HAVER indicando tempo decorrido: "Há dois anos, o servidor foi nomeado." "Havia muitos meses que o processo aguardava análise." "Há três dias não compareço ao trabalho."
FAZER indicando tempo decorrido ou fenômeno: "Faz três anos que estudo." "Faz muito calor." "Fazia meses que aguardávamos." Errado: "Fazem cinco meses." Compare: "Os servidores fazem os relatórios." (verbo pessoal, sujeito "os servidores") × "Faz dois anos que os servidores trabalham." (tempo, impessoal).
Fenômenos da natureza (sentido literal): "Choveu ontem." "Nevou durante a madrugada." "Trovejou muito." Em sentido figurado, o verbo passa a ter sujeito e concorda: "Choveram críticas sobre a decisão." Pegadinha: a banca pode usar o verbo de fenômeno em sentido figurado.
Cuidado com o auxiliar: "Haviam sido publicados os editais" é possível, porque aí "haver" é auxiliar da locução passiva e concorda com "os editais"; já o "haver" existencial não varia.

VERBO SER
Se o sujeito ou o predicativo é pronome pessoal, o verbo ser concorda obrigatoriamente com ele: "O responsável sou eu." "Ela era as preocupações do pai." (o verbo concorda com o pronome "ela", não com "as preocupações"). Observe a regra da pessoa: "Fui eu quem resolveu." / "Foi o que fizemos Capitu e eu."$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Concordância verbal III: o SE, porcentagem, fração e coletivos', 20, $$O SE — PARTÍCULA APASSIVADORA × ÍNDICE DE INDETERMINAÇÃO
Partícula apassivadora (voz passiva sintética): o verbo concorda com o sujeito paciente. "Vende-se uma casa." "Vendem-se casas." "Publicou-se o edital." "Publicaram-se os editais." Equivale a: "Casas são vendidas." / "Os editais foram publicados."
Índice de indeterminação do sujeito: o verbo fica no singular; ocorre principalmente com verbos intransitivos, transitivos indiretos e de ligação — "Precisa-se de servidores." "Trabalha-se muito." "Vive-se bem aqui." "Confia-se no procedimento." "Trata-se de assuntos importantes." (a expressão "trata-se de" é muito cobrada e fica no singular.)
Diferença: Vendem-se casas (apassivadora, plural) × Precisa-se de casas (indeterminação, singular); Publicam-se editais (plural) × Trata-se de assuntos importantes (singular).

PORCENTAGEM
A concordância pode ser feita com o numeral ou com o substantivo que acompanha a porcentagem, conforme a construção. Sem substantivo: "10% faltaram." "1% faltou." Com substantivo: "10% dos candidatos faltaram." "1% dos candidatos faltou." Com substantivo singular: "30% da população compareceu." Com substantivo plural: "30% dos servidores compareceram." Observação: este é um ponto em que há oscilação entre gramáticos; nas questões, a banca tende a evitar alternativas em que ambas as concordâncias seriam defensáveis — escolha a que concorda com o termo determinado e confira se o enunciado pede a forma mais segura.

FRAÇÕES
O verbo concorda com o numeral fracionário: "Um terço dos candidatos foi aprovado." "Dois terços dos candidatos foram aprovados."

COLETIVOS (RESUMO)
Verbo no singular: "A comissão analisou o recurso." Se o coletivo vier seguido de termo plural (coletivo especificado), o verbo pode ficar no singular ou ir ao plural: "Um bando de aves voou / voaram."$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Concordância nominal: adjetivos, é proibido/necessário, anexo, meio, bastante, só e outras palavras', 35, $$REGRA GERAL
Artigo, adjetivo, pronome e numeral concordam em gênero e número com o substantivo. "O servidor competente." "A servidora competente." "Os servidores competentes." "Os dois lindos meninos ganharam belos presentes."

ADJETIVO REFERIDO A VÁRIOS SUBSTANTIVOS
Adjetivo ANTES dos substantivos: concorda com o mais próximo, funcionando como adjunto adnominal — "Excelente servidor e magistrado." "Boa organização e planejamento." "Linda filha e bebê."
Adjetivo DEPOIS dos substantivos (adjunto): concorda com o mais próximo ou vai ao plural (masculino plural, se houver gêneros diferentes) — "Encontramos uma mulher e um homem preocupado." / "Encontramos uma mulher e um homem preocupados." "Pronúncia e vocabulário perfeito." / "Pronúncia e vocabulário perfeitos." "Vocabulário e pronúncia perfeita." / "Vocabulário e pronúncia perfeitos."
Adjetivo PREDICATIVO: concorda com o sujeito — "O documento está correto." "As petições estão corretas." Com sujeito composto, normalmente o plural: "O servidor e a magistrada estavam preocupados." (masculino plural se houver gêneros diferentes); em alguns contextos admite-se o mais próximo, como em "Permaneceram fechados a porta e o portão."

DOIS ADJETIVOS PARA UM SUBSTANTIVO
Duas formas: colocar artigo antes do último adjetivo, com o substantivo no singular — "Adoro a comida italiana e a chinesa."; ou colocar o substantivo e o artigo no plural — "Adoro as comidas italiana e chinesa." Também: "Adorava comida salgada e gordurosa." (adjetivos no singular, em gênero e número com o substantivo).

É PROIBIDO, É NECESSÁRIO, É BOM...
Sem determinante (artigo, pronome etc.): invariáveis — "É proibido entrada." "É necessário paciência." "É permitido acesso." "Água é bom." Com determinante: concordam com o substantivo — "É proibida a entrada." "É necessária a paciência." "É permitido o acesso." "É permitida a entrada." "A água é boa."

ANEXO, INCLUSO, OBRIGADO, PRÓPRIO, LESO, QUITE
Concordam com o substantivo a que se referem. Anexo: "Segue anexo o documento." "Seguem anexos os documentos." "Segue anexa a petição." "Seguem anexas as petições." A expressão "em anexo" é invariável: "Seguem os documentos em anexo." (não "em anexos"). Incluso: "A taxa está inclusa." "Os documentos estão inclusos." Obrigado concorda com quem agradece: homem — obrigado; mulher — obrigada; plural — obrigados, obrigadas. Quite: "Os servidores estão quites." "A servidora está quite." Mesmo e próprio (reforço) concordam: "Ela mesma elaborou o documento." "Eles mesmos resolveram a questão." "O próprio magistrado assinou." "As próprias servidoras revisaram." Cuidado: "mesmo" como advérbio ("realmente") pode ser invariável.

SÓ × SÓS
Só (somente): advérbio, invariável — "Só os servidores compareceram." "Só a magistrada assinou." Sós (sozinhos): adjetivo, variável — "Os servidores ficaram sós." "As servidoras ficaram sós."

BASTANTE
Advérbio (intensifica verbo, adjetivo ou advérbio): invariável — "Estudaram bastante." "Estavam bastante cansados." Pronome/adjetivo (acompanha substantivo): variável — "Havia bastantes documentos." "Bastantes candidatos compareceram."

MEIO
Advérbio (= um pouco): invariável — "A funcionária estava meio cansada." "Os candidatos estavam meio nervosos." Numeral (= metade): variável — "meia hora", "meio período", "meia página".

MENOS E ALERTA
Menos: sempre invariável — "menos candidatos", "menos documentos"; nunca "menas". Alerta: como advérbio, tradicionalmente invariável — "Os servidores ficaram alerta." "Os soldados estavam alerta." (há usos contemporâneos com variação em outras construções, mas a prova tradicional cobra a forma invariável como advérbio.)$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Pegadinhas, mapa mental e prévia do mapa de gramática', 15, $$PEGADINHAS MAIS COBRADAS — MEMORIZE OS PARES
Correto: Havia muitos documentos. Faz dois anos. Existem problemas. Vendem-se casas. Precisa-se de servidores. É proibida a entrada. É proibido entrada. Seguem anexos os documentos. Seguem os documentos em anexo. Elas estavam meio cansadas. Havia menos candidatos. Os servidores ficaram sós.
Incorreto: Haviam muitos documentos. Fazem dois anos. Existe problemas. Vende-se casas. Precisam-se de servidores. É proibido a entrada. Segue anexo os documentos. Seguem os documentos em anexos. Elas estavam meias cansadas. Havia menas candidatos.

MAPA MENTAL — CONCORDÂNCIA VERBAL
Sujeito simples: o verbo acompanha o núcleo. Sujeito composto: geralmente plural. Haver = existir: singular. Fazer = tempo decorrido: singular. Existir: concorda normalmente. Mais de um: geralmente singular. Cada um: singular. Que: concorda com o antecedente. Quem: geralmente singular, podendo concordar com o antecedente. SE apassivador: concorda com o sujeito paciente. SE indeterminador: singular. Verbo ser: concorda com o pronome pessoal. Porcentagem: atenção ao numeral e ao substantivo.
CONCORDÂNCIA NOMINAL
Artigo e adjetivo concordam com o substantivo. Meio (um pouco), bastante (intensidade), menos, alerta, só (somente) e "em anexo": invariáveis. Meio (metade), bastantes (quantidade), sós (sozinhos), anexo, incluso, obrigado, quite: variáveis. É proibido/necessário: atenção ao artigo.

PRÉVIA DO MAPA DE GRAMÁTICA (RESUMO ENVIADO EM IMAGEM)
Concordância verbal: o verbo concorda em número e pessoa com o sujeito ("Os alunos estudam"). Concordância nominal: adjetivos, artigos e pronomes concordam em gênero e número com o substantivo ("As casas grandes"). Crase: fusão da preposição "a" com o artigo definido feminino "a(s)" ou com pronomes demonstrativos ("Fui à escola"); não se usa crase antes de palavras masculinas, verbos e pronomes indefinidos ("Vou a pé"). Regência verbal: preposição exigida por determinados verbos ("Gosto de música"); regência nominal: relação entre nomes e suas preposições ("Ele é fiel aos princípios"). Colocação pronominal: próclise ("Me contaram a história"), ênclise ("Contaram-me a história"), mesóclise (futuro do presente e do pretérito: "Dar-lhe-ei um presente"). Pontuação: vírgula ("Ana, cansada, foi embora"), dois-pontos (explicações, exemplos, citações), travessão (diálogos ou destaque: "Ela respondeu — com firmeza — que aceitaria"). Esses temas serão aprofundados nos Módulos 7 a 10.

DICA DE USO
Um dos resumos em imagem cita "competências 1, 3 e 4" de redação (modelo de prova de redação com critérios). A prova do TJSP para este cargo não tem redação; o aproveitamento aqui é a regra gramatical, não a correção de texto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Nível básico', 8, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Nível intermediário', 8, $$Atenção a "mais de um", "cada um", que/quem e ao SE.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Nível avançado', 8, $$Partitivas, porcentagem, SE e concordância nominal.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Nível VUNESP / desafio', 10, $$Questões com mais de uma regra em jogo.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 31 — Complementares (criadas a partir dos seus resumos em imagem)', 14, $$Onze questões extras sobre os pontos que os resumos trazem e o texto base não treinava: verbo ser com pronome pessoal, núcleos sinônimos, sujeito composto posposto, adjetivo posposto, dois adjetivos para um substantivo, coletivo especificado, que/quem em oração longa.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'revisao', 'Desempenho, correções feitas no material e checklist do Módulo 6', 8, $$COMO LER SEU DESEMPENHO
Nas 31 questões: 28 ou mais, excelente; 24 a 27, bom, com revisão dos erros; 20 a 23, reforce haver/fazer, SE e sujeito composto; abaixo de 20, releia a teoria e refaça em 2 ou 3 dias. Os erros entram automaticamente no caderno de erros do app.

CORREÇÕES FEITAS NO MATERIAL ORIGINAL (para você saber)
Questão 10: a alternativa A ("Trata-se de documentos importantes") também estava correta; foi trocada para que só a C ficasse correta. Questão 12: as alternativas foram reescritas para não haver concordâncias defensáveis nas duas formas com porcentagem. Questão 16: o texto original tinha duas corretas (D e E); a E foi alterada para "Havia sido publicados os editais", errada porque o auxiliar "haver" deve concordar com "os editais".

REVISÃO DE 24 HORAS — RESPONDA SEM CONSULTAR
Qual é o núcleo do sujeito em "A quantidade de documentos aumentou"? Quando o sujeito composto leva o verbo ao plural? O que muda se o sujeito composto vier depois do verbo? Como se concorda com pessoas gramaticais diferentes? Por que "haver" é impessoal? "Existir" varia? "Fazer" tempo varia? Diferença entre SE apassivador e SE de indeterminação. Quando "meio" varia? "Bastante"? "Só"? "Em anexo" varia? Como fica "É proibido/necessário" com e sem artigo? Como o verbo ser concorda com pronome pessoal?

CHECKLIST DE DOMÍNIO
Identifico o núcleo do sujeito; concordo sujeito composto antes e depois do verbo; aplico a prioridade das pessoas gramaticais; trato coletivos e partitivas; domino "mais de um", "cada um", "um ou outro" e "nem um nem outro"; concordo com "que" e "quem"; reconheço haver e fazer impessoais e diferencio de existir; distingo SE apassivador de SE indeterminador; aplico a regra do verbo ser; trato porcentagem e fração; concordo adjetivos com vários substantivos; uso "é proibido/necessário" com e sem artigo; domino anexo, incluso, obrigado, quite, mesmo, próprio, só/sós, bastante, meio, menos e alerta.

PRÓXIMO MÓDULO
Módulo 7 — regência verbal e nominal (verbos transitivos e preposições: assistir, aspirar, visar, obedecer, preferir, informar, pagar, perdoar, chegar, ir, e nomes com suas preposições), com relação com a crase.
Marque este bloco como concluído para fechar o Módulo 6.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Os documentos foi encaminhado ao setor.","B":"A servidora e o magistrado compareceu à audiência.","C":"Os candidatos apresentaram os documentos exigidos.","D":"A equipe de funcionários chegaram cedo.","E":"O conjunto de processos foram analisados."}'::jsonb,
   'C', '"Os candidatos apresentaram": sujeito plural, verbo plural. Nas demais: "foram encaminhados"; "compareceram"; "A equipe ... chegou" (núcleo: equipe); "O conjunto ... foi analisado" (núcleo: conjunto).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Complete: “________ muitos candidatos aguardando a divulgação do resultado.”',
   '{"A":"Haviam","B":"Havia","C":"Existia","D":"Faziam","E":"Ocorrerá"}'::jsonb,
   'B', '"Haver" com sentido de existir é impessoal e fica no singular: "Havia muitos candidatos". "Existia" e "Ocorrerá" não concordam com "candidatos" (plural).'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância nominal.',
   '{"A":"As servidoras estavam meio preocupadas.","B":"As servidoras estavam meias preocupadas.","C":"Os documentos estavam bastante incompletos, sendo “bastante” variável.","D":"Havia menas pessoas no local.","E":"Os candidatos estavam alerta, sendo “alerta” obrigatoriamente variável."}'::jsonb,
   'A', '"Meio" (= um pouco) é advérbio, invariável. "Bastante" advérbio é invariável; "menos" nunca varia; "alerta" advérbio é invariável.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Fazem três meses que o processo foi iniciado.","B":"Houveram diversas reclamações.","C":"Existem documentos pendentes.","D":"Haviam servidores no local.","E":"Fazem cinco anos que estudo."}'::jsonb,
   'C', '"Existir" é pessoal: concorda com "documentos pendentes". Em A e E, "fazer" (tempo) é impessoal: "faz"; em B, "houve"; em D, "havia".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Segue anexas as petições.","B":"Seguem anexo os documentos.","C":"Segue anexado as informações.","D":"Seguem anexos os documentos.","E":"Segue em anexos a petição."}'::jsonb,
   'D', '"Anexos" concorda com "documentos". Corretas seriam também "Seguem anexas as petições" e "em anexo" (invariável).'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância com o sujeito composto está correta.',
   '{"A":"O magistrado e o servidor analisou os autos.","B":"A petição e o recurso foi protocolado.","C":"O servidor e a magistrada compareceram.","D":"O documento e a certidão estava correta.","E":"O juiz e os funcionários chegou ao tribunal."}'::jsonb,
   'C', 'Sujeito composto antes do verbo: verbo no plural.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Mais de um candidato faltaram.","B":"Mais de um servidor compareceram.","C":"Mais de um candidato apresentou recurso.","D":"Mais de um magistrado decidiram o processo.","E":"Mais de um documento foram encaminhados."}'::jsonb,
   'C', '"Mais de um" leva, em regra, o verbo ao singular. O plural só ocorre com reciprocidade ou repetição da expressão.'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Cada um dos funcionários receberam uma cópia.","B":"Cada uma das candidatas apresentou seus documentos.","C":"Cada servidores apresentou documentos.","D":"Cada um dos processos foram analisados.","E":"Cada uma dos documentos foi arquivada."}'::jsonb,
   'B', '"Cada uma" é singular; o plural depois de "de" não leva o verbo ao plural.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Complete: “Fui eu que ________ os documentos, e foi ela quem ________ o relatório.”',
   '{"A":"revisou – elaborou","B":"revisei – elaborou","C":"revisaram – elaboraram","D":"revisei – elaboraram","E":"revisou – elaboraram"}'::jsonb,
   'B', 'Com "que", o verbo concorda com o antecedente ("eu": revisei). Com "quem", o verbo vai à 3ª pessoa do singular (elaborou).'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está corretamente empregado.',
   '{"A":"Trata-se os documentos importantes.","B":"Tratam-se de documentos importantes.","C":"Precisa-se de servidores qualificados.","D":"Necessitam-se de funcionários.","E":"Confiam-se no procedimento."}'::jsonb,
   'C', 'Verbos com preposição ("precisar de", "confiar em", "necessitar de", "tratar-se de"): SE indeterminador, verbo no singular. (Alternativa A ajustada: o texto original trazia "Trata-se de documentos importantes", também correta.)'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"A maioria dos candidatos foram aprovados, sendo essa concordância sempre proibida.","B":"A maioria dos candidatos foi aprovada.","C":"A maioria dos candidato foi aprovado.","D":"A maioria dos candidatos foram aprovada.","E":"A maioria dos candidatos foram aprovados, sendo o verbo obrigatoriamente plural."}'::jsonb,
   'B', 'Com a partitiva, o singular concorda com o núcleo "maioria". O plural também é admitido, mas A e E afirmam proibição/obrigatoriedade, o que é falso.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"1% da população compareceram.","B":"20% dos candidatos compareceu.","C":"20% dos candidatos compareceram.","D":"20% dos candidato compareceram.","E":"20% do candidatos compareceram."}'::jsonb,
   'C', '"20% dos candidatos compareceram": numeral e substantivo plural pedem plural. (Alternativas reescritas para evitar duas concordâncias defensáveis.)'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego do “se”.',
   '{"A":"Publica-se os editais.","B":"Publicam-se os editais.","C":"Precisa-se servidores.","D":"Registram-se de documentos.","E":"Trata-se questões complexas."}'::jsonb,
   'B', '"Os editais" é sujeito paciente: "Publicam-se os editais" = "Os editais são publicados". As demais erram a concordância ou a regência (precisar de, tratar-se de).'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância nominal está correta.',
   '{"A":"É proibida entrada de pessoas não autorizadas.","B":"É necessário a apresentação dos documentos.","C":"É permitida acesso ao sistema.","D":"É proibido a circulação de pessoas.","E":"É necessária a apresentação dos documentos."}'::jsonb,
   'E', 'Com artigo ("a apresentação"), a expressão concorda com o substantivo: "É necessária". Sem determinante, ficaria invariável ("É necessário paciência").'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Os documentos seguem em anexos.","B":"As servidoras estavam sós no setor.","C":"As servidoras estavam só no setor, significando sozinhas.","D":"Os candidatos estavam meios preocupados.","E":"As funcionárias estavam bastante cansadas, sendo “bastante” variável."}'::jsonb,
   'B', '"Sós" (= sozinhas) é adjetivo e varia. "Em anexo" é invariável; "meio" advérbio e "bastante" advérbio são invariáveis.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Assinale a alternativa correta segundo a norma-padrão.',
   '{"A":"Houveram problemas na análise.","B":"Fazem dez anos que o servidor foi nomeado.","C":"Existia vários documentos pendentes.","D":"Houve diversas alterações no procedimento.","E":"Havia sido publicados os editais."}'::jsonb,
   'D', '"Houve" (= ocorreu) é impessoal. Em E, "haver" é auxiliar e deve concordar com "os editais": "Haviam sido publicados". (O original trazia "Haviam sido publicados os editais", correta; a alternativa foi alterada para que só a D fique correta.)'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Nem um nem outro candidatos compareceram.","B":"Um ou outro servidor apresentaram recurso.","C":"Nem um nem outro compareceu.","D":"Cada um dos candidatos foram convocados.","E":"Mais de um documento foram analisados."}'::jsonb,
   'C', '"Nem um nem outro compareceu": singular, a forma tradicional. "Um ou outro" e "cada um" levam o singular; "mais de um", em regra, também.'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Os Estados Unidos participou da reunião.","B":"Minas Gerais possuem grande importância histórica.","C":"As férias foi cancelada.","D":"Os Lusíadas são uma obra literária importante.","E":"Memórias Póstumas de Brás Cubas são uma obra de Machado de Assis."}'::jsonb,
   'D', 'Com artigo plural ("Os Lusíadas"), o verbo vai ao plural. Sem artigo ("Memórias Póstumas de Brás Cubas"), singular: "é". "Minas Gerais" também leva singular.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as concordâncias estão corretas.',
   '{"A":"Seguem inclusas as cópias, e os servidores estão quites com suas obrigações.","B":"Segue incluso as cópias, e os servidores estão quite.","C":"Seguem incluso os documentos, e as servidoras estão quites.","D":"Segue anexas as cópias, e os funcionários estão quite.","E":"Seguem anexos as petições, e as servidoras estão quites."}'::jsonb,
   'A', '"Inclusas" concorda com "cópias" (e o verbo, no plural); "quites" concorda com "servidores".'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Leia: “A maior parte dos servidores que participaram da reunião considerou necessária a revisão dos procedimentos. Havia, ainda, documentos anexos que precisavam ser analisados.” Assinale a alternativa correta sobre a concordância no trecho.',
   '{"A":"“Participaram” está incorreto, pois deveria concordar obrigatoriamente com “maior parte”.","B":"“Considerou” está incorreto, pois deveria concordar com “servidores”.","C":"“Necessária” concorda com “revisão”.","D":"“Havia” deveria ser “haviam”, pois “documentos” está no plural.","E":"“Analisados” deveria ficar no singular, pois concorda com “documentos anexos”."}'::jsonb,
   'C', '"Necessária" concorda com "a revisão" (feminino singular). "Participaram" concorda com "servidores" (antecedente de "que"); "considerou" concorda com "a maior parte"; "havia" (existir) é impessoal; "analisados" concorda com "documentos".'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Complete: “O responsável pelo setor ________ eu.”',
   '{"A":"é","B":"são","C":"sou","D":"somos","E":"era"}'::jsonb,
   'C', 'O verbo ser concorda obrigatoriamente com o pronome pessoal: "O responsável sou eu".'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo ser concorda corretamente com o pronome pessoal.',
   '{"A":"Ela eram as preocupações do pai.","B":"Ela era as preocupações do pai.","C":"Elas era a preocupação do pai.","D":"Eu é o responsável.","E":"Os responsáveis é eu."}'::jsonb,
   'B', 'Com sujeito ou predicativo pronome pessoal, o verbo ser concorda com ele ("ela" → "era"), mesmo que o outro termo esteja no plural.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo no singular é admitido pela norma-padrão.',
   '{"A":"A coragem e o destemor caracteriza seu comportamento.","B":"O servidor e a magistrada compareceu.","C":"A petição e o recurso foi protocolado.","D":"O juiz e o escrivão analisou o processo.","E":"O diretor e os professores discursou."}'::jsonb,
   'A', 'Quando os núcleos do sujeito composto anteposto são sinônimos (coragem/destemor), o verbo pode ficar no singular. Nas demais, os núcleos não são sinônimos: o plural é obrigatório.'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância do adjetivo está de acordo com a norma-padrão.',
   '{"A":"Encontramos uma mulher e um homem preocupados.","B":"Encontramos uma mulher e um homem preocupadas.","C":"Encontramos um homem e uma mulher preocupadas.","D":"Encontramos uma mulher e um homem preocupada.","E":"Encontramos uma mulher e um homem preocupadas, sendo obrigatório o feminino."}'::jsonb,
   'A', 'Adjetivo posposto a substantivos de gêneros diferentes: concorda com o mais próximo ("preocupado") ou vai ao masculino plural ("preocupados"). O feminino plural não se justifica.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Assinale a alternativa INCORRETA quanto à concordância com dois adjetivos para um mesmo substantivo.',
   '{"A":"Adoro a comida italiana e a chinesa.","B":"Adoro as comidas italiana e chinesa.","C":"Adoro a comida italiana e chinesas.","D":"Adoro comida salgada e gordurosa.","E":"Adoro a comida salgada e a gordurosa."}'::jsonb,
   'C', 'Com substantivo no singular, os adjetivos não vão ao plural isoladamente: "chinesas" destoa de "comida". A, B, D e E apresentam construções corretas.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância com “é necessário” está correta.',
   '{"A":"É necessária paciência para estudar para concursos.","B":"É necessário paciência para estudar para concursos.","C":"É necessário a paciência para estudar.","D":"São necessário paciência para estudar.","E":"É necessárias as pacientes."}'::jsonb,
   'B', 'Sem determinante, a expressão fica invariável: "É necessário paciência". Com artigo, concordaria: "É necessária a paciência".'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Em “Um bando de aves voou / voaram sobre o lago”, a concordância:',
   '{"A":"Admite apenas o singular.","B":"Admite o singular ou o plural, por se tratar de coletivo especificado.","C":"Admite apenas o plural.","D":"Deve concordar obrigatoriamente com “aves”.","E":"É impossível, por faltar sujeito."}'::jsonb,
   'B', 'Coletivo acompanhado de expressão no plural: o verbo fica no singular ou vai ao plural.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Complete: “Eles pertencem à comunidade árabe imigrante na França e na Bélgica, que ________ em guetos nas grandes cidades.” (o antecedente de “que” é “comunidade”)',
   '{"A":"vivem","B":"vive","C":"viveram","D":"vivemos","E":"viver"}'::jsonb,
   'B', 'Com o relativo "que", o verbo concorda com o antecedente "comunidade" (singular): "vive".'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'Complete: “Ademais, a má organização espacial e a distribuição desigual de renda, geradas pela ineficiente gestão governamental, ________ para o agravamento do problema.”',
   '{"A":"contribui","B":"contribuem","C":"contribuiu","D":"contribuirá","E":"contribuindo"}'::jsonb,
   'B', 'O sujeito é composto (dois núcleos) e vem antes do verbo: plural. A oração intercalada ("geradas pela ineficiente gestão governamental") não altera o núcleo.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Complete, conforme a norma-padrão tradicional: “Tu e ele ________ outra língua?”',
   '{"A":"falas","B":"fala","C":"falais","D":"falamos","E":"falo"}'::jsonb,
   'C', 'Sujeito composto de 2ª e 3ª pessoas: o verbo vai ao plural, na pessoa de prioridade (2ª): "falais".'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Assinale a alternativa INCORRETA quanto à concordância com sujeito composto.',
   '{"A":"Saiu pai e filho.","B":"Saíram pai e filho.","C":"Pai e filho saiu.","D":"Eu, tu e ele vimos.","E":"Tu e ele saístes."}'::jsonb,
   'C', 'Sujeito composto antes do verbo exige plural: "Pai e filho saíram". Posposto, admite-se singular ou plural (A e B). Com pessoas diferentes, vale a de prioridade (D e E).')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
