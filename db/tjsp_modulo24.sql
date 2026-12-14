-- TJSP — Bloco I (Língua Portuguesa) — Módulo 24: termos essenciais da oração — sujeito e predicado (aprofunda o Módulo 14).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 24 (Módulo 24).
delete from days where track = 'tjsp' and week = 101 and day_number = 24;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 24, 'Termos essenciais da oração: sujeito e predicado, classificação do sujeito e tipos de predicado')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Sujeito e predicado; sujeito simples, composto e oculto', 35, $$POR QUE ESTE MÓDULO IMPORTA
Sujeito e predicado são os dois termos essenciais da oração, indispensáveis para concordância verbal, pontuação, regência e análise sintática. A banca explora a identificação do sujeito, suas classificações e as diferenças entre sujeito oculto, indeterminado e oração sem sujeito.

SUJEITO
Termo da oração sobre o qual se declara alguma coisa. "O servidor chegou cedo." (quem chegou? o servidor). "Os candidatos estudaram bastante." "A comissão analisou os documentos." "Meu irmão trabalha no tribunal." A pergunta ao verbo é um recurso inicial, não uma regra infalível: o sujeito se identifica pela estrutura sintática (concordância com o verbo), não só pelo sentido.

PREDICADO
Tudo o que se declara a respeito do sujeito. "O servidor chegou cedo." (sujeito: o servidor; predicado: chegou cedo). "A comissão analisou os documentos." (predicado: analisou os documentos).
Como identificar: 1) localize o verbo; 2) identifique o termo com o qual ele concorda; 3) esse termo normalmente é o sujeito; 4) o restante da oração é o predicado. "Os servidores responsáveis pelo atendimento organizaram os documentos." — verbo: organizaram; sujeito: os servidores responsáveis pelo atendimento; predicado: organizaram os documentos. O sujeito pode ser extenso: não confunda tamanho com classificação.

CLASSIFICAÇÃO DO SUJEITO
Cinco possibilidades: simples, composto, oculto (desinencial), indeterminado e oração sem sujeito (sujeito inexistente).

SUJEITO SIMPLES
Um só núcleo (a palavra mais importante do sujeito, em geral substantivo ou pronome). "O servidor chegou cedo." "A comissão responsável pelo concurso publicou o edital." (núcleo: comissão). "Meu irmão mais velho trabalha no tribunal." (núcleo: irmão). Tabela: "O candidato estudou." (candidato); "Os documentos foram entregues." (documentos); "A nova comissão iniciou os trabalhos." (comissão); "Meu melhor amigo passou no concurso." (amigo). Não conte as palavras do sujeito; conte os núcleos.

SUJEITO COMPOSTO
Dois ou mais núcleos. "João e Maria estudaram para a prova." "O diretor e os servidores participaram da reunião." (núcleos: diretor e servidores). "Português, Matemática e Informática são disciplinas importantes." "A comissão e os candidatos aguardaram o resultado." Antes do verbo: concordância normalmente no plural ("Os candidatos e os fiscais chegaram cedo."). Depois do verbo: o verbo também pode concordar com o composto posposto ("Chegaram os candidatos e os fiscais."); a ordem não altera a classificação. Pessoas gramaticais diferentes: 1ª prevalece sobre 2ª e 3ª; 2ª prevalece sobre 3ª ("Eu e você estudaremos juntos." "Tu e ele participareis da reunião." — tradicional; "participarão" — uso corrente).

