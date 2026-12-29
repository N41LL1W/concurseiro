-- TJSP — Bloco I (Língua Portuguesa) — Módulo 44: acentuação gráfica — regras gerais, oxítonas, paroxítonas, proparoxítonas, hiatos e acentos diferenciais.
-- O simulado original trazia gabarito em código; foi conferido questão a questão, algumas questões foram ajustadas e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 44 (Módulo 44).
delete from days where track = 'tjsp' and week = 101 and day_number = 44;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 44, 'Acentuação gráfica: regras gerais, oxítonas, paroxítonas, proparoxítonas, hiatos e acentos diferenciais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceitos, classificação quanto à sílaba tônica e oxítonas', 30, $$POR QUE ESTE MÓDULO IMPORTA
A banca pode cobrar a regra diretamente ou a sua aplicação em palavras dentro de frases. Atenção às regras, às exceções e às pegadinhas.

CONCEITOS FUNDAMENTAIS
Sílaba tônica: a pronunciada com maior intensidade (CA-sa, ca-FÉ, MÉ-di-co, a-MOR, LÂM-pa-da). Não precisa receber acento gráfico. Acento tônico: intensidade da pronúncia. Acento gráfico: sinal escrito sobre a vogal. Toda palavra com duas ou mais sílabas tem sílaba tônica, mas nem toda recebe acento gráfico. Casa (tônica CA, sem acento); café (FÉ, com acento); amor (MOR, sem); médico (MÉ, com); lâmpada (LÂM, com); papel (PEL, sem).
Sinais: agudo (´) — café, médico; circunflexo (^) — você, avô; grave (`) — à, às (indica crase, assunto de outro módulo).

CLASSIFICAÇÃO QUANTO À SÍLABA TÔNICA
Oxítonas: a última sílaba é a tônica (café, sofá, cipó, também, armazém, papel, amor, professor, cantar, português). Paroxítonas: a penúltima (fácil, lápis, árvore, caráter, tórax, história, júri, vírus, órgão, polícia). Proparoxítonas: a antepenúltima (médico, lâmpada, matemática, público, jurídico, exército, número, prática, trânsito, gramática).

OXÍTONAS: REGRA
São acentuadas as oxítonas terminadas em A(s), E(s), O(s), EM e ENS. A: sofá, Pará, vatapá, aliás. E: café, você, chulé, pontapé. O: cipó, avó, paletó, dominó. EM: também, armazém, ninguém, refém. ENS: parabéns, reféns, armazéns. Oxítonas sem acento (outras terminações): papel, animal, mulher, professor, cantar, feliz, sutil, computador. Macete: A, E, O, EM e ENS.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Paroxítonas e proparoxítonas', 30, $$PAROXÍTONAS: REGRA
São acentuadas as paroxítonas terminadas em: L (fácil, amável, útil); N (hífen, pólen); R (caráter, açúcar); X (tórax, látex); PS (bíceps, fórceps); Ã(s) (ímã); ÃO(s) (órgão, bênção); UM/UNS (álbum, álbuns); I(s) (táxi, júri, lápis, tênis); US (vírus, bônus); ON(s) (próton); ditongo oral, seguido ou não de S (história, série, água, mágoa).
Paroxítonas terminadas em A, E, O, EM e ENS, em regra, não recebem acento: casa, mesa, parede, homem, jovens, livro, caderno. Compare oxítona × paroxítona: café × parede; sofá × mesa; cipó × livro; armazém × homem. A terminação é fundamental.
Cuidado com -EN e -ENS: hífen (acentuada) × hifens (sem acento); pólen (acentuada) × polens (sem acento): a mudança de terminação altera a regra.

PROPAROXÍTONAS: REGRA
Todas são acentuadas, independentemente da terminação: médico, lâmpada, matemática, público, jurídico, exército, número, prática, trânsito, gramática, árvore, lógica, dúvida, pássaro, sábado, técnico, último, próximo.
Comparação: oxítona (última tônica) — café; paroxítona (penúltima) — fácil; proparoxítona (antepenúltima) — médico. Pegadinha: a banca apresenta palavras acentuadas e pergunta por quê; identifique primeiro a posição da sílaba tônica, não apenas a terminação.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Monossílabos tônicos e ditongos', 25, $$MONOSSÍLABOS
Tônicos (com autonomia e intensidade) ou átonos (apoiados em outra palavra). Monossílabos tônicos acentuados: terminados em A(s), E(s), O(s) — pá, já, má, más; pé, fé, mês, três, rés; pó, dó, nós, vós. Monossílabos tônicos não acentuados: mar, sol, faz, cor, flor, voz, paz, bom. Átonos, em regra, sem acento: de, me, se, te, o, a, e, em, por. "Pé" (tônico, acentuado) × "de" (átono, sem acento); "pó" (tônico) × "o" (átono).

DITONGOS
Ditongo: vogal e semivogal na mesma sílaba (pai, céu, herói, série, história, mágoa). Ditongos abertos ÉI, ÉU e ÓI recebem acento em palavras oxítonas e monossílabos tônicos: anéis, papéis, herói, heróis, céu, chapéu, troféu, corrói. Paroxítonas com ditongos abertos EI e OI perderam o acento com o Acordo Ortográfico: idéia → ideia; assembléia → assembleia; platéia → plateia; heróico → heroico; jibóia → jiboia; paranóico → paranoico.
A regra não eliminou todos os acentos de ditongos abertos: herói continua acentuado, heroico perdeu; papéis continua, ideia perdeu. A classificação da palavra faz a diferença.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Hiatos e acentos diferenciais', 35, $$HIATOS
Hiato: duas vogais em sílabas diferentes (sa-í-da, pa-ís, ba-ú, sa-ú-de, fa-ís-ca). Regra: acentuam-se o I e o U tônicos quando formam hiato com a vogal anterior, ficam sozinhos na sílaba ou acompanhados de S, e não são seguidos de NH. Exemplos: saída, país, baú, saúde, faísca, egoísmo, juízes.
Não há acento quando: o I ou o U é seguido de NH (rainha, moinho, bainha); o I ou o U é precedido de ditongo em palavra paroxítona (feiura, baiuca, bocaiuva); o I ou o U não está sozinho na sílaba nem acompanhado de S (raiz: ra-iz, o I é seguido de Z). Comparação: saída, país, baú, juízes (corretas, com acento); rainha, raiz, feiura (sem acento). Piauí é acentuada; baiuca e feiura, não. Analise divisão silábica, tonicidade e as condições da regra.

ACENTOS DIFERENCIAIS
Servem para distinguir palavras de mesma grafia. Muitos foram eliminados pelo Acordo; permanecem alguns.
Pôde × pode: pôde (pretérito perfeito: "Ontem, ele não pôde comparecer.") × pode (presente: "Hoje, ele pode comparecer."). Pôr × por: pôr (verbo: "Preciso pôr os documentos na pasta.") × por (preposição: "O documento foi enviado por e-mail.").
Ter e vir: singular sem acento, plural com circunflexo: ele tem — eles têm; ele vem — eles vêm. Derivados: ele mantém — eles mantêm; contém — contêm; intervém — intervêm; convém — convêm; provém — provêm. "O documento contém informações." / "Os documentos contêm informações." Mantém × mantêm: singular × plural; aparece em concordância verbal e acentuação.
Formas facultativas: fôrma (acento facultativo, para diferenciar de forma) e dêmos (acento diferencial facultativo, para distinguir de demos). Para a prova, domine os diferenciais obrigatórios e as alterações do Acordo.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Formas verbais, Acordo Ortográfico, pegadinhas, método e quadro', 30, $$FORMAS VERBAIS
Verbos em -EM: ele mantém — eles mantêm; ele contém — eles contêm (plural com circunflexo). Verbos em -AM: eles estudam, trabalham, chegaram, falaram (sem acento por essa terminação). Verbos com ditongo aberto: ele constrói — eles constroem (constrói é oxítona terminada em ditongo aberto OI; constroem, sem acento); destrói, corrói; destruíram (hiato).

ACORDO ORTOGRÁFICO
Ditongos abertos em paroxítonas: perderam o acento ideia, assembleia, plateia, heroico, jiboia, paranoico. Hiatos OO e EE: vôo → voo; enjôo → enjoo; perdôo → perdoo; crêem → creem; dêem → deem; lêem → leem; vêem → veem (a retirada do acento não elimina a sílaba tônica). Acentos diferenciais eliminados: pára → para; pêlo → pelo; pólo → polo; pêra → pera (o contexto indica o sentido). Continuam: pôde, pôr, têm, vêm.

PEGADINHAS
1) "Toda proparoxítona é acentuada": correto (médico, matemática, jurídico). 2) "Toda paroxítona é acentuada": incorreto (casa, livro, homem, parede). 3) "Todo hiato recebe acento": incorreto (saída: sim; rainha, raiz, feiura: não). 4) "Todo ditongo aberto recebe acento": incorreto (herói, céu: sim; ideia, heroico: não). 5) "O plural de tem e vem não tem acento": incorreto (ele tem — eles têm; ele vem — eles vêm). 6) "Acento gráfico é igual a tonicidade": incorreto.

MÉTODO PARA QUESTÕES
1) Separe em sílabas (mé-di-co). 2) Identifique a sílaba tônica (MÉ: antepenúltima). 3) Classifique (proparoxítona). 4) Aplique a regra (todas as proparoxítonas são acentuadas). 5) Compare com as demais alternativas e verifique se a justificativa também está correta. Exemplo: café — ca-fé; tônica FÉ; oxítona; termina em E; oxítona terminada em E recebe acento.

QUADRO GERAL
Oxítonas: A, E, O, EM, ENS (café, sofá, também). Paroxítonas: L, N, R, X, PS, Ã, ÃO, UM, I, US e ditongos, entre outras (fácil, caráter, história). Proparoxítonas: todas (médico, lâmpada). Monossílabos tônicos: A, E, O (pá, pé, pó). Hiatos: I e U tônicos em condições específicas (saída, baú). Ditongos abertos: ÉI, ÉU, ÓI em oxítonas e monossílabos (herói, céu, papéis). Diferenciais: pôde, pôr, têm, vêm.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classificação e regras gerais', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Acento diferencial, hiatos, ditongos, Acordo Ortográfico e formas verbais.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Oxítonas, hiato, derivados de ter e vir, Acordo e justificativa de acentuação.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: justificativas de acentuação, hifens, ditongos, hiato, plural de ter e vir, pôr × por e voo.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Ajustes, checklist e próximo módulo', 8, $$CHECKLIST
Diferencio oxítonas, paroxítonas e proparoxítonas; aplico as regras de acentuação das oxítonas; reconheço as terminações das paroxítonas; sei que todas as proparoxítonas são acentuadas; identifico monossílabos tônicos e ditongos abertos; aplico as regras de hiato; diferencio pôde e pode, pôr e por, têm e tem, vêm e vem; reconheço as alterações do Acordo Ortográfico. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
O simulado original estava em formato de código (com o gabarito indicado por posição); conferi cada resposta. Questão 8: duas alternativas poderiam ser lidas como corretas ("Hoje ele não pôde comparecer" também é possível); foi ajustada para que só a B esteja correta. Questão 11: foram retirados trechos de comentário colados nas alternativas ("no singular"). Questão 12: foi corrigida uma alternativa com ponto de interrogação. Questão 18: o enunciado passou a pedir "oxítonas acentuadas pela mesma regra", porque as proparoxítonas também seguem uma mesma regra e havia duas alternativas defensáveis.

PRÓXIMO MÓDULO
Módulo 45 — Novo Acordo Ortográfico: hífen, prefixos, uso de letras e alterações ortográficas.
Marque este bloco como concluído para fechar o Módulo 44.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente acentuadas.',
   '{"A":"Médico – café – fácil.","B":"Medico – café – facil.","C":"Médico – cafe – fácil.","D":"Medico – café – fácil.","E":"Médico – café – facil."}'::jsonb,
   'A', 'Médico é proparoxítona; café é oxítona terminada em E; fácil é paroxítona terminada em L.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A palavra “lâmpada” recebe acento porque é:',
   '{"A":"Oxítona terminada em A.","B":"Paroxítona terminada em A.","C":"Proparoxítona.","D":"Paroxítona terminada em ditongo.","E":"Monossílabo tônico."}'::jsonb,
   'C', 'Lâm-pa-da: a antepenúltima sílaba é tônica. Todas as proparoxítonas são acentuadas.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra é uma oxítona acentuada pela regra geral.',
   '{"A":"Lápis.","B":"Árvore.","C":"Café.","D":"Tórax.","E":"Fácil."}'::jsonb,
   'C', 'Café é oxítona terminada em E. As demais são paroxítonas.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A alternativa em que todas as palavras são paroxítonas é:',
   '{"A":"Fácil – lápis – caráter.","B":"Café – sofá – também.","C":"Médico – lâmpada – público.","D":"Papel – amor – cantar.","E":"Herói – chapéu – anéis."}'::jsonb,
   'A', 'Fácil, lápis e caráter têm a penúltima sílaba tônica.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra está corretamente acentuada segundo a regra do hiato.',
   '{"A":"Raíz.","B":"Saída.","C":"Feiúra.","D":"Rainha.","E":"Baiúca."}'::jsonb,
   'B', 'Saída: I tônico em hiato, sozinho na sílaba. Raiz (I seguido de Z), rainha (NH) e feiura/baiuca (ditongo anterior em paroxítona) não levam acento.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'A palavra “papéis” é acentuada porque:',
   '{"A":"É proparoxítona.","B":"É paroxítona terminada em S.","C":"É oxítona com ditongo aberto ÉI.","D":"É monossílabo tônico.","E":"Apresenta hiato."}'::jsonb,
   'C', 'Papéis é oxítona terminada em ditongo aberto ÉI.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras perderam o acento com o Acordo Ortográfico.',
   '{"A":"Ideia – assembleia – heroico.","B":"Herói – céu – papéis.","C":"Café – sofá – cipó.","D":"Fácil – caráter – tórax.","E":"Médico – lâmpada – público."}'::jsonb,
   'A', 'Ideia, assembleia e heroico são paroxítonas com ditongos abertos que perderam o acento.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a frase corretamente escrita.',
   '{"A":"Ontem ele não pode comparecer.","B":"Ontem ele não pôde comparecer.","C":"Amanhã ele não pôde comparecer.","D":"Hoje eles não vem.","E":"Ele pôr os documentos na mesa."}'::jsonb,
   'B', 'Pôde indica passado; pode, presente. (Alternativas C e D reescritas em relação ao material original.)'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'A alternativa em que a forma plural está corretamente acentuada é:',
   '{"A":"Eles tem experiência.","B":"Eles vem experiência.","C":"Eles têm experiência.","D":"Eles mantem experiência.","E":"Eles intervem na decisão."}'::jsonb,
   'C', 'O plural de "tem" é "têm". Mantêm, intervêm e vêm também levam circunflexo no plural.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são proparoxítonas.',
   '{"A":"Público – trânsito – jurídico.","B":"Café – público – trânsito.","C":"Fácil – jurídico – médico.","D":"Público – papel – lâmpada.","E":"Médico – café – matemática."}'::jsonb,
   'A', 'Público, trânsito e jurídico têm a antepenúltima sílaba tônica.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que o acento diferencial foi empregado corretamente.',
   '{"A":"O servidor pôde protocolar o pedido ontem.","B":"O servidor pôr o processo na mesa.","C":"O candidato vêm amanhã.","D":"Ele têm um documento.","E":"Ela mantêm o compromisso."}'::jsonb,
   'A', 'Pôde é a forma do pretérito perfeito. Nas demais, o verbo está no singular e não leva circunflexo (vem, tem, mantém), ou "pôr" é infinitivo. (Alternativa C reescrita.)'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A palavra “história” recebe acento por ser:',
   '{"A":"Oxítona terminada em A.","B":"Paroxítona terminada em ditongo oral.","C":"Proparoxítona terminada em ditongo.","D":"Monossílabo tônico.","E":"Oxítona com hiato."}'::jsonb,
   'B', 'His-tó-ria: paroxítona terminada em ditongo oral (alternativa C reescrita).'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do acento está incorreto.',
   '{"A":"Álbum.","B":"Tórax.","C":"Hífen.","D":"Júri.","E":"Raíz."}'::jsonb,
   'E', 'A grafia correta é "raiz", sem acento, porque o I é seguido de Z.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'A palavra “também” é acentuada porque:',
   '{"A":"É paroxítona terminada em EM.","B":"É oxítona terminada em EM.","C":"É proparoxítona.","D":"É monossílabo tônico.","E":"Apresenta hiato."}'::jsonb,
   'B', 'Também é oxítona terminada em EM.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta apenas monossílabos tônicos acentuados.',
   '{"A":"Pá – pé – pó.","B":"De – me – se.","C":"O – a – e.","D":"Mar – sol – paz.","E":"Em – por – com."}'::jsonb,
   'A', 'Pá, pé e pó são monossílabos tônicos terminados em A, E e O.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A alternativa em que todas as palavras estão grafadas conforme o Acordo Ortográfico é:',
   '{"A":"Vôo – enjôo – crêem.","B":"Voo – enjoo – creem.","C":"Vôo – enjoo – creem.","D":"Voo – enjôo – crêem.","E":"Vôo – enjôo – creem."}'::jsonb,
   'B', 'As formas atuais são voo, enjoo e creem, sem circunflexo.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra é paroxítona terminada em L.',
   '{"A":"Papel.","B":"Fácil.","C":"Café.","D":"Sofá.","E":"Amor."}'::jsonb,
   'B', 'Fácil é paroxítona terminada em L. Papel é oxítona.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são oxítonas acentuadas pela mesma regra.',
   '{"A":"Sofá – café – cipó.","B":"Médico – lâmpada – público.","C":"Fácil – café – árvore.","D":"Saída – médico – também.","E":"Herói – lápis – sofá."}'::jsonb,
   'A', 'Sofá, café e cipó são oxítonas terminadas em A, E e O. (Enunciado ajustado em relação ao material original.)'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'A palavra “juízes” recebe acento porque:',
   '{"A":"É proparoxítona.","B":"O I tônico forma hiato e fica sozinho na sílaba.","C":"É oxítona terminada em ES.","D":"É paroxítona terminada em S.","E":"Possui ditongo aberto."}'::jsonb,
   'B', 'Ju-í-zes: o I é tônico, forma hiato com a vogal anterior e fica sozinho na sílaba.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que o acento diferencial está corretamente empregado.',
   '{"A":"Os servidores tem documentos.","B":"O servidor têm documentos.","C":"Os servidores têm documentos.","D":"Os servidores vem amanhã.","E":"O servidor vêm amanhã."}'::jsonb,
   'C', 'Eles têm: terceira pessoa do plural do presente do indicativo de ter.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são oxítonas.',
   '{"A":"Café – papel – armazém.","B":"Fácil – lápis – caráter.","C":"Médico – público – lâmpada.","D":"Árvore – história – série.","E":"Tórax – álbum – vírus."}'::jsonb,
   'A', 'Café, papel e armazém têm a última sílaba tônica.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'A palavra que não recebe acento gráfico segundo a regra do hiato é:',
   '{"A":"País.","B":"Baú.","C":"Saúde.","D":"Rainha.","E":"Saída."}'::jsonb,
   'D', 'Rainha não recebe acento porque o I é seguido de NH.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada está corretamente acentuada.',
   '{"A":"O documento contem informações relevantes.","B":"Os documentos contêm informações relevantes.","C":"O servidor intervem no procedimento.","D":"Os servidores mantém a decisão.","E":"O relatório provem do setor."}'::jsonb,
   'B', 'Contêm é o plural de contém. As demais exigem: contém, intervém, mantêm e provém.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente acentuadas.',
   '{"A":"Ideia – heroico – assembleia – voo.","B":"Idéia – heróico – assembléia – vôo.","C":"Ideia – heróico – assembleia – voo.","D":"Idéia – heroico – assembléia – voo.","E":"Ideia – heroico – assembléia – vôo."}'::jsonb,
   'A', 'As formas atuais são ideia, heroico, assembleia e voo.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que a justificativa da acentuação está correta.',
   '{"A":"“Árvore” é oxítona terminada em E.","B":"“Café” é paroxítona terminada em E.","C":"“Médico” é proparoxítona, e todas as proparoxítonas são acentuadas.","D":"“Fácil” é proparoxítona terminada em L.","E":"“Também” é paroxítona terminada em EM."}'::jsonb,
   'C', 'Médico é proparoxítona.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   '“Cipó” é acentuada porque é:',
   '{"A":"Proparoxítona.","B":"Oxítona terminada em O.","C":"Paroxítona terminada em O.","D":"Monossílabo átono.","E":"Hiato."}'::jsonb,
   'B', 'Ci-pó: oxítona terminada em O.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   '“Álbuns” é acentuada porque é:',
   '{"A":"Oxítona terminada em ENS.","B":"Paroxítona terminada em UNS.","C":"Proparoxítona.","D":"Monossílabo tônico.","E":"Oxítona terminada em S."}'::jsonb,
   'B', 'Ál-buns: paroxítona terminada em UNS.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Hifens, sem acento.","B":"Hífens, com acento.","C":"Hífenes, com acento.","D":"Hiféns, com acento.","E":"Hifenes, sem acento."}'::jsonb,
   'A', 'Hífen (acentuada) × hifens (sem acento): a terminação em -ens muda a regra.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Heróis” é acentuada porque é:',
   '{"A":"Paroxítona com ditongo aberto EI.","B":"Oxítona terminada em ditongo aberto ÓI.","C":"Proparoxítona.","D":"Monossílabo tônico.","E":"Hiato."}'::jsonb,
   'B', 'He-róis: oxítona terminada em ditongo aberto ÓI + S.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   '“Ideia” perdeu o acento com o Acordo porque é:',
   '{"A":"Oxítona.","B":"Paroxítona com ditongo aberto EI.","C":"Proparoxítona.","D":"Monossílabo tônico.","E":"Oxítona com hiato."}'::jsonb,
   'B', 'I-dei-a: paroxítona; o ditongo aberto EI perdeu o acento.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   '“Raiz” não leva acento porque:',
   '{"A":"É proparoxítona.","B":"O I é seguido de Z.","C":"É monossílabo.","D":"Tem ditongo aberto.","E":"É paroxítona terminada em Z."}'::jsonb,
   'B', 'O I não está sozinho nem acompanhado de S: é seguido de Z.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Assinale a forma correta: “Os servidores ___ a decisão.”',
   '{"A":"mantêm","B":"mantém","C":"mantem","D":"mantêem","E":"mantein"}'::jsonb,
   'A', 'Plural de "mantém": "mantêm".'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Complete: “Preciso ___ os documentos na pasta.”',
   '{"A":"pôr","B":"por","C":"pór","D":"pôs","E":"poder"}'::jsonb,
   'A', '"Pôr" (verbo) leva acento; "por" é preposição.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a grafia correta, conforme o Acordo Ortográfico.',
   '{"A":"Voo","B":"Vôo","C":"Vooo","D":"Voô","E":"Vuo"}'::jsonb,
   'A', 'O acento do hiato OO foi eliminado.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Complete: “O candidato ___ amanhã; os candidatos ___ depois.”',
   '{"A":"vem – vêm","B":"vêm – vem","C":"vem – vem","D":"vêm – vêm","E":"vêem – vem"}'::jsonb,
   'A', 'Singular "vem"; plural "vêm".'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   '“Tórax” é acentuada porque é:',
   '{"A":"Paroxítona terminada em X.","B":"Oxítona terminada em X.","C":"Proparoxítona.","D":"Monossílabo tônico.","E":"Hiato."}'::jsonb,
   'A', 'Tó-rax: paroxítona terminada em X.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   '“Constrói” é acentuada porque é:',
   '{"A":"Paroxítona terminada em I.","B":"Oxítona terminada em ditongo aberto ÓI.","C":"Proparoxítona.","D":"Monossílabo átono.","E":"Hiato."}'::jsonb,
   'B', 'Cons-trói: oxítona terminada em ditongo aberto ÓI.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
