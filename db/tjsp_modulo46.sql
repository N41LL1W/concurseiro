-- TJSP — Bloco I (Língua Portuguesa) — Módulo 46: emprego do hífen e casos especiais — prefixação, composição, palavras formadas e exceções.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, a questão 14 foi corrigida e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 46 (Módulo 46).
delete from days where track = 'tjsp' and week = 101 and day_number = 46;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 46, 'Emprego do hífen e casos especiais: prefixação, composição, palavras formadas e exceções')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Visão geral e prefixos que exigem hífen', 25, $$O QUE VOCÊ PRECISA DOMINAR
O emprego do hífen exige atenção a três situações: palavras formadas por prefixos; palavras compostas por justaposição; casos especiais e exceções consagradas pela ortografia oficial. A dificuldade é que nem sempre a presença de duas vogais ou de duas consoantes determina o hífen: é preciso observar o prefixo e a letra inicial do segundo elemento. O objetivo é identificar a grafia correta mesmo quando as alternativas são muito parecidas.

PREFIXOS QUE EXIGEM HÍFEN
ex- (ex-diretor, ex-aluno); vice- (vice-presidente, vice-prefeito); recém- (recém-nascido, recém-aprovado); pré- tônico (pré-escolar, pré-vestibular); pós- tônico (pós-graduação, pós-operatório); pró- tônico (pró-reitor, pró-europeu); além- (além-mar, além-túmulo); aquém- (aquém-mar, aquém-fronteiras); sem- (sem-terra, sem-teto).
Não confunda os prefixos tônicos pré-, pós- e pró- com as formas átonas pre-, pos- e pro-: pré-escolar (hífen) × preexistente (sem hífen); pós-graduação (hífen) × pospor (sem hífen); pró-reitor (hífen) × promover (sem hífen). O acento ajuda a identificar a forma, mas o importante é reconhecer a formação da palavra.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Prefixos terminados em vogal e em consoante; o prefixo sub-', 35, $$PREFIXOS TERMINADOS EM VOGAL
Observe a primeira letra do segundo elemento. Vogais diferentes: geralmente sem hífen — autoescola (não auto-escola), infraestrutura, extraoficial, semiaberto, anteontem, agroindustrial. Vogais iguais: hífen — micro-ondas (não microondas), anti-inflamatório, contra-ataque, semi-interno, arqui-inimigo. Macete: vogais diferentes, juntas; vogais iguais, hífen. Exemplos: auto + escola = autoescola; micro + ondas = micro-ondas; contra + ataque = contra-ataque.

PREFIXOS TERMINADOS EM CONSOANTE
Consoantes iguais: hífen — inter-regional, super-resistente, hiper-requintado, sub-bibliotecário (o hífen evita a sequência de consoantes iguais sem separação). Consoantes diferentes: geralmente sem hífen — intermunicipal, supersônico, hipermercado, interestadual. Há exceções importantes, sobretudo com sub-.

ATENÇÃO AO PREFIXO SUB-
Mantém o hífen diante de determinadas consoantes: sub-região, sub-raça (sub + R), sub-base e sub-bibliotecário (sub + B). Compare: sub-região (hífen) × subsolo, subgerente (sem hífen). Não aplique mecanicamente a regra das consoantes diferentes sem verificar o prefixo.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Prefixos co- e re-; bem- e mal-; circum- e pan-', 35, $$PREFIXO CO-
Em geral, une-se diretamente à palavra seguinte, mesmo quando ela começa por O: coautor, coobrigação, cooperar, coordenar, coocupante, coerdeiro. Não se escreve "co-autor", "co-obrigação", "co-operar". Pegadinha: a regra das vogais iguais não deve ser aplicada automaticamente a co-.

PREFIXO RE-
Também se une diretamente, mesmo com repetição da vogal E: reeleição, reescrever, reeducação, reedição, reexaminar. Sem hífen.

BEM-
Em muitas formações, usa hífen: bem-estar, bem-humorado, bem-vindo, bem-sucedido. Há palavras consagradas em que ocorre a junção com alteração da forma: benfeito, benfeitor, benquisto. Não basta decorar que "bem-" sempre exige hífen.

