-- TJSP — Bloco I (Língua Portuguesa) — Módulo 45: Novo Acordo Ortográfico — hífen, prefixos, uso de letras e principais alterações ortográficas.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, a teoria foi corrigida em dois pontos e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 45 (Módulo 45).
delete from days where track = 'tjsp' and week = 101 and day_number = 45;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 45, 'Novo Acordo Ortográfico: hífen, prefixos, uso de letras e principais alterações ortográficas')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'O Acordo Ortográfico, o alfabeto e o trema', 20, $$O QUE É O NOVO ACORDO ORTOGRÁFICO
O Acordo Ortográfico da Língua Portuguesa estabeleceu mudanças na escrita de palavras usadas nos países lusófonos. No Brasil, as regras passaram a ser obrigatórias em 2016, após o período de transição. Principais mudanças: eliminação do trema em palavras portuguesas; alterações nas regras de acentuação; mudanças no emprego do hífen; alterações em algumas palavras compostas. O Acordo não modificou a pronúncia de todas as palavras: o foco foi a padronização da escrita.

O ALFABETO
Foram incluídas oficialmente as letras K, W e Y; o alfabeto tem 26 letras (A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T, U, V, W, X, Y, Z). K, W e Y são usados principalmente em nomes próprios estrangeiros (William, Kennedy, Yasmin), sobrenomes (Shakespeare), siglas, símbolos e unidades de medida (km, kg, W) e palavras de origem estrangeira incorporadas (whisky, show, ketchup, software, Washington).

ELIMINAÇÃO DO TREMA
O trema deixou de ser usado em palavras portuguesas: lingüiça → linguiça; seqüência → sequência; freqüente → frequente; cinqüenta → cinquenta; agüentar → aguentar; tranqüilo → tranquilo; eqüidade → equidade. A retirada do trema não significa que o U deixou de ser pronunciado (linguiça, frequente e tranquilo mantêm o U pronunciado). O trema permanece apenas em derivados de nomes próprios estrangeiros, quando aplicável (mülleriano, de Müller).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Regras gerais do emprego do hífen com prefixos', 35, $$HÍFEN: REGRAS GERAIS
O hífen aparece na formação de palavras compostas, na ligação de prefixos a palavras, em algumas expressões e em pronomes ligados a verbos.

PREFIXO TERMINADO EM VOGAL + MESMA VOGAL: HÍFEN
micro + ondas = micro-ondas; anti + inflamatório = anti-inflamatório; contra + ataque = contra-ataque; auto + observação = auto-observação; semi + interno = semi-interno. Regra: vogais iguais, hífen.

PREFIXO TERMINADO EM VOGAL + VOGAL DIFERENTE: GERALMENTE SEM HÍFEN
auto + escola = autoescola; infra + estrutura = infraestrutura; extra + oficial = extraoficial; semi + aberto = semiaberto; auto + avaliação = autoavaliação; agro + industrial = agroindustrial.

PREFIXO TERMINADO EM VOGAL + R OU S: SEM HÍFEN, DUPLICA R OU S
anti + social = antissocial; auto + retrato = autorretrato; contra + regra = contrarregra; mini + saia = minissaia; ultra + som = ultrassom; semi + reta = semirreta; micro + região = microrregião; infra + som = infrassom. (Atenção: infra + vermelho = infravermelho: o V não duplica; a duplicação só ocorre com R e S.) Macete: prefixo em vogal + R ou S: sem hífen e com duplicação.

PREFIXO TERMINADO EM CONSOANTE + MESMA CONSOANTE: HÍFEN
inter-regional, super-resistente, sub-bibliotecário, hiper-realista. Compare: inter-regional e super-resistente (R + R, hífen) × antissocial (prefixo em vogal: duplica o S, sem hífen).

PREFIXO TERMINADO EM CONSOANTE + VOGAL: EM REGRA, SEM HÍFEN
interescolar, interestadual, superinteressante, hiperativo, suboficial.

