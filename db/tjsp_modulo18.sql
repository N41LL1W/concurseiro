-- TJSP — Bloco I (Língua Portuguesa) — Módulo 18: ortografia oficial, acentuação gráfica e emprego do hífen.
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 18 (Módulo 18).
delete from days where track = 'tjsp' and week = 101 and day_number = 18;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 18, 'Ortografia oficial, acentuação gráfica e emprego do hífen')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Ortografia I: S, SS, C, Ç, SC, SÇ, X, G, J, Z e H', 35, $$O QUE É ORTOGRAFIA
Conjunto de regras que determina a maneira correta de escrever as palavras. Algumas palavras são difíceis porque têm sons semelhantes e grafias diferentes: exceção, excessivo, privilégio, empecilho, beneficente, reivindicar, cabeleireiro, discricionariedade. Nem sempre a pronúncia basta: muitas vezes é preciso conhecer a palavra e sua origem. Observação: o edital do TJSP não lista ortografia, acentuação nem hífen entre os tópicos de Língua Portuguesa; o módulo é reforço útil, mas com prioridade menor que revisão e simulados.

S, SS, C, Ç, SC, SÇ E X
S: análise, pesquisa, casa, camisa, aviso, decisão; entre vogais, costuma ter som de /z/ (casa, mesa, visita, presente). SS: entre vogais, som de /s/ — assunto, processo, necessário, possibilidade, profissional, comissão, pressão, discussão, acesso. Compare: casa (/z/), caça (/s/), massa (/s/).
C e Ç: C antes de E e I tem som de /s/ (cidade, certeza, cidadania, civil, decisão); Ç antes de A, O e U (atenção, constituição, requisição, serviço, solução, criança, exceção); nunca antes de E ou I ("çe" e "çi" não existem).
SC: crescer, descer, piscina, disciplina, fascínio, adolescente. SÇ: nasça, cresça, desça ("Ele quer que o projeto cresça." "É importante que a criança nasça saudável.").
X: som de /ch/ (xícara, enxame, caixa); /z/ (exame, exemplo, executar); /s/ (máximo, próximo, sintaxe); /ks/ (táxi, tóxico, fixo). Memorize: enxergar, enxugar, enxame, enxaqueca, mexer, mexicano, exceção, expectativa. X × CH: enxergar, enxame, mexer, xícara, enxugar, faixa × cheiro, chave, chuva, chaveiro, chaminé, fachada. Não há regra universal: memorize as grafias mais cobradas.

G E J
G: viagem, relógio, ferrugem, coragem, exigência, legislação, inteligência, procedimento. Terminação -agem em geral com G: viagem, coragem, aprendizagem, linguagem, paisagem (exceção: pajem). J: jeito, jejum, jiboia, hoje, sujeito, laje, traje, rejeitar. Pegadinha: "viagem" (substantivo, com G) × "viajem" (forma do verbo viajar, com J): "Desejo uma boa viagem." / "Espero que vocês viajem amanhã."

Z E S
-ez e -eza formam substantivos abstratos de adjetivos: belo → beleza; pobre → pobreza; rico → riqueza; rápido → rapidez; sensato → sensatez; maduro → madureza. -izar: realizar, organizar, modernizar, atualizar, fiscalizar, memorizar. Quando a palavra primitiva tem S no radical, mantém-se o S antes de -ar: análise → analisar; pesquisa → pesquisar; paralisia → paralisar. Compare: moderno → modernizar × análise → analisar.