MAL-
Com hífen quando o segundo elemento começa por vogal ou H (e também por L): mal-estar, mal-humorado, mal-educado, mal-intencionado. Diante de outras consoantes, geralmente junção: malcriado, malfeito, malpassado, malvisto. Compare: mal-estar, mal-humorado, mal-educado, mal-intencionado (com hífen) × malcriado, malfeito, malpassado, malvisto (sem hífen). Observe a letra inicial do segundo elemento.

CIRCUM- E PAN-
Em geral, hífen diante de palavras iniciadas por vogal, H, M ou N: circum-navegação, circum-hospitalar, pan-americano, pan-negritude. Diante de outras consoantes, normalmente junção: circumpolar, pancultural. Não confunda o prefixo pan- com palavras que só começam com as mesmas letras: a análise depende da formação da palavra.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Compostos, espécies, locuções, "não", quadro e pegadinhas', 35, $$PALAVRAS COMPOSTAS
Compostos por justaposição em que os elementos conservam unidade de significado levam hífen: guarda-chuva, segunda-feira, arco-íris, matéria-prima, decreto-lei, mesa-redonda, beija-flor, couve-flor. Compostos que perderam a noção de composição: paraquedas, pontapé, girassol, madressilva. Compare: guarda-chuva × paraquedas; beija-flor × girassol; segunda-feira × pontapé; arco-íris × madressilva. Não decida só pelo significado: algumas grafias são consagradas e precisam ser conhecidas.

NOMES DE ESPÉCIES
Nomes compostos de espécies animais e vegetais, em geral, com hífen: bem-te-vi, beija-flor, joão-de-barro, erva-doce, pimenta-do-reino, couve-flor. A banca pode retirar ou acrescentar o hífen indevidamente.

LOCUÇÕES
Em regra, sem hífen: fim de semana, sala de jantar, cão de guarda, café com leite, dia a dia, mão de obra, ponto e vírgula. Exceções consagradas com hífen: cor-de-rosa, água-de-colônia, mais-que-perfeito, pé-de-meia. "Dia a dia" é escrito sem hífen: "O dia a dia do servidor é movimentado."

NÃO
Quando nega uma condição ou caracteriza uma expressão, normalmente fica separado, sem hífen: não comparecimento, não cumprimento, não pagamento, não intervenção, não fumante. Não confunda com palavras formadas por prefixos propriamente ditos: "O não comparecimento do candidato foi registrado." × "O candidato foi considerado antissocial."

QUADRO
Vogais iguais: hífen (micro-ondas). Vogais diferentes: sem hífen (autoescola). Consoantes iguais: hífen (inter-regional). Co-: geralmente sem hífen (coautor). Re-: geralmente sem hífen (reeleição). Ex-: hífen (ex-servidor). Vice-: hífen (vice-presidente). Mal- + vogal/H: hífen (mal-estar). Mal- + outras consoantes: geralmente sem hífen (malcriado). Compostos lexicalizados: pode haver junção (paraquedas). Locuções: geralmente sem hífen (fim de semana).

PEGADINHAS
Errados: microondas (micro-ondas), auto-escola (autoescola), co-autor (coautor), re-eleição (reeleição), infra-estrutura (infraestrutura), fim-de-semana (fim de semana), para-quedas (paraquedas). Corretos: ex-aluno, vice-presidente, mal-estar. A banca costuma misturar regras gerais e exceções na mesma questão: reconheça a formação da palavra.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Prefixos e hífen', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Compostos, locuções, não, bem-, mal-, circum- e pan-.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Co-, mal-, ex- e vice-, recém- e expressões com hífen.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: coordenar, reeleição, mal-, bem-, sub-, inter-, ex-, pan-, supersônico e locuções.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico quando vogais iguais exigem hífen; diferencio prefixos que se unem sem hífen; reconheço as particularidades de co- e re-; aplico bem- e mal-; identifico compostos que mantêm o hífen e os que o perderam; diferencio palavras compostas de locuções; reconheço grafias consagradas e exceções. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Questão 14: nenhuma alternativa estava errada (todas as grafias eram corretas); a alternativa D foi trocada por "Superresistente" (sem hífen, errada), e a resposta passou a ser D. Na teoria, o exemplo "circumdata" (palavra inexistente) foi trocado por "circumpolar"; no prefixo mal-, foi acrescentada a ocorrência do hífen diante de L (mal-limpo, por exemplo), além de vogal e H.