SEGUNDO ELEMENTO COMEÇA COM H: HÍFEN
anti-higiênico, anti-herói, super-homem, extra-humano, pré-história, sobre-humano, mini-hotel. Diante de H, normalmente se usa hífen; há formações consagradas que dispensam a regra (por exemplo, com os prefixos des- e in-, que eliminam o H: desumano, inumano; e subumano), de modo que exceções devem ser observadas caso a caso.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Prefixos com regras próprias e prefixos que em geral não usam hífen', 30, $$PRÉ-, PÓS- E PRÓ-
Quando são tônicos e conservam autonomia vocabular, usam hífen: pré-escola, pré-natal, pré-história, pós-graduação, pós-operatório, pós-venda, pró-reitor, pró-europeu. Prefixos tônicos × átonos: pré-escolar (hífen) × preestabelecido (sem hífen, átono); pós-graduação (hífen) × pospor (sem hífen, átono).

EX-
Sempre com hífen: ex-presidente, ex-servidor, ex-diretor, ex-marido, ex-aluno (quem deixou de ter determinada condição).

VICE-
Com hífen: vice-presidente, vice-governador, vice-diretor, vice-prefeito, vice-reitor.

RECÉM- E ALÉM-
Com hífen: recém-nascido, recém-formado, além-mar, além-fronteiras.

SEM-
Pode exigir hífen em formações como sem-terra, sem-teto, sem-vergonha; observe a palavra formada e sua consolidação.

NÃO
Em muitas formações com "não", usa-se a palavra separada, sem hífen, sobretudo em construção sintática: não cumprimento, não comparecimento, não pagamento, não intervenção. Não transforme qualquer expressão com "não" em composto com hífen.

PREFIXOS QUE EM GERAL NÃO USAM HÍFEN
Auto (autoescola, autodefesa); anti (antissocial, antiético); extra (extraoficial, extrajudicial); infra (infraestrutura, infrassom); micro (microrregião, microempresa); semi (semicírculo, semianalfabeto); super (superinteressante, superlotação); hiper (hiperativo, hipermercado); inter (interestadual, internacional); sub (suboficial, subestimar). A presença desses prefixos não significa que a palavra nunca tenha hífen: observe a letra inicial do segundo elemento (H, mesma vogal ou mesma consoante).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Compostos, repetição, espécies e pronomes ligados ao verbo', 35, $$PALAVRAS COMPOSTAS
Nem toda palavra composta leva hífen. Compostos que conservam a percepção de seus elementos: guarda-chuva, arco-íris, segunda-feira, matéria-prima, decreto-lei, norte-americano, ano-luz, guarda-roupa, para-brisa. Compostos que perderam a noção de composição são escritos juntos: paraquedas, pontapé, girassol, madressilva. Não há regra simples pela pronúncia: algumas grafias devem ser memorizadas.
Locuções e compostos ligados por preposição, em geral, sem hífen: mão de obra, dia a dia, fim de semana, sala de jantar, cor de vinho, pé de moleque, café com leite. Exceções consagradas: água-de-colônia, arco-da-velha, cor-de-rosa, mais-que-perfeito, pé-de-meia. Não basta haver duas palavras para haver hífen: observe a regra e as exceções.

REPETIÇÃO
Palavras formadas por repetição usam hífen: reco-reco, tique-taque, pingue-pongue, blá-blá-blá, zum-zum-zum, cri-cri; também corre-corre, pisca-pisca, lero-lero. Nem toda repetição exige hífen: observe se é um composto lexicalizado.

NOMES DE ESPÉCIES E TERMOS ESPECÍFICOS
Hífen em nomes compostos de espécies botânicas e zoológicas: bem-te-vi, beija-flor, joão-de-barro, erva-doce, pimenta-do-reino, couve-flor. Expressões consagradas com hífen: água-de-colônia, cor-de-rosa, mais-que-perfeito, pé-de-meia.