SUJEITO OCULTO, ELÍPTICO OU DESINENCIAL
Não aparece na oração, mas é identificado pela terminação verbal ou pelo contexto. "Estudei bastante." (eu). "Chegamos cedo." (nós). "Faremos a revisão amanhã." (nós). "Os candidatos chegaram cedo e aguardaram o início da prova." (os candidatos, na segunda oração). Pelo contexto: "O servidor chegou ao setor, conferiu os documentos e iniciou o atendimento." — o sujeito das três orações é "o servidor"; nas duas últimas está oculto.
Pegadinha: oculto não é indeterminado. "Chegamos cedo." → oculto: nós. "Chegaram cedo." → pode ser indeterminado, se não houver referência a quem chegou. A terminação verbal e o contexto decidem.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Sujeito indeterminado e oração sem sujeito', 30, $$SUJEITO INDETERMINADO
Existe alguém praticando a ação, mas não se sabe ou não se quer identificar quem. Duas construções.
1) Verbo na 3ª pessoa do plural, sem referência a sujeito determinado: "Disseram que a prova será difícil." "Publicaram o resultado ontem." "Informaram que o atendimento será suspenso." "Encontraram documentos no corredor." Quem disse? Não sabemos: sujeito indeterminado. Atenção: se o contexto já indica quem praticou, o sujeito é determinado (oculto): "Os fiscais chegaram. Informaram que a prova começaria às oito horas." (os fiscais).
2) Verbo na 3ª pessoa do singular com índice de indeterminação (SE): "Precisa-se de funcionários." "Vive-se bem naquela cidade." "Trabalha-se muito naquele setor." "Confia-se nos servidores experientes." O "se" é índice de indeterminação; o verbo fica no singular.

ÍNDICE DE INDETERMINAÇÃO × PARTÍCULA APASSIVADORA
"Precisa-se de funcionários." — verbo precisar; sujeito indeterminado; "de funcionários" é objeto indireto; verbo no singular. "Vendem-se imóveis." — voz passiva sintética; "imóveis" é sujeito paciente (= Imóveis são vendidos); verbo no plural. Mais: "Precisa-se de servidores." (indeterminado); "Necessita-se de documentos." (indeterminado); "Vive-se bem aqui." (indeterminado); "Alugam-se casas." (sujeito simples: casas); "Publicam-se editais." (simples: editais); "Vendem-se computadores." (simples: computadores). Regra prática: verbo que exige preposição e termo seguinte funcionando como complemento → índice de indeterminação; verbo transitivo direto e termo seguinte como sujeito paciente → partícula apassivadora.

ORAÇÃO SEM SUJEITO (SUJEITO INEXISTENTE)
Verbo impessoal: a oração não tem sujeito (não está escondido: não existe).
Fenômenos da natureza (sentido próprio): "Choveu durante a madrugada." "Nevou na região." "Ventou bastante ontem." "Trovejou durante a tempestade." Em sentido figurado ou com sujeito expresso, mudam: "Choveram reclamações durante a reunião." (sujeito simples: reclamações).
Haver = existir: "Há muitos candidatos na sala." "Havia documentos pendentes." "Houve problemas durante o atendimento." "Haverá novas oportunidades." Impessoal, na 3ª pessoa do singular. Compare: "Havia muitos candidatos." (sem sujeito) × "Existiam muitos candidatos." (sujeito simples: muitos candidatos). Nunca: "Haviam muitos candidatos", "Houveram problemas", "Haverão novas oportunidades."
Fazer (tempo decorrido): "Faz dois anos que estudo para concursos." "Faz três meses que o servidor trabalha no setor." "Faz muito tempo que o processo foi iniciado."
Ser (horas, datas, tempo): "É uma hora." "São dez horas." "Hoje são treze de dezembro." "Era meio-dia."
Condições atmosféricas e fenômenos: "Está muito frio hoje." "Faz calor nesta região." "Amanheceu cedo." "Anoiteceu rapidamente." Analise o contexto: em outros usos, esses verbos podem ter sujeito.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Tipos de predicado, análise completa e pegadinhas', 30, $$TIPOS DE PREDICADO
Classificam-se pelo núcleo.
Predicado verbal: núcleo é um verbo significativo (ação, acontecimento ou processo). "O servidor trabalhou." "O candidato estudou bastante." "A comissão publicou o edital." (núcleo: estudou).
Predicado nominal: núcleo é um nome, em geral o predicativo do sujeito, com verbo de ligação. "O candidato está preparado." (verbo de ligação: está; predicativo do sujeito: preparado; núcleo: preparado). "A prova parecia difícil." "Os servidores permaneceram atentos." "A documentação continua incompleta." Verbos de ligação: ser, estar, parecer, permanecer, continuar, ficar, tornar-se, andar. O verbo não é de ligação em todos os contextos: "O servidor está cansado." (ligação) × "O servidor está no tribunal." (localização; verbo significativo).
Predicado verbo-nominal: dois núcleos — verbo significativo e predicativo (do sujeito ou do objeto). "O candidato chegou cansado." (chegou: núcleo verbal; cansado: predicativo do sujeito). "Os servidores saíram satisfeitos." "A comissão considerou o pedido improcedente." "O juiz julgou o recurso procedente."
Resumo: verbal — ação ou processo; nominal — característica ou estado; verbo-nominal — ação ou processo + característica.