H
O H inicial não representa som próprio: hoje, homem, história, hábito, hospital, herança, hipótese, homenagem. Faz parte de dígrafos: chave, chuva, filho, trabalho, ninho. Atenção: haja (verbo haver) × aja (verbo agir); houve (haver) × ouve (ouvir) — "Espero que haja solução." "É necessário que ele aja com prudência." "Houve uma reunião." "Ele ouve atentamente."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Parônimos confundidos e grafias mais erradas', 15, $$PALAVRAS FREQUENTEMENTE CONFUNDIDAS
Acender (pôr em funcionamento, iluminar) × ascender (subir). Acento (sinal gráfico ou intensidade da voz) × assento (lugar para sentar). Caçar (perseguir animais) × cassar (anular, tornar sem efeito). Cessão (ato de ceder) × sessão (período de atividade) × seção (divisão, departamento). Concerto (apresentação musical) × conserto (reparo). Descriminar (deixar de considerar crime) × discriminar (distinguir, tratar de modo desigual). Mandado (ordem judicial) × mandato (período de exercício de cargo). Tráfego (circulação) × tráfico (comércio ilegal). Comprimento (extensão) × cumprimento (saudação ou execução).
Exemplos: "O servidor acendeu a luz." / "O funcionário conseguiu ascender profissionalmente." "O tribunal decidiu cassar o ato administrativo." / "O homem saiu para caçar." "Descriminar significa deixar de considerar determinada conduta criminosa; discriminar, estabelecer diferenças ou tratar alguém de maneira desigual."

GRAFIAS QUE MAIS APARECEM ERRADAS
Exceção (não "excessão"); privilégio (não "previlégio"); empecilho (não "impecilho"); beneficente (não "beneficiente"); reivindicar (não "reinvindicar"); cabeleireiro (não "cabelereiro"); mexer (não "mecher"); ansioso (não "ancioso"); asterisco (não "asterístico"); manteigueira (não "manteguera"); discricionariedade (não "discricionaridade"); pretensão (não "pretenção"); paralisação (não "paralização"); repercussão (não "repercução"); sucessivo. Atenção especial: exceção, privilégio, empecilho, reivindicar, beneficente, pretensão e repercussão.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Acentuação I: sílaba tônica, proparoxítonas, oxítonas, paroxítonas e monossílabos', 30, $$SÍLABA TÔNICA E CLASSIFICAÇÃO
Sílaba tônica: a pronunciada com maior intensidade (ca-FÉ, MÉ-sa, LÂM-pa-da). Oxítona: tônica na última sílaba (café). Paroxítona: na penúltima (mesa). Proparoxítona: na antepenúltima (lâmpada).

PROPAROXÍTONAS
Todas são acentuadas: lâmpada, médico, público, jurídico, prática, matemática, trânsito, número, próximo, dúvida, câmara, histórico. Macete: tônica na antepenúltima = acento.

OXÍTONAS
Acentuam-se as terminadas em A(s), E(s), O(s), EM e ENS: sofá, Paraná, atrás, vatapás; café, você, vocês, pontapés; avô, cipó, paletós, dominós; também, ninguém; parabéns, armazéns. Não acentuam as demais: papel, mulher, cantar, sutil, tambor, hotel, animal.

PAROXÍTONAS
Acentuam-se, em regra, as terminadas em: L (fácil, útil, amável); N (hífen, próton); R (açúcar, caráter); X (tórax, látex); PS (bíceps, fórceps); Ã(s) (órfã, ímã); ÃO(s) (órgão, bênção); UM/UNS (álbum, fórum); I(s) (júri, táxi); US (vírus, bônus); ON(s) (próton, elétron); ditongo oral, seguido ou não de S (história, série, mágoa). Não acentuam: casa, mesa, livro, caderno, parede, homem, jovem, problema, exame. A maioria das palavras do português é paroxítona, mas nem todas são acentuadas.

MONOSSÍLABOS TÔNICOS
Acentuam-se os terminados em A(s), E(s), O(s): pá, pás, pé, pés, pó, pós, mês, nós, só, dó. Não se acentuam os de outras terminações: sol, mar, faz, bem, flor, cor. Pá, nós: tônicos; de, me: átonos.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Acentuação II: ditongos abertos, hiato, acento diferencial, ter/vir e formas verbais', 25, $$DITONGOS ABERTOS ÉI, ÉU E ÓI
Acentuam-se nas oxítonas e nos monossílabos: anéis, papéis, herói, fiéis, céu, chapéu, troféu, réis. Nas paroxítonas, após o Acordo Ortográfico, perderam o acento: ideia (e não idéia), assembleia, heroico, jiboia, plateia, europeia. Muito cobrado: herói (oxítona, acento) × heroico (paroxítona, sem acento); anéis (acento) × ideia (sem acento).