PRONOMES LIGADOS AO VERBO
Ênclise (pronome depois do verbo, com hífen): entregou-me, informaram-lhe, encontraram-no, diga-me, faça-o; "Entregaram-me os documentos." Mesóclise (no meio do verbo, hífen antes e depois): entregar-lhe-ei, informar-lhe-emos, dar-te-ia. Próclise (antes do verbo): sem hífen ("Não me entregaram os documentos." "Quem te chamou?"). A posição do pronome é assunto de colocação pronominal; o hífen marca a ligação gráfica quando o pronome vem depois ou no interior do verbo.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Alterações ortográficas, quadro-resumo e como a banca cobra', 20, $$GRAFIAS ANTIGAS E ATUAIS
idéia → ideia; assembléia → assembleia; heróico → heroico; jibóia → jiboia; vôo → voo; enjôo → enjoo; crêem → creem; lêem → leem; lingüiça → linguiça; freqüente → frequente; anti-social → antissocial; auto-retrato → autorretrato; microondas → micro-ondas; infra-estrutura → infraestrutura; contra-regra → contrarregra; semi-aberto → semiaberto. Memorize as mudanças de hífen: anti-social → antissocial; auto-retrato → autorretrato; microondas → micro-ondas; infra-estrutura → infraestrutura; contra-regra → contrarregra; semi-aberto → semiaberto.

QUADRO-RESUMO
Vogais iguais: hífen (micro-ondas). Vogais diferentes: geralmente sem hífen (autoescola). Vogal + R ou S: duplica R ou S (antissocial). Consoante igual: hífen (inter-regional). Segundo elemento com H: hífen (anti-higiênico). Prefixo ex-: hífen (ex-presidente). Prefixo vice-: hífen (vice-diretor). Pré-, pós- e pró- tônicos: hífen (pós-graduação). Locuções em geral: sem hífen (fim de semana). Compostos consagrados: grafia oficial (guarda-chuva).

COMO A BANCA COBRA
Modelo 1 (grafia correta): "Antissocial, micro-ondas, autoescola." (antissocial: duplica o S; micro-ondas: vogais iguais; autoescola: vogais diferentes). Modelo 2 (emprego do hífen): "Super-homem." (H inicial exige hífen); autoescola, antissocial, infraestrutura e contrarregra, sem hífen. Modelo 3 (aplicação das regras): "Ex-presidente, vice-diretor, recém-nascido."$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Hífen e prefixos', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Compostos, locuções, prefixos com consoante e H e grafias do Acordo.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Acordo, pronomes com hífen, mesóclise e grafias combinadas.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: alfabeto, trema, duplicação de R e S, H, ex-, pós-, prefixos átonos, exceções e pronomes.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Ajustes, checklist e próximo módulo', 8, $$CHECKLIST
O alfabeto tem 26 letras; K, W e Y foram incorporadas; o trema foi eliminado das palavras portuguesas; vogais iguais pedem hífen; vogais diferentes geralmente não; prefixo em vogal + R ou S duplica a consoante; ex- e vice- pedem hífen; pré-, pós- e pró- tônicos pedem hífen; H inicial normalmente pede hífen; locuções em geral não pedem hífen; pronomes em ênclise e mesóclise ligam-se ao verbo por hífen. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Na lista de prefixos terminados em vogal + R/S, "infra + vermelho" foi retirado (o V não duplica; a regra é só para R e S; infravermelho é escrita sem hífen); foi acrescentado "infra + som = infrassom". Na seção de compostos, o item solto "Parabrisa?" foi substituído pela grafia oficial para-brisa (com hífen), ao lado de paraquedas (sem hífen). Na regra do H, foram incluídas as exceções (desumano, inumano, subumano). O gabarito das 25 questões foi conferido.