ANÁLISE COMPLETA (EXEMPLOS)
"Os servidores responsáveis pelo atendimento organizaram os documentos." — sujeito simples (núcleo: servidores); predicado verbal. "A comissão e os fiscais permaneceram atentos." — sujeito composto (comissão e fiscais); predicado nominal (predicativo: atentos). "Os candidatos chegaram confiantes." — sujeito simples; predicado verbo-nominal. "Precisa-se de servidores experientes." — "se": índice de indeterminação; sujeito indeterminado; "de servidores experientes": objeto indireto; predicado verbal. "Havia muitos documentos sobre a mesa." — sem sujeito; predicado verbal.

DIFERENÇAS QUE VOCÊ PRECISA DOMINAR
Oculto × indeterminado: "Estudamos bastante." (oculto: nós) × "Estudaram bastante." (indeterminado, sem referência) × "Os candidatos estudaram bastante." (simples). Indeterminado × sem sujeito: "Precisa-se de funcionários." (alguém precisa, não sabemos quem) × "Há funcionários no setor." (haver = existir; não há sujeito). Ligação × significativo: "O servidor está preocupado." × "O servidor está no setor."; "O servidor permaneceu tranquilo." × "O servidor permaneceu no setor." Nominal × verbo-nominal: "O candidato estava nervoso." (nominal) × "O candidato chegou nervoso." (verbo-nominal: ação de chegar + característica).