HIATO: I E U TÔNICOS
Acentuam-se o I e o U tônicos que formam hiato com a vogal anterior, quando sozinhos na sílaba ou acompanhados de S: saída, saúde, país, baú, egoísmo, faísca, juízes, raízes, miúdo. Não se acentuam: I ou U seguido de NH (rainha, moinho, bainha); I ou U depois de ditongo em paroxítonas (feiura, bocaiuva); I ou U seguido de outra letra (que não S) na mesma sílaba (raiz, juiz, Raul). Compare: saída (sa-í-da) e país (pa-ís) levam acento; rainha (ra-i-nha) e raiz (ra-iz) não.

ACENTO DIFERENCIAL
Mantém-se em pôde (passado) × pode (presente), e pôr (verbo) × por (preposição): "Ontem ele pôde comparecer." "Hoje ele não pode comparecer." "Vou pôr os documentos na mesa." "O documento foi enviado por e-mail." Facultativo: fôrma (molde) × forma. Perderam o acento diferencial: para, pelo, polo, pera.

TER E VIR
Terceira pessoa do plural do presente: tem/têm, vem/vêm. "O servidor tem experiência." "Os servidores têm experiência." "O funcionário vem amanhã." "Os funcionários vêm amanhã." Derivados: singular com acento agudo e plural com circunflexo — mantém/mantêm, contém/contêm, intervém/intervêm, convém/convêm, detém/detêm.

COMPOSTAS E FORMAS VERBAIS
Compostas: guarda-roupa, segunda-feira, beija-flor, para-brisa, pé-de-moleque. Verbo + pronome o/a: os R, S e Z finais caem e o verbo pode receber acento conforme as regras próprias: amar + o = amá-lo; fazer + o = fazê-lo; partir + o = parti-lo.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Emprego do hífen e pegadinhas de grafia', 30, $$O HÍFEN
Sinal gráfico usado em certas palavras compostas, em formações com prefixos e na ligação de pronomes a verbos.

PREFIXOS TERMINADOS EM VOGAL
Segunda palavra começa com R ou S: sem hífen, e a consoante se duplica — antissocial, antirracismo, contrarregra, minissaia, ultrassom, semirreta, autorretrato, microssistema (errado: anti-social, anti-racismo). Segunda palavra começa com a mesma vogal do prefixo: hífen — anti-inflamatório, micro-ondas, contra-ataque, auto-observação, semi-interno. Vogais diferentes: sem hífen — autoescola, infraestrutura, extraoficial, aeroespacial, semiaberto, neoexpressionismo.

PREFIXOS TERMINADOS EM CONSOANTE
Hífen quando a segunda palavra começa com a mesma consoante: inter-regional, super-resistente, hiper-requintado, sub-bibliotecário. Os prefixos sub- e sob- também levam hífen antes de R: sub-região, sub-reitor. Antes de letra diferente, em regra sem hífen: hipermercado, intermunicipal, supermercado, subsolo, superinteressante, intersindical, hipersensível.

PREFIXOS COM REGRAS PRÓPRIAS
Ex-, vice-, recém-, além-, aquém-, sem-, bem-, mal-, pré-, pós-, pró-: ex-presidente, ex-servidor, vice-presidente, vice-diretor, recém-nascido, recém-formado, além-mar, aquém-mar, sem-terra, sem-teto, bem-estar, bem-humorado, mal-estar, mal-humorado.
Pré, pós e pró tônicos, com significado próprio, levam hífen: pré-história, pós-graduação, pró-reitor, pré-escola, pós-operatório, pró-europeu. Átonos, ligam-se sem hífen: preexistente, predeterminado, pospor. Bem geralmente com hífen (bem-estar, bem-vindo, bem-humorado), mas há aglutinadas (benfeito, benfeitor, benquerer). Mal leva hífen antes de vogal, H e L (mal-estar, mal-humorado, mal-limpo); em outros casos aglutina (malcriado, maldizer, malfeito).