PRÓXIMO MÓDULO
Módulo 46 — emprego do hífen e casos especiais: prefixação, composição, palavras formadas e exceções. Fecha a parte de ortografia.
Marque este bloco como concluído para fechar o Módulo 45.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas segundo o Acordo Ortográfico.',
   '{"A":"Anti-social – microondas – autoescola.","B":"Antissocial – micro-ondas – autoescola.","C":"Antisocial – micro-ondas – auto-escola.","D":"Anti-social – micro-ondas – autoescola.","E":"Antissocial – microondas – auto-escola."}'::jsonb,
   'B', 'Antissocial (duplica S), micro-ondas (vogais iguais) e autoescola (vogais diferentes).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do hífen está correto.',
   '{"A":"Infra-estrutura.","B":"Contra-regra.","C":"Super-homem.","D":"Auto-escola.","E":"Semi-aberto."}'::jsonb,
   'C', 'O H inicial exige hífen. As demais são infraestrutura, contrarregra, autoescola e semiaberto.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A palavra corretamente grafada é:',
   '{"A":"Microondas.","B":"Micro-ondas.","C":"Micrô-ondas.","D":"Micro ondas.","E":"Micro-ôndas."}'::jsonb,
   'B', 'Prefixo terminado em O + palavra iniciada por O: hífen.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta apenas palavras com duplicação de consoante, sem hífen.',
   '{"A":"Antissocial – autorretrato – ultrassom.","B":"Anti-social – auto-retrato – ultra-som.","C":"Antissocial – auto-retrato – ultrassom.","D":"Anti-social – autorretrato – ultra-som.","E":"Antisocial – autorretrato – ultrassom."}'::jsonb,
   'A', 'Prefixo em vogal + R ou S: sem hífen, com duplicação.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras exigem hífen.',
   '{"A":"Ex-presidente – vice-diretor – recém-nascido.","B":"Ex presidente – vice-diretor – recém-nascido.","C":"Ex-presidente – vice diretor – recém-nascido.","D":"Ex-presidente – vice-diretor – recém nascido.","E":"Ex presidente – vice diretor – recém nascido."}'::jsonb,
   'A', 'Ex-, vice- e recém- exigem hífen.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'A alternativa em que a palavra está escrita conforme a ortografia atual é:',
   '{"A":"Lingüiça.","B":"Freqüente.","C":"Cinqüenta.","D":"Tranquilo.","E":"Agüentar."}'::jsonb,
   'D', 'O trema foi eliminado: linguiça, frequente, cinquenta, tranquilo, aguentar.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Infraestrutura – extraoficial – autoescola.","B":"Infra-estrutura – extra-oficial – auto-escola.","C":"Infraestrutura – extra-oficial – autoescola.","D":"Infra-estrutura – extraoficial – autoescola.","E":"Infraestrutura – extraoficial – auto-escola."}'::jsonb,
   'A', 'Vogais diferentes: sem hífen.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen foi empregado corretamente diante de H.',
   '{"A":"Anti-higiênico.","B":"Antihigiênico.","C":"Antiigiênico.","D":"Anti-higienico, sem acento.","E":"Anti higiênico."}'::jsonb,
   'A', 'Diante de H, usa-se hífen.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Pré-escola – pós-graduação – pró-reitor.","B":"Pre-escola – pós graduação – pro-reitor.","C":"Pré escola – pós-graduação – pró reitor.","D":"Pré-escola – pós graduação – pró-reitor.","E":"Pre-escola – pós-graduação – pró-reitor."}'::jsonb,
   'A', 'Pré-, pós- e pró- tônicos usam hífen e acento.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A alternativa que apresenta uma grafia incorreta é:',
   '{"A":"Vice-presidente.","B":"Ex-aluno.","C":"Recém-formado.","D":"Super-resistente.","E":"Auto-retrato."}'::jsonb,
   'E', 'A grafia correta é "autorretrato".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Guarda-chuva – arco-íris – segunda-feira.","B":"Guardachuva – arcoíris – segunda feira.","C":"Guarda chuva – arco-íris – segunda-feira.","D":"Guarda-chuva – arcoíris – segunda-feira.","E":"Guardachuva – arco-íris – segunda-feira."}'::jsonb,
   'A', 'Compostos consagrados com hífen.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A expressão que está corretamente grafada é:',
   '{"A":"Fim-de-semana.","B":"Mão-de-obra.","C":"Dia-a-dia.","D":"Sala-de-jantar.","E":"Fim de semana."}'::jsonb,
   'E', 'Locuções em geral não levam hífen.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma palavra corretamente grafada com hífen por causa da repetição de consoante entre prefixo e segundo elemento.',
   '{"A":"Interregional.","B":"Inter-regional.","C":"Inter regional.","D":"Interrregional.","E":"Inter-rregional."}'::jsonb,
   'B', 'Prefixo terminado em R + palavra iniciada por R: hífen.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do hífen está correto.',
   '{"A":"Sub-bibliotecário.","B":"Subbibliotecário, obrigatoriamente.","C":"Sub bibliotecário.","D":"Sub-bibliotecário e sub-oficial são ambos obrigatórios.","E":"Sub-oficial."}'::jsonb,
   'A', 'B + B: hífen. "Suboficial" (consoante + vogal) é escrito sem hífen.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'A alternativa em que todas as formas estão corretas é:',
   '{"A":"Antissocial – contrarregra – microrregião.","B":"Anti-social – contra-regra – micro-região.","C":"Antisocial – contrarregra – microrregião.","D":"Antissocial – contra-regra – microrregião.","E":"Antissocial – contrarregra – micro-região."}'::jsonb,
   'A', 'Vogal + S/R: sem hífen e com duplicação.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra composta está corretamente grafada.',
   '{"A":"Paraquedas.","B":"Pára-quedas.","C":"Para-quedas.","D":"Páraquedas.","E":"Para quedas."}'::jsonb,
   'A', 'Grafia oficial atual: paraquedas.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Bem-te-vi – beija-flor – joão-de-barro.","B":"Bem te vi – beija flor – joão de barro.","C":"Bem-te-vi – beija flor – joão-de-barro.","D":"Bem te-vi – beija-flor – joão-de-barro.","E":"Bem-te-vi – beija-flor – joão de barro."}'::jsonb,
   'A', 'Nomes de espécies levam hífen.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'A alternativa em que o prefixo está corretamente unido à palavra é:',
   '{"A":"Hiper-ativo.","B":"Hiperativo.","C":"Hiper ativo.","D":"Hiper-rativo.","E":"Híperativo."}'::jsonb,
   'B', 'Consoante + vogal: sem hífen.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta a grafia correta de todas as palavras.',
   '{"A":"Semiaberto – semicírculo – semianalfabeto.","B":"Semi-aberto – semi-círculo – semi-analfabeto.","C":"Semiaberto – semi-círculo – semianalfabeto.","D":"Semi-aberto – semicírculo – semi-analfabeto.","E":"Semi aberto – semi círculo – semi analfabeto."}'::jsonb,
   'A', 'Semi + vogal diferente ou consoante: sem hífen.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra está corretamente grafada.',
   '{"A":"Antiético.","B":"Anti-ético.","C":"Antietico.","D":"Anti ético.","E":"Ant-iético."}'::jsonb,
   'A', 'Vogais diferentes (I e É): sem hífen; mantém o acento.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'A alternativa em que todas as formas estão de acordo com a ortografia atual é:',
   '{"A":"Voo – enjoo – creem – leem.","B":"Vôo – enjoo – crêem – leem.","C":"Voo – enjôo – creem – lêem.","D":"Vôo – enjôo – crêem – lêem.","E":"Voo – enjoo – crêem – leem."}'::jsonb,
   'A', 'Foram eliminados os acentos de voo, enjoo, creem e leem.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação do pronome e o emprego do hífen estão corretos.',
   '{"A":"Não-me informaram o resultado.","B":"Informaram-me o resultado.","C":"Me-informaram o resultado.","D":"Informaram me o resultado.","E":"Informaram-me, o resultado."}'::jsonb,
   'B', 'Ênclise, com hífen.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a mesóclise está corretamente grafada.',
   '{"A":"Entregar-lhe-ei o documento.","B":"Entregar-lhe ei o documento.","C":"Entregar lhe-ei o documento.","D":"Entregar-lheei o documento.","E":"Entregar-lhe,ei o documento."}'::jsonb,
   'A', 'Mesóclise: hífen antes e depois do pronome.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Inter-regional – super-resistente – hiper-realista.","B":"Interregional – super-resistente – hiperrealista.","C":"Inter-regional – superresistente – hiper-realista.","D":"Inter regional – super resistente – hiper realista.","E":"Interregional – superresistente – hiper-realista."}'::jsonb,
   'A', 'R + R: hífen.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas segundo o Acordo Ortográfico.',
   '{"A":"Micro-ondas – infraestrutura – antissocial – ex-presidente.","B":"Microondas – infra-estrutura – anti-social – ex presidente.","C":"Micro-ondas – infra-estrutura – antissocial – ex-presidente.","D":"Microondas – infraestrutura – anti-social – ex-presidente.","E":"Micro-ondas – infraestrutura – anti-social – ex presidente."}'::jsonb,
   'A', 'Todas as grafias estão de acordo com as regras do Acordo.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'O alfabeto da língua portuguesa tem:',
   '{"A":"23 letras.","B":"24 letras.","C":"25 letras.","D":"26 letras.","E":"27 letras."}'::jsonb,
   'D', 'Com K, W e Y incorporadas.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Assinale a palavra corretamente grafada.',
   '{"A":"Frequente","B":"Freqüente","C":"Freqüênte","D":"Frecuente","E":"Fréquente"}'::jsonb,
   'A', 'O trema foi eliminado.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   '“Anti + social” forma:',
   '{"A":"Anti-social","B":"Antissocial","C":"Antisocial","D":"Antisoccial","E":"Anti social"}'::jsonb,
   'B', 'Vogal + S: sem hífen, S duplicado.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Contra + regra” forma:',
   '{"A":"Contra-regra","B":"Contraregra","C":"Contrarregra","D":"Contra regra","E":"Contrarregra-"}'::jsonb,
   'C', 'Vogal + R: sem hífen, R duplicado.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   '“Auto + escola” forma:',
   '{"A":"Auto-escola","B":"Autoescola","C":"Auto escola","D":"Autôescola","E":"Autho-escola"}'::jsonb,
   'B', 'Vogais diferentes: sem hífen.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   '“Anti + herói” forma:',
   '{"A":"Antiherói","B":"Anti-herói","C":"Antiheroi","D":"Anti herói","E":"Antihéroi"}'::jsonb,
   'B', 'Diante de H, hífen.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Assinale a grafia correta.',
   '{"A":"Ex presidente","B":"Expresidente","C":"Ex-presidente","D":"Ex.presidente","E":"Ex_presidente"}'::jsonb,
   'C', 'O prefixo ex- exige hífen.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Assinale a grafia correta.',
   '{"A":"Pós-graduação","B":"Pos-graduação","C":"Posgraduação","D":"Pós graduação","E":"Pós_graduação"}'::jsonb,
   'A', 'Pós- tônico usa hífen e acento.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a grafia correta do prefixo átono.',
   '{"A":"Preestabelecido","B":"Pré-estabelecido","C":"Pré estabelecido","D":"Pre-estabelecido","E":"Préestabelecido"}'::jsonb,
   'A', '"Pre-" átono: sem hífen e sem acento.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen é exceção consagrada em expressão com preposição.',
   '{"A":"Cor-de-rosa","B":"Fim de semana","C":"Mão de obra","D":"Sala de jantar","E":"Café com leite"}'::jsonb,
   'A', 'Cor-de-rosa mantém o hífen; as demais locuções não têm hífen.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Assinale a grafia correta.',
   '{"A":"Pingue-pongue","B":"Pingue pongue","C":"Pinguepongue","D":"Pingue_pongue","E":"Pinguê-pongue"}'::jsonb,
   'A', 'Composto formado por elementos reduplicados, com hífen.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome foi ligado ao verbo corretamente, com hífen.',
   '{"A":"Informaram-lhe a decisão.","B":"Nunca-lhe informaram a decisão.","C":"Lhe-informaram a decisão.","D":"Informaramlhe a decisão.","E":"Informaram lhe a decisão."}'::jsonb,
   'A', 'Ênclise: com hífen. Na próclise ("Nunca lhe informaram"), sem hífen.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