PRÓXIMO MÓDULO
Módulo 47 — revisão geral de morfologia e classes de palavras, com identificação contextual. Começa a parte de revisão avançada (módulos de revisão e simulados).
Marque este bloco como concluído para fechar o Módulo 46.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão grafadas corretamente.',
   '{"A":"Microondas, autoescola e infraestrutura.","B":"Micro-ondas, autoescola e infraestrutura.","C":"Micro-ondas, auto-escola e infra-estrutura.","D":"Microondas, auto-escola e infra-estrutura.","E":"Micro-ondas, autoescola e infra-estrutura."}'::jsonb,
   'B', 'Vogais iguais: hífen (micro-ondas); vogais diferentes: junto.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A alternativa que apresenta emprego correto do hífen é:',
   '{"A":"Co-autor.","B":"Re-eleição.","C":"Ex-diretor.","D":"Auto-escola.","E":"Infra-estrutura."}'::jsonb,
   'C', 'Ex- exige hífen; co-, re-, auto- e infra- não.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a palavra escrita incorretamente.',
   '{"A":"Vice-presidente.","B":"Recém-nascido.","C":"Pré-escolar.","D":"Pós-graduação.","E":"Viceprefeito."}'::jsonb,
   'E', 'Vice- exige hífen: vice-prefeito.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em qual alternativa todas as palavras estão corretas?',
   '{"A":"Contra-ataque, micro-ondas e anti-inflamatório.","B":"Contraataque, microondas e antiinflamatório.","C":"Contra-ataque, microondas e anti-inflamatório.","D":"Contraataque, micro-ondas e antiinflamatório.","E":"Contra-ataque, micro-ondas e antiinflamatório."}'::jsonb,
   'A', 'Vogais iguais exigem hífen nas três formações.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao prefixo co-.',
   '{"A":"Co-autor e co-obrigação.","B":"Coautor e coobrigação.","C":"Co-autor e coobrigação.","D":"Coautor e co-obrigação.","E":"Co-operar e coautor."}'::jsonb,
   'B', 'Co- se une diretamente, inclusive diante de O.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'A grafia correta é:',
   '{"A":"Intermunicipal.","B":"Inter-municipal.","C":"Inter-municipalidade.","D":"InterMunicipal.","E":"Inter municipal."}'::jsonb,
   'A', 'R + M: consoantes diferentes, sem hífen.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen foi empregado corretamente.',
   '{"A":"Subsolo.","B":"Sub-região.","C":"Subgerente.","D":"Submarino.","E":"Subdesenvolvido."}'::jsonb,
   'B', 'Sub- + R mantém o hífen. As demais não levam hífen (alternativa A, em si, também está correta sem hífen, mas a pergunta pede o hífen).'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em qual alternativa há erro de grafia?',
   '{"A":"Mal-estar.","B":"Mal-humorado.","C":"Malcriado.","D":"Mal-intencionado.","E":"Mal feito, no sentido de algo executado de modo ruim, sempre com hífen."}'::jsonb,
   'E', 'O correto é "malfeito", sem hífen; a afirmação de que se usa sempre hífen é falsa.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa que contém apenas palavras escritas sem hífen.',
   '{"A":"Reeleição, coautor, autoescola.","B":"Micro-ondas, coautor, reeleição.","C":"Ex-aluno, autoescola, infraestrutura.","D":"Vice-presidente, reeleição, coautor.","E":"Anti-inflamatório, infraestrutura, coautor."}'::jsonb,
   'A', 'Reeleição, coautor e autoescola não têm hífen.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A alternativa em que todas as palavras compostas estão corretamente grafadas é:',
   '{"A":"Guarda chuva, beija-flor, segunda-feira.","B":"Guarda-chuva, beija-flor, segunda-feira.","C":"Guarda-chuva, beija flor, segunda feira.","D":"Guarda chuva, beija flor, segunda-feira.","E":"Guarda-chuva, beija-flor, segunda feira."}'::jsonb,
   'B', 'Todos os três compostos levam hífen.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma palavra que perdeu o hífen na ortografia atual.',
   '{"A":"Guarda-chuva.","B":"Arco-íris.","C":"Paraquedas.","D":"Couve-flor.","E":"Matéria-prima."}'::jsonb,
   'C', 'A grafia atual é "paraquedas".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A expressão corretamente grafada é:',
   '{"A":"Fim-de-semana.","B":"Fim de semana.","C":"Fimdesemana.","D":"Fim de-semana.","E":"Fim-de semana."}'::jsonb,
   'B', 'Locuções em geral não levam hífen.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Não-fumante, não pagamento e não comparecimento.","B":"Não fumante, não-pagamento e não-comparecimento.","C":"Não fumante, não pagamento e não comparecimento.","D":"Não-fumante, não-pagamento e não-comparecimento.","E":"Não fumante, não-pagamento e não comparecimento."}'::jsonb,
   'C', 'Com "não", em geral, sem hífen.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Qual alternativa apresenta erro na formação com prefixo?',
   '{"A":"Hipermercado.","B":"Supersônico.","C":"Inter-regional.","D":"Superresistente.","E":"Hiper-requintado."}'::jsonb,
   'D', 'R + R exige hífen: super-resistente. (Alternativa D reescrita em relação ao material original.)'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretas.',
   '{"A":"Pré-escolar, preexistente, pós-operatório.","B":"Pre-escolar, pré-existente, pos-operatório.","C":"Pré escolar, preexistente, pós operatório.","D":"Pré-escolar, pré-existente, pós-operatório.","E":"Pré-escolar, preexistente, pós operatório."}'::jsonb,
   'A', 'Pré- e pós- tônicos com hífen; pre- átono sem hífen.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A alternativa que apresenta apenas formas corretas é:',
   '{"A":"Bem-estar, bem-vindo, benfeitor.","B":"Bem estar, bem-vindo, bem-feitor.","C":"Bem-estar, bem vindo, bem-feitor.","D":"Bemestar, bem-vindo, benfeitor.","E":"Bem-estar, bem-vindo, bem-feitor."}'::jsonb,
   'A', 'Bem-estar e bem-vindo com hífen; benfeitor é forma consagrada.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen está corretamente empregado em nome de espécie.',
   '{"A":"João de barro.","B":"João-de-barro.","C":"João de-barro.","D":"João-de barro.","E":"Joãodebarro."}'::jsonb,
   'B', 'Nomes compostos de espécies levam hífen.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'A palavra corretamente grafada é:',
   '{"A":"Panamericano.","B":"Pan-americano.","C":"Pan americano.","D":"PanAmericano.","E":"Pan-americano, apenas quando o segundo elemento começa por consoante."}'::jsonb,
   'B', 'Pan- + vogal: hífen.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Circumnavegação.","B":"Circum-navegação.","C":"Circum navegação.","D":"CircumNavegação.","E":"Circum-navegação, mas sem hífen em circum-hospitalar."}'::jsonb,
   'B', 'Circum- + N: hífen.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em qual alternativa todas as palavras estão grafadas corretamente?',
   '{"A":"Malpassado, mal-estar, malcriado.","B":"Mal-passado, mal estar, mal-criado.","C":"Mal-passado, mal-estar, malcriado.","D":"Malpassado, mal estar, mal-criado.","E":"Malpassado, mal-estar, mal-criado."}'::jsonb,
   'A', 'Mal- + vogal: hífen; mal- + consoante: junto.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta erro.',
   '{"A":"Coordenar.","B":"Cooperar.","C":"Coobrigação.","D":"Co-ocupante.","E":"Coautor."}'::jsonb,
   'D', 'A grafia correta é "coocupante", sem hífen.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'A alternativa em que todas as palavras estão corretamente grafadas é:',
   '{"A":"Antissocial, anti-inflamatório, autoescola.","B":"Anti-social, anti-inflamatório, autoescola.","C":"Antissocial, antiinflamatório, autoescola.","D":"Antissocial, anti-inflamatório, auto-escola.","E":"Anti-social, antiinflamatório, auto-escola."}'::jsonb,
   'A', 'Antissocial (duplica S), anti-inflamatório (I + I) e autoescola.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao uso do hífen.',
   '{"A":"Ex servidor e vice presidente.","B":"Ex-servidor e vice-presidente.","C":"Exservidor e vice-presidente.","D":"Ex-servidor e vice presidente.","E":"Ex servidor e vice-presidente."}'::jsonb,
   'B', 'Ex- e vice- exigem hífen.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'A frase em que a grafia está correta é:',
   '{"A":"O recém aprovado tomou posse.","B":"O recém-aprovado tomou posse.","C":"O recémaprovado tomou posse.","D":"O recém aprovado tomou-posse.","E":"O recém-aprovado tomou-posse."}'::jsonb,
   'B', 'Recém- exige hífen; "tomou posse" não.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as expressões estão corretamente grafadas.',
   '{"A":"Cor-de-rosa, mais-que-perfeito, dia a dia.","B":"Cor de rosa, mais que perfeito, dia-a-dia.","C":"Cor-de-rosa, mais que-perfeito, dia-a-dia.","D":"Cor de-rosa, mais-que-perfeito, dia a dia.","E":"Cor-de-rosa, mais-que-perfeito, dia-a-dia."}'::jsonb,
   'A', 'Cor-de-rosa e mais-que-perfeito são exceções; "dia a dia" não leva hífen.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   '“Co + ordenar” forma:',
   '{"A":"Co-ordenar","B":"Coordenar","C":"Coôrdenar","D":"Co ordenar","E":"Cordenar"}'::jsonb,
   'B', 'Co- se une diretamente.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   '“Re + eleição” forma:',
   '{"A":"Re-eleição","B":"Reeleição","C":"Reeleição com hífen","D":"Re eleição","E":"Releição"}'::jsonb,
   'B', 'Re- se une diretamente, mesmo diante de E.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   '“Mal + educado” forma:',
   '{"A":"Maleducado","B":"Mal-educado","C":"Mal educado","D":"Maledúcado","E":"Mal_educado"}'::jsonb,
   'B', 'Mal- + vogal: hífen.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Mal + criado” forma:',
   '{"A":"Mal-criado","B":"Malcriado","C":"Mal criado","D":"Malcriádo","E":"Mal_criado"}'::jsonb,
   'B', 'Mal- + consoante: junto.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   '“Bem + estar” forma:',
   '{"A":"Bem-estar","B":"Bemestar","C":"Bem estar","D":"Bém-estar","E":"Benestar"}'::jsonb,
   'A', 'Bem- com hífen.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   '“Sub + região” forma:',
   '{"A":"Subregião","B":"Sub-região","C":"Sub região","D":"Sub-regiao","E":"Subrregião"}'::jsonb,
   'B', 'Sub- diante de R mantém o hífen.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   '“Inter + regional” forma:',
   '{"A":"Interregional","B":"Inter-regional","C":"Interrregional","D":"Inter regional","E":"Inter-rregional"}'::jsonb,
   'B', 'R + R: hífen.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   '“Ex + aluno” forma:',
   '{"A":"Exaluno","B":"Ex aluno","C":"Ex-aluno","D":"Ex.aluno","E":"Ex_aluno"}'::jsonb,
   'C', 'Ex- exige hífen.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   '“Pan + americano” forma:',
   '{"A":"Panamericano","B":"Pan-americano","C":"Pan americano","D":"Pan_americano","E":"Panámericano"}'::jsonb,
   'B', 'Pan- + vogal: hífen.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Assinale a grafia correta.',
   '{"A":"Fim-de-semana","B":"Fim de semana","C":"Fimdesemana","D":"Fim-de semana","E":"Fim de-semana"}'::jsonb,
   'B', 'Locução sem hífen.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   '“Co + autor” forma:',
   '{"A":"Coautor","B":"Co-autor","C":"Co autor","D":"Coáutor","E":"Cautor"}'::jsonb,
   'A', 'Co- se une diretamente, sem hífen.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   '“Super + sônico” forma:',
   '{"A":"Super-sônico","B":"Supersônico","C":"Super sônico","D":"Supér-sonico","E":"Supersonico"}'::jsonb,
   'B', 'Consoantes diferentes (R + S em palavra de sentido diferente do prefixo + vogal): sem hífen.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