PALAVRAS COMPOSTAS E ADJETIVOS COMPOSTOS
Compostas por justaposição, com unidade de sentido: guarda-chuva, segunda-feira, arco-íris, beija-flor, matéria-prima, decreto-lei, primeiro-ministro, cirurgião-dentista, norte-americano. Adjetivos pátrios e de elementos de composição: mato-grossense, afro-brasileiro, luso-brasileiro, anglo-americano. Perderam o hífen após o Acordo: autoescola, antissocial, infraestrutura, contrarregra, extraoficial; micro-ondas permanece com hífen (vogais iguais).

LOCUÇÕES
Em regra, sem hífen: fim de semana, sala de jantar, café com leite, dia a dia, cão de guarda, cor de vinho, pão de ló. Exceções consagradas: água-de-colônia, cor-de-rosa, mais-que-perfeito, pé-de-meia, ao deus-dará. Não confunda palavra composta com locução.

RESUMO DO HÍFEN
Vogais iguais: hífen (micro-ondas). Vogais diferentes: sem hífen (autoescola). Prefixo em vogal + R ou S: duplica (antissocial). Prefixo em consoante + mesma consoante: hífen (inter-regional). Ex-, vice-, recém-: hífen. Pré-, pós-, pró- tônicos: hífen. Locuções: sem hífen. Compostos consagrados: hífen (guarda-chuva).

PEGADINHAS (CORRETO × ERRADO)
Exceção × excessão; privilégio × previlégio; empecilho × impecilho; reivindicar × reinvindicar; ansioso × ancioso; beneficente × beneficiente; ideia × idéia; heroico × heróico; jiboia × jibóia; assembleia × assembléia; micro-ondas × microondas; antissocial × anti-social; autoescola × auto-escola; infraestrutura × infra-estrutura; fim de semana × fim-de-semana; ex-presidente × expresidente.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Ortografia, acentuação e hífen', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Classificação, hiato, hífen e grafias em contexto.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: -izar/-isar, SÇ, viagem/viajem, haja/aja, discriminar, monossílabos, ditongos, hiato, tem/têm, sub-, pós- e compostos.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Quadro de memorização, plano de revisão e próximo módulo', 8, $$QUADRO DE MEMORIZAÇÃO
Proparoxítonas: todas acentuadas. Oxítonas: A, E, O, EM, ENS e plurais. Paroxítonas: terminações específicas (L, N, R, X, PS, Ã, ÃO, UM, I, US, ON, ditongo). Monossílabos tônicos: A, E, O e plurais. Hiato: I e U tônicos, nas condições da regra. Ditongos abertos: acentuados em oxítonas e monossílabos, não em paroxítonas. Acento diferencial: pôde/pode e pôr/por. Ter e vir: tem/têm e vem/vêm. Prefixo + mesma vogal: hífen. Prefixo + R ou S, após vogal: duplica. Ex-, vice-, recém-: hífen. Locuções: em regra, sem hífen.

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: ortografia (S, SS, C, Ç, X, G, J, Z). Dia 2: parônimos e palavras que causam confusão. Dia 3: acentuação (oxítonas, paroxítonas, proparoxítonas). Dia 4: hiato, ditongos, acento diferencial e hífen. Dia 5: refazer as 20 questões e revisar os erros. Não tente decorar tudo de uma vez: estude as regras e mantenha uma lista das palavras que você errou. Os erros entram automaticamente no caderno de erros do app.

CHECKLIST
Identifico a grafia correta; diferencio parônimos; reconheço oxítonas, paroxítonas e proparoxítonas; aplico as regras de acentuação; identifico o que perdeu acento no Acordo; diferencio tem/têm e vem/vêm; uso o acento diferencial; aplico as regras do hífen; reconheço grafias erradas em frases.