QUADROS
Sujeito: simples (um núcleo), composto (dois ou mais), oculto (pelo verbo ou contexto), indeterminado (não se identifica quem pratica), inexistente (verbo impessoal). Predicado: verbal (verbo significativo), nominal (predicativo), verbo-nominal (verbo + predicativo). Dê atenção às construções com "se", aos verbos impessoais e à identificação do núcleo do sujeito.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Sujeito e predicado', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Predicados, verbo haver, sujeito oculto e o SE.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: núcleo do sujeito, composto, oculto no contexto, indeterminado, SE, impessoais e tipos de predicado.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Identifico sujeito e predicado; diferencio sujeito simples e composto; reconheço sujeito oculto; diferencio sujeito indeterminado e oração sem sujeito; domino haver (existir) e fazer (tempo decorrido); diferencio índice de indeterminação e partícula apassivadora; identifico predicado verbal, nominal e verbo-nominal; reconheço verbos de ligação conforme o contexto. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 25 — termos integrantes da oração: objeto direto, objeto indireto, complemento nominal, agente da passiva e predicativo, com identificação prática e questões de nível crescente.
Marque este bloco como concluído para fechar o Módulo 24.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito é simples.',
   '{"A":"João e Pedro chegaram cedo.","B":"A comissão responsável pelo concurso publicou o edital.","C":"Os fiscais e os candidatos aguardaram.","D":"Chegamos ao tribunal.","E":"Há documentos pendentes."}'::jsonb,
   'B', 'Um só núcleo: comissão. A e C: composto; D: oculto; E: sem sujeito.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “Os candidatos e os fiscais chegaram cedo”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'B', 'Dois núcleos: candidatos e fiscais.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta sujeito oculto.',
   '{"A":"Os servidores chegaram cedo.","B":"Há muitos documentos.","C":"Estudamos durante a manhã.","D":"Precisa-se de funcionários.","E":"Choveu bastante."}'::jsonb,
   'C', 'A terminação "-amos" identifica o sujeito "nós", que não está escrito.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Na oração “Disseram que o resultado será divulgado amanhã”, o sujeito da primeira oração é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'D', '3ª pessoa do plural, sem referência a quem disse: indeterminado.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre oração sem sujeito.',
   '{"A":"Os candidatos chegaram cedo.","B":"Precisa-se de servidores.","C":"Havia muitos processos pendentes.","D":"Disseram que haverá mudanças.","E":"Os documentos foram entregues."}'::jsonb,
   'C', '"Haver" (existir) é impessoal. B e D: sujeito indeterminado.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “Vendem-se apartamentos”, o termo “apartamentos” exerce a função de:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Sujeito simples.","D":"Sujeito indeterminado.","E":"Predicativo."}'::jsonb,
   'C', 'Voz passiva sintética: "apartamentos" é sujeito paciente (= apartamentos são vendidos); o verbo concorda com ele.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o “se” funciona como índice de indeterminação do sujeito.',
   '{"A":"Vendem-se casas.","B":"Alugam-se salas.","C":"Publicam-se editais.","D":"Precisa-se de funcionários.","E":"Entregam-se documentos."}'::jsonb,
   'D', '"Precisar de" exige preposição: sujeito indeterminado e verbo no singular. As demais são apassivadoras.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “Faz cinco anos que estudo para concursos”, a oração principal (“Faz cinco anos”) apresenta:',
   '{"A":"Sujeito simples.","B":"Sujeito composto.","C":"Sujeito oculto.","D":"Sujeito indeterminado.","E":"Oração sem sujeito."}'::jsonb,
   'E', '"Fazer" indicando tempo decorrido é impessoal.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito é composto e aparece depois do verbo.',
   '{"A":"Os candidatos chegaram cedo.","B":"Chegaram o diretor e os servidores.","C":"O diretor chegou cedo.","D":"Estudamos bastante.","E":"Há documentos na mesa."}'::jsonb,
   'B', '"O diretor e os servidores" tem dois núcleos e vem depois do verbo.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “O candidato chegou cansado”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Sem sujeito.","E":"Nominal e composto."}'::jsonb,
   'C', 'Verbo significativo (chegou) + predicativo do sujeito (cansado): dois núcleos.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta predicado nominal.',
   '{"A":"O candidato resolveu as questões.","B":"O servidor chegou cedo.","C":"Os fiscais permaneceram atentos.","D":"A comissão publicou o edital.","E":"Os candidatos saíram satisfeitos."}'::jsonb,
   'C', '"Permaneceram" é verbo de ligação e "atentos" é o núcleo. E é verbo-nominal.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “Os servidores organizaram os documentos”, o predicado é:',
   '{"A":"Nominal.","B":"Verbal.","C":"Verbo-nominal.","D":"Inexistente.","E":"Composto."}'::jsonb,
   'B', 'O núcleo é o verbo significativo "organizaram".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo haver foi empregado corretamente.',
   '{"A":"Haviam muitos candidatos na sala.","B":"Houveram problemas no atendimento.","C":"Haverão novas oportunidades.","D":"Havia muitos candidatos na sala.","E":"Haviam documentos pendentes."}'::jsonb,
   'D', 'Haver (existir) é impessoal e fica no singular.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “Choveram reclamações durante a reunião”, o sujeito é:',
   '{"A":"Inexistente.","B":"Indeterminado.","C":"Oculto.","D":"Simples.","E":"Composto."}'::jsonb,
   'D', 'Em sentido figurado, "chover" tem sujeito: reclamações (simples).'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Na oração “A comissão e os fiscais permaneceram tranquilos”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Sem sujeito.","E":"Indeterminado."}'::jsonb,
   'B', '"Permaneceram" liga o sujeito composto ao predicativo "tranquilos": predicado nominal.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito da oração está oculto.',
   '{"A":"Disseram que haverá mudanças.","B":"O servidor e o diretor chegaram.","C":"Faremos a revisão amanhã.","D":"Há documentos pendentes.","E":"Precisa-se de funcionários."}'::jsonb,
   'C', 'O sujeito "nós" se identifica pela terminação "-emos".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “O servidor está no tribunal”, o verbo “está” indica:',
   '{"A":"Necessariamente ligação entre sujeito e predicativo.","B":"Localização, funcionando como verbo significativo.","C":"Sujeito indeterminado.","D":"Oração sem sujeito.","E":"Voz passiva."}'::jsonb,
   'B', 'Com sentido de localização, "estar" é verbo significativo.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que o predicado é verbo-nominal.',
   '{"A":"O candidato estava preparado.","B":"A prova parecia difícil.","C":"Os servidores saíram satisfeitos.","D":"O servidor trabalhou muito.","E":"A comissão permaneceu reunida."}'::jsonb,
   'C', '"Saíram" (verbo significativo) + "satisfeitos" (predicativo). A, B e E: nominais; D: verbal.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Na oração “Precisa-se de documentos”, a expressão “de documentos” é:',
   '{"A":"Sujeito simples.","B":"Sujeito composto.","C":"Objeto indireto.","D":"Objeto direto.","E":"Predicativo."}'::jsonb,
   'C', '"Precisar" exige "de": o termo é objeto indireto, e o sujeito é indeterminado.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa cuja análise está inteiramente correta.',
   '{"A":"Em “Há candidatos”, o sujeito é “candidatos”.","B":"Em “Vendem-se casas”, o sujeito é indeterminado.","C":"Em “Chegamos cedo”, o sujeito é oculto: nós.","D":"Em “O candidato chegou cansado”, o predicado é nominal.","E":"Em “Precisa-se de funcionários”, o sujeito é “funcionários”."}'::jsonb,
   'C', 'A: oração sem sujeito; B: sujeito simples (casas); D: verbo-nominal; E: sujeito indeterminado.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “Meu irmão mais velho trabalha no tribunal”, o núcleo do sujeito é:',
   '{"A":"irmão","B":"velho","C":"mais","D":"tribunal","E":"meu"}'::jsonb,
   'A', 'O núcleo é o substantivo "irmão"; as demais palavras o acompanham.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Português, Matemática e Informática são disciplinas importantes”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'B', 'Três núcleos: Português, Matemática e Informática.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O servidor chegou ao setor, conferiu os documentos e iniciou o atendimento”, o sujeito de “conferiu” é:',
   '{"A":"Indeterminado.","B":"Oculto (o servidor).","C":"Inexistente.","D":"Composto.","E":"Simples e expresso."}'::jsonb,
   'B', 'Recuperável pelo contexto: o servidor.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Informaram que o atendimento será suspenso”, sem referência a quem informou, o sujeito de “Informaram” é:',
   '{"A":"Oculto.","B":"Indeterminado.","C":"Simples.","D":"Composto.","E":"Inexistente."}'::jsonb,
   'B', '3ª pessoa do plural sem referência: indeterminado.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “Necessita-se de documentos”, o “se” é:',
   '{"A":"Partícula apassivadora.","B":"Índice de indeterminação do sujeito.","C":"Pronome reflexivo.","D":"Conjunção integrante.","E":"Parte do verbo."}'::jsonb,
   'B', '"Necessitar de" exige preposição: sujeito indeterminado.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “Alugam-se casas”, o termo “casas” é:',
   '{"A":"Objeto indireto.","B":"Sujeito.","C":"Predicativo.","D":"Objeto direto.","E":"Adjunto adverbial."}'::jsonb,
   'B', 'Sujeito paciente da voz passiva sintética (casas são alugadas).'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “Houve problemas durante o atendimento”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'E', '"Haver" (ocorrer, existir) é impessoal: oração sem sujeito.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “São dez horas”, a oração apresenta:',
   '{"A":"Sujeito simples.","B":"Sujeito composto.","C":"Sujeito oculto.","D":"Oração sem sujeito.","E":"Sujeito indeterminado."}'::jsonb,
   'D', 'O verbo "ser" indicando horas é impessoal.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “A documentação continua incompleta”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Sem predicado.","E":"Composto."}'::jsonb,
   'B', '"Continua" é verbo de ligação; o núcleo é "incompleta".'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “O juiz julgou o recurso procedente”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Sem sujeito.","E":"Indeterminado."}'::jsonb,
   'C', 'Verbo significativo (julgou) + predicativo do objeto (procedente).'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo é de ligação.',
   '{"A":"O servidor está no tribunal.","B":"O servidor está preocupado.","C":"O servidor chegou cedo.","D":"Choveu ontem.","E":"Há documentos."}'::jsonb,
   'B', '"Está" liga o sujeito ao predicativo "preocupado". Em A, indica localização.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Em “O candidato está preparado”, o núcleo do predicado é:',
   '{"A":"está","B":"preparado","C":"candidato","D":"o","E":"Não há núcleo."}'::jsonb,
   'B', 'No predicado nominal, o núcleo é o predicativo "preparado".')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);