PRÓXIMO MÓDULO
Módulo 19 — concordância verbal e nominal: revisão avançada e casos especiais (sujeito composto, partitivas, porcentagens, o SE, verbos impessoais, adjetivos). Retoma os Módulos 6 e 9. Depois, o Módulo 20 fecha o Bloco I com a revisão geral e o simulado de Português.
Marque este bloco como concluído para fechar o Módulo 18.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão grafadas corretamente.',
   '{"A":"Excessão, privilégio, empecilho.","B":"Exceção, privilégio, empecilho.","C":"Exceção, previlégio, impecilho.","D":"Excessão, previlégio, impecilho.","E":"Exceção, privilégio, impecilho."}'::jsonb,
   'B', 'As formas corretas são exceção, privilégio e empecilho.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A alternativa em que todas as palavras estão acentuadas corretamente é:',
   '{"A":"Idéia, heróico, assembléia.","B":"Ideia, heroico, assembleia.","C":"Idéia, heroico, assembléia.","D":"Ideia, heróico, assembleia.","E":"Jibóia, ideia, heróico."}'::jsonb,
   'B', 'Após o Acordo, as paroxítonas com ditongos abertos EI e OI perderam o acento: ideia, heroico, assembleia.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são proparoxítonas.',
   '{"A":"Médico, público, lâmpada.","B":"Café, número, jurídico.","C":"Fácil, trânsito, também.","D":"Histórico, papel, matemática.","E":"Próximo, alguém, câmara."}'::jsonb,
   'A', 'Médico, público e lâmpada têm a tônica na antepenúltima sílaba. Nas demais há oxítonas (café, também, alguém) ou paroxítonas (fácil, papel).'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A palavra que é acentuada pela mesma regra de “saúde” (hiato com I ou U tônico) é:',
   '{"A":"Rainha.","B":"Juiz.","C":"País.","D":"Raiz.","E":"Moinho."}'::jsonb,
   'C', '"País" (pa-ís) tem I tônico em hiato, acompanhado de S. Rainha e moinho (NH) e raiz e juiz (outra letra na sílaba) não recebem acento.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que a grafia, quanto ao hífen, está correta.',
   '{"A":"Anti-social.","B":"Auto-escola.","C":"Microondas.","D":"Antissocial.","E":"Infra-estrutura."}'::jsonb,
   'D', 'Prefixo terminado em vogal + S: sem hífen e com duplicação (antissocial). Os demais seriam autoescola, micro-ondas e infraestrutura.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta somente oxítonas acentuadas.',
   '{"A":"Café, também, parabéns.","B":"Mesa, papel, café.","C":"Fácil, alguém, cipó.","D":"Lâmpada, avô, ninguém.","E":"Júri, sofá, também."}'::jsonb,
   'A', 'Café (E), também (EM) e parabéns (ENS) são oxítonas acentuadas. Nas demais há paroxítonas (mesa, fácil, júri) ou proparoxítona (lâmpada).'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Na frase “Os servidores têm experiência e o diretor mantém a equipe informada”, os acentos foram empregados porque:',
   '{"A":"Todas as palavras são proparoxítonas.","B":"Indicam plural em “têm” e forma verbal derivada de “ter” em “mantém”.","C":"São acentos diferenciais facultativos.","D":"Indicam hiato.","E":"Todas são oxítonas terminadas em EM."}'::jsonb,
   'B', '"Têm" é o plural de "tem"; "mantém" é derivado de "ter" (singular com agudo; plural, "mantêm").'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras apresentam grafia correta.',
   '{"A":"Viagem, viajem, análise, pesquisar.","B":"Viajem, viajem, análize, pesquizar.","C":"Viagem, viagem, análise, pesquizar.","D":"Viajem, viagem, análize, pesquisar.","E":"Viagem, viajem, análize, pesquisar."}'::jsonb,
   'A', 'Análise e pesquisar mantêm o S do radical; "viagem" (substantivo) e "viajem" (verbo) são ambas corretas.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'A palavra que recebe acento pela mesma regra de “fácil” (paroxítona terminada em L) é:',
   '{"A":"Café.","B":"Médico.","C":"Amável.","D":"Sofá.","E":"Baú."}'::jsonb,
   'C', '"Amável" é paroxítona terminada em L. Café e sofá: oxítonas em E e A; médico: proparoxítona; baú: hiato.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen foi empregado incorretamente.',
   '{"A":"Ex-presidente.","B":"Vice-diretor.","C":"Pós-graduação.","D":"Micro-ondas.","E":"Auto-escola."}'::jsonb,
   'E', '"Autoescola": o prefixo termina em O e a palavra seguinte começa por E (vogais diferentes): sem hífen.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são paroxítonas acentuadas.',
   '{"A":"Fácil, açúcar, tórax.","B":"Café, sofá, cipó.","C":"Médico, lâmpada, público.","D":"Papel, mulher, também.","E":"Mar, sol, flor."}'::jsonb,
   'A', 'Fácil (L), açúcar (R) e tórax (X) são paroxítonas acentuadas. B: oxítonas; C: proparoxítonas.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Na frase “Espero que eles viajem amanhã”, a palavra “viajem” é escrita com J porque:',
   '{"A":"É um substantivo derivado de viagem.","B":"É uma forma do verbo viajar.","C":"Toda palavra terminada em agem é escrita com J.","D":"É uma palavra proparoxítona.","E":"É uma exceção à regra do hífen."}'::jsonb,
   'B', '"Viajem" é forma do verbo viajar (subjuntivo); o substantivo "viagem" leva G.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras devem receber acento gráfico (estão escritas aqui sem acento).',
   '{"A":"Item, jovem, homem.","B":"Saida, bau, pais.","C":"Ideia, jiboia, assembleia.","D":"Papel, raiz, juiz.","E":"Casa, mesa, livro."}'::jsonb,
   'B', 'Saída, baú e país têm I ou U tônico em hiato. As demais já estão corretas sem acento.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do hífen está correto em todos os casos.',
   '{"A":"Antiinflamatório, microondas, contrataque.","B":"Anti-inflamatório, micro-ondas, contra-ataque.","C":"Anti inflamatório, micro-ondas, contra ataque.","D":"Antiinflamatório, micro-ondas, contra-ataque.","E":"Anti-inflamatório, microondas, contra-ataque."}'::jsonb,
   'B', 'Prefixo e palavra com a mesma vogal (anti+i, micro+o, contra+a): hífen.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra apresenta acento diferencial.',
   '{"A":"Pôde.","B":"Café.","C":"Lâmpada.","D":"Saúde.","E":"Histórico."}'::jsonb,
   'A', '"Pôde" (passado) distingue-se de "pode" (presente). Café: oxítona; lâmpada e histórico: proparoxítonas; saúde: hiato.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Ansioso, beneficente, reivindicar.","B":"Ancioso, beneficiente, reinvindicar.","C":"Ansioso, beneficiente, reivindicar.","D":"Ancioso, beneficente, reinvindicar.","E":"Ansioso, beneficente, reinvindicar."}'::jsonb,
   'A', 'Ansioso, beneficente e reivindicar. As demais trazem ancioso, beneficiente ou reinvindicar.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa com palavra escrita de acordo com a regra de duplicação de R ou S após prefixo terminado em vogal.',
   '{"A":"Anti-racismo.","B":"Contrarregra.","C":"Super-resistente.","D":"Micro-região.","E":"Auto-retrato."}'::jsonb,
   'B', '"Contrarregra": prefixo em vogal + R, sem hífen e com R duplicado. C: prefixo em consoante (super-); A, D e E deveriam ser antirracismo, microrregião e autorretrato.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra é acentuada por ser oxítona terminada em EM ou ENS.',
   '{"A":"Hífen.","B":"Ninguém.","C":"Álbum.","D":"Próton.","E":"Fácil."}'::jsonb,
   'B', '"Ninguém" é oxítona terminada em EM. Hífen e próton terminam em N; álbum, em UM; fácil, em L (paroxítonas).'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a locução está corretamente escrita segundo a regra geral.',
   '{"A":"Fim-de-semana.","B":"Sala-de-jantar.","C":"Café-com-leite.","D":"Fim de semana.","E":"Dia-a-dia."}'::jsonb,
   'D', 'Em regra, as locuções não levam hífen: fim de semana, sala de jantar, café com leite, dia a dia.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão de acordo com a ortografia oficial vigente.',
   '{"A":"Autoescola, antissocial, infraestrutura, micro-ondas.","B":"Auto-escola, anti-social, infra-estrutura, microondas.","C":"Autoescola, anti-social, infra-estrutura, micro-ondas.","D":"Auto-escola, antissocial, infraestrutura, microondas.","E":"Autoescola, antissocial, infra-estrutura, microondas."}'::jsonb,
   'A', 'Autoescola, antissocial e infraestrutura (sem hífen) e micro-ondas (vogais iguais: hífen).'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que ambas as palavras estão corretamente grafadas.',
   '{"A":"Analisar e modernisar.","B":"Analizar e modernizar.","C":"Analisar e modernizar.","D":"Analizar e modernisar.","E":"Pesquizar e fiscalizar."}'::jsonb,
   'C', 'Analisar mantém o S de "análise"; modernizar é -izar (de "moderno").'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Complete: “É importante que a criança ________ saudável.”',
   '{"A":"nasça","B":"nasce","C":"nassa","D":"nasse","E":"naça"}'::jsonb,
   'A', 'Presente do subjuntivo de nascer: nasça (SÇ).'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Complete: “Espero que todos ________ com segurança.”',
   '{"A":"viagem","B":"viajem","C":"viagen","D":"viajam","E":"viaiem"}'::jsonb,
   'B', 'Subjuntivo do verbo viajar: viajem (com J).'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Complete: “Espero que ________ solução para o problema.”',
   '{"A":"aja","B":"haja","C":"há","D":"ouve","E":"houve"}'::jsonb,
   'B', 'Subjuntivo de haver (existir): haja. "Aja" vem de agir.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “Não se deve discriminar ninguém por sua origem”, “discriminar” significa:',
   '{"A":"Deixar de considerar crime.","B":"Tratar de modo desigual, distinguir.","C":"Perdoar.","D":"Confirmar.","E":"Ceder."}'::jsonb,
   'B', 'Discriminar = distinguir, tratar desigualmente; descriminar = deixar de considerar crime.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente acentuadas.',
   '{"A":"Mês, nós, só.","B":"Mes, nós, só.","C":"Mês, nos, só.","D":"Mês, nós, so.","E":"Mês, nós, sól."}'::jsonb,
   'A', 'Monossílabos tônicos terminados em A, E, O (e plurais) levam acento: mês, nós, só.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que o acento está correto.',
   '{"A":"Ideia, herói, anéis.","B":"Idéia, herói, anéis.","C":"Ideia, heroí, anéis.","D":"Ideia, herói, aneis.","E":"Ideia, héroi, anéis."}'::jsonb,
   'A', 'Paroxítona "ideia" perdeu o acento; as oxítonas "herói" e "anéis" mantêm o ditongo aberto acentuado.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são acentuadas por conter hiato.',
   '{"A":"Saída, baú, país.","B":"Rainha, moinho, bainha.","C":"Raiz, juiz, Raul.","D":"Feiura, bocaiuva, baiuca.","E":"Casa, mesa, livro."}'::jsonb,
   'A', 'Saída, baú e país têm I ou U tônico em hiato. Nas demais, não há acento (NH, outra letra na sílaba ou ditongo antes).'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Os servidores tem experiência.","B":"Os servidores têm experiência.","C":"O servidor têm experiência.","D":"Os servidores mantem a equipe.","E":"O servidor mantêm a equipe."}'::jsonb,
   'B', 'Plural: têm (de ter). Singular: tem. Derivados: mantém (singular) e mantêm (plural).'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen está correto.',
   '{"A":"Subregião.","B":"Sub-região.","C":"Sub região.","D":"Sub-solo.","E":"Sub-mercado."}'::jsonb,
   'B', 'Sub- leva hífen antes de R: sub-região. Subsolo e submercado não levam hífen.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa corretamente escrita.',
   '{"A":"Pós graduação.","B":"Posgraduação.","C":"Pós-graduação.","D":"Pos-graduação.","E":"Pósgraduação."}'::jsonb,
   'C', '"Pós" tônico, com significado próprio, leva hífen: pós-graduação.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa em que o hífen é empregado corretamente.',
   '{"A":"Fim-de-semana.","B":"Sala-de-jantar.","C":"Guarda-chuva.","D":"Café-com-leite.","E":"Dia-a-dia."}'::jsonb,
   'C', '"Guarda-chuva" é composto consagrado; as demais são locuções, em regra sem hífen.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
