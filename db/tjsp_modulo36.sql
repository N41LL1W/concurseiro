-- TJSP — Bloco I (Língua Portuguesa) — Módulo 36: vozes verbais — ativa, passiva analítica, passiva sintética e reflexiva.
-- O texto original trazia 24 questões (anunciava 25) e não trazia gabarito; as respostas foram conferidas e foram acrescentadas 12 complementares (25 a 36).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 36 (Módulo 36).
delete from days where track = 'tjsp' and week = 101 and day_number = 36;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 36, 'Vozes verbais: ativa, passiva analítica, passiva sintética e reflexiva')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Vozes verbais, voz ativa, passiva analítica e agente da passiva', 35, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra a identificação da voz, a transformação de frases, a manutenção do sentido, a concordância verbal e o emprego do pronome SE.

O QUE SÃO VOZES VERBAIS
Indicam a relação entre o sujeito e a ação do verbo: o sujeito pratica a ação, recebe (sofre) a ação, ou pratica e recebe a ação. Voz ativa: "O servidor analisou o processo." Voz passiva: "O processo foi analisado pelo servidor." Voz reflexiva: "O servidor se feriu."

VOZ ATIVA
O sujeito pratica a ação (sujeito agente). "O candidato resolveu a questão." "O servidor protocolou o documento." "A comissão publicou o edital." "O tribunal analisou o recurso." Análise: "O servidor analisou o processo." — sujeito: o servidor; verbo: analisou; objeto direto: o processo. Para identificar: quem pratica a ação? ("A comissão publicou o resultado." — quem publicou? a comissão.)

VOZ PASSIVA ANALÍTICA
O sujeito recebe a ação. Formada por verbo auxiliar SER + particípio do verbo principal. "O documento foi protocolado." "A prova será aplicada." "Os processos foram analisados." "As inscrições serão encerradas." Transformação: "A comissão publicou o edital." → "O edital foi publicado pela comissão." O objeto direto da ativa vira sujeito paciente; o sujeito agente vira agente da passiva.
Como transformar: 1) identifique o objeto direto ("os documentos"); 2) transforme-o em sujeito paciente; 3) use o verbo SER no tempo correspondente; 4) coloque o verbo principal no particípio; 5) se necessário, acrescente o agente da passiva. "O servidor analisou os documentos." → "Os documentos foram analisados pelo servidor."
Tempos (o tempo verbal deve ser preservado): analisa — é analisado; analisou — foi analisado; analisará — será analisado; estava analisando — estava sendo analisado; havia analisado — havia sido analisado; teria analisado — teria sido analisado.
Concordância: o auxiliar SER e o particípio concordam com o sujeito paciente ("O documento foi analisado." "Os documentos foram analisados." "A inscrição foi confirmada." "As inscrições foram confirmadas."). Errado: "Os documentos foi analisado."

AGENTE DA PASSIVA
Indica quem pratica a ação na construção passiva; vem com "por" (pelo, pela, pelos, pelas) e, em algumas construções, "de". "O processo foi analisado pelo servidor." (sujeito paciente: o processo; agente: pelo servidor). "O documento foi assinado pelo diretor." "A cidade era conhecida por todos." "O candidato foi admirado pelos professores." Pode ser omitido: "O resultado foi publicado ontem." continua na passiva analítica. Para identificar: por quem a ação foi praticada? ("A decisão foi tomada pela comissão.")$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Passiva sintética e o SE: apassivadora × indeterminação', 30, $$VOZ PASSIVA SINTÉTICA (PRONOMINAL)
Formada por verbo transitivo direto (ou transitivo direto e indireto) + pronome SE. "Vendem-se apartamentos." "Alugam-se salas comerciais." "Publicaram-se os resultados." "Entregaram-se os documentos." "Concederam-se os benefícios." O SE é partícula apassivadora.
Como identificar: transforme em passiva analítica. "Vendem-se apartamentos." → "Apartamentos são vendidos." "Publicaram-se os resultados." → "Os resultados foram publicados." O sujeito é o termo que recebe a ação (paciente), não é indeterminado: "Vendem-se apartamentos." — verbo: vendem; SE: apassivadora; sujeito paciente: apartamentos.
Concordância: o verbo concorda com o sujeito paciente. "Vende-se apartamento." / "Vendem-se apartamentos."; "Aluga-se sala." / "Alugam-se salas."; "Publicou-se o resultado." / "Publicaram-se os resultados." Errado: "Vende-se apartamentos."

O SE: PARTÍCULA APASSIVADORA OU ÍNDICE DE INDETERMINAÇÃO
Partícula apassivadora: verbo transitivo direto (ou VTDI); admite passiva equivalente; o verbo concorda com o sujeito paciente. "Vendem-se casas." = "Casas são vendidas."
Índice de indeterminação do sujeito: com verbos intransitivos, transitivos indiretos e de ligação; verbo na 3ª pessoa do singular. "Precisa-se de funcionários." "Vive-se bem naquela cidade." "Trabalha-se muito neste setor." "Era-se mais otimista naquela época." "Precisar" (necessitar) é transitivo indireto; não existe passiva "Funcionários são precisados"; "de funcionários" é objeto indireto; o sujeito é indeterminado.
Quadro: "Vendem-se casas." (VTD + SE; casas são vendidas; sujeito: casas; verbo concorda) × "Precisa-se de funcionários." (VTI + SE; sem passiva equivalente; sujeito indeterminado; verbo no singular). Mais: "Alugam-se salas." (passiva sintética; plural) × "Necessita-se de salas." (indeterminação; singular); "Contratam-se servidores." × "Precisa-se de servidores."
Macete: tente a passiva analítica; se for possível, pode haver partícula apassivadora; se o verbo for transitivo indireto, intransitivo ou de ligação, em regra o SE será índice de indeterminação. Analise a regência do verbo.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Voz reflexiva, outros valores do SE e transformações', 35, $$VOZ REFLEXIVA
O sujeito pratica e recebe a ação. "O candidato se preparou." "A servidora se machucou." "O funcionário se elogiou." "A criança se penteou." O SE tem valor reflexivo (ele penteou a si mesmo). Reflexiva recíproca: dois ou mais sujeitos praticam a ação uns sobre os outros ("Os candidatos se cumprimentaram." "Os servidores se ajudaram." "Os colegas se respeitaram."); pode-se usar "um ao outro", "uns aos outros", "mutuamente" ("Os servidores se ajudaram mutuamente.").
Reflexiva × passiva sintética: "O servidor se feriu." (reflexiva: feriu a si mesmo) × "Publicaram-se os resultados." (passiva sintética: "foram publicados"). A presença do SE não significa automaticamente voz reflexiva.

OUTROS VALORES DO SE
Parte integrante do verbo pronominal: "O candidato se arrependeu." "O servidor se queixou." "A pessoa se comportou adequadamente." "Ele se referiu ao processo." Pronome reflexivo: "A funcionária se penteou." Pronome recíproco: "Os colegas se abraçaram." Conjunção integrante: "Não sei se ele comparecerá." Conjunção condicional: "Se estudar, será aprovado." Quadro: vendem-se casas (apassivadora); precisa-se de funcionários (indeterminação); o candidato se feriu (reflexivo); os colegas se cumprimentaram (recíproco); ele se arrependeu (parte integrante); não sei se virá (integrante); se estudar, passará (condicional).

TRANSFORMAÇÃO ENTRE ATIVA E PASSIVA
Ativa → passiva: "A comissão publicou o edital." — sujeito agente: a comissão; objeto direto: o edital; objeto direto vira sujeito paciente; SER no mesmo tempo; particípio; sujeito agente vira agente da passiva: "O edital foi publicado pela comissão."
Passiva → ativa: "O processo foi analisado pelo servidor." → "O servidor analisou o processo." Tempos: publica — é publicado; publicou — foi publicado; publicará — será publicado; estava publicando — estava sendo publicado; havia publicado — havia sido publicado.
Nem toda oração vira passiva: só com objeto direto. "O candidato chegou cedo." (intransitivo: sem objeto direto) e "O servidor gosta de estudar." (transitivo indireto) não se transformam. Não confunda OI com OD: a passiva se forma a partir do objeto direto.
Verbos com dois objetos: "O servidor entregou o documento ao candidato." → "O documento foi entregue ao candidato pelo servidor." (o OD vira sujeito paciente; o OI permanece OI; o sujeito agente vira agente da passiva). "A comissão concedeu o benefício aos servidores." → "O benefício foi concedido aos servidores pela comissão." O OI não vira sujeito paciente.
Passiva sintética × analítica: "Vendem-se casas." = "Casas são vendidas."; "Publicou-se o edital." = "O edital foi publicado."; "Analisaram-se os processos." = "Os processos foram analisados."; "Entregaram-se os documentos." = "Os documentos foram entregues."; "Divulgaram-se os resultados." = "Os resultados foram divulgados."$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Efeitos de sentido, pegadinhas e resumo', 15, $$EFEITOS DE SENTIDO
Voz ativa: foco em quem praticou ("A comissão publicou o resultado."). Voz passiva: foco no resultado ("O resultado foi publicado pela comissão."). Passiva sem agente: foco no resultado, sem identificar quem agiu ("O resultado foi publicado."). A passiva é comum em textos administrativos, notícias e documentos oficiais, para destacar o objeto da ação, dar ênfase ao resultado, evitar repetir o agente e dar destaque ao fato.

PEGADINHAS
1) "Vendem-se imóveis.": "imóveis" é sujeito paciente, não objeto direto. 2) "Aluga-se salas" é errado: "Alugam-se salas." 3) Apassivadora × indeterminação ("Vendem-se casas." × "Precisa-se de funcionários."). 4) Nem toda frase com SE é reflexiva. 5) A passiva não exige agente expresso. 6) Verbo intransitivo não vira passivo ("O candidato chegou cedo."). 7) Não altere o tempo verbal ao transformar ("A comissão publicará o resultado." → "O resultado será publicado pela comissão.", e não "foi publicado").

RESUMO
Voz ativa: sujeito pratica a ação. Passiva analítica: SER + particípio. Passiva sintética: verbo + SE apassivador. Reflexiva: sujeito pratica e recebe a ação. Agente da passiva: quem pratica a ação na construção passiva. Partícula apassivadora: há sujeito paciente. Índice de indeterminação: sujeito indeterminado; verbo no singular. Concordância: o verbo concorda com o sujeito paciente. Transformação: o objeto direto da ativa vira sujeito paciente.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Vozes verbais', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Passiva sintética, SE, transformações e dois objetos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 24 — Fechamento do simulado', 5, $$Objeto direto, transformação com dois objetos, valores do SE e voz ativa.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 25 a 36 — Complementares', 12, $$Doze questões extras: transformações com diferentes tempos, reflexiva recíproca, SE de indeterminação e parte integrante do verbo.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico as três vozes verbais; transformo voz ativa em passiva analítica e vice-versa; identifico o agente da passiva; reconheço a passiva sintética; diferencio partícula apassivadora de índice de indeterminação; faço a concordância com o sujeito paciente; diferencio reflexividade de reciprocidade; reconheço outros valores do SE; identifico quando uma frase não admite passiva. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
O simulado anunciava 25 questões, mas trazia 24; as 12 complementares foram numeradas de 25 a 36. Na questão 18, o enunciado original ("Não se sabe se haverá prorrogação") tinha análise discutível do SE (a oração subordinada que acompanha o verbo permite leituras diferentes entre gramáticas); foi trocado por "Vive-se bem nesta cidade", de análise segura. Na seção de reflexiva × passiva sintética, o exemplo "Feriram-se os servidores" (ambíguo) foi trocado por "Publicaram-se os resultados".

PRÓXIMO MÓDULO
Módulo 37 — discurso direto, indireto e indireto livre: transformação do discurso, correlação verbal e alterações de pronomes, tempos verbais e advérbios.
Marque este bloco como concluído para fechar o Módulo 36.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “O servidor analisou o processo”, a voz verbal é:',
   '{"A":"Passiva analítica","B":"Passiva sintética","C":"Reflexiva","D":"Ativa","E":"Recíproca"}'::jsonb,
   'D', 'O sujeito pratica a ação.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta voz passiva analítica.',
   '{"A":"Vendem-se apartamentos.","B":"O candidato se preparou.","C":"O documento foi assinado pelo diretor.","D":"Precisa-se de servidores.","E":"Os colegas se cumprimentaram."}'::jsonb,
   'C', 'SER + particípio, com sujeito paciente.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na oração “Os documentos foram protocolados pelo servidor”, o agente da passiva é:',
   '{"A":"Os documentos","B":"Foram protocolados","C":"Pelo servidor","D":"O servidor","E":"Documentos"}'::jsonb,
   'C', 'Quem praticou a ação, introduzido por "por".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A frase “Publicaram-se os resultados” está na voz:',
   '{"A":"Ativa","B":"Passiva analítica","C":"Passiva sintética","D":"Reflexiva","E":"Recíproca"}'::jsonb,
   'C', 'Verbo transitivo direto + SE apassivador: "Os resultados foram publicados".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está corretamente empregado.',
   '{"A":"Vende-se apartamentos.","B":"Alugam-se salas comerciais.","C":"Publicou-se os resultados.","D":"Entregou-se os documentos.","E":"Divulgou-se as decisões."}'::jsonb,
   'B', 'O verbo concorda com o sujeito paciente plural.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Na frase “Precisa-se de funcionários”, o pronome SE é:',
   '{"A":"Partícula apassivadora","B":"Pronome reflexivo","C":"Índice de indeterminação do sujeito","D":"Conjunção integrante","E":"Pronome recíproco"}'::jsonb,
   'C', '"Precisar" é transitivo indireto: sujeito indeterminado e verbo no singular.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o SE funciona como partícula apassivadora.',
   '{"A":"Vive-se bem nesta cidade.","B":"Trabalha-se muito aqui.","C":"Precisa-se de candidatos.","D":"Alugam-se imóveis.","E":"Arrependeu-se da decisão."}'::jsonb,
   'D', '"Imóveis são alugados": passiva sintética.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O candidato se feriu durante a prova”, a voz verbal é:',
   '{"A":"Ativa","B":"Passiva sintética","C":"Passiva analítica","D":"Reflexiva","E":"Recíproca"}'::jsonb,
   'D', 'O sujeito pratica e recebe a ação.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a frase que apresenta sentido de reciprocidade.',
   '{"A":"A servidora se penteou.","B":"O candidato se arrependeu.","C":"Os colegas se cumprimentaram.","D":"Vendem-se casas.","E":"Precisa-se de ajuda."}'::jsonb,
   'C', 'Um cumprimentou o outro.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A transformação correta de “A comissão publicou o edital” para a voz passiva é:',
   '{"A":"O edital publicou a comissão.","B":"O edital foi publicado pela comissão.","C":"A comissão foi publicada pelo edital.","D":"Publicou-se pela comissão o edital.","E":"O edital será publicado pela comissão."}'::jsonb,
   'B', 'Preserva o tempo (pretérito perfeito) e o sentido.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na frase “O processo foi analisado pelo juiz”, o termo “o processo” exerce a função de:',
   '{"A":"Objeto direto","B":"Sujeito paciente","C":"Agente da passiva","D":"Objeto indireto","E":"Adjunto adverbial"}'::jsonb,
   'B', 'Recebe a ação: sujeito paciente.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o SE é índice de indeterminação do sujeito.',
   '{"A":"Vendem-se livros.","B":"Consertam-se computadores.","C":"Precisa-se de documentos.","D":"Publicaram-se os resultados.","E":"Alugam-se salas."}'::jsonb,
   'C', 'Verbo transitivo indireto, sem passiva equivalente.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A frase “Os documentos foram entregues pelo servidor” corresponde, na voz ativa, a:',
   '{"A":"O servidor entregou os documentos.","B":"Os documentos entregaram o servidor.","C":"O servidor foi entregue pelos documentos.","D":"Entregaram-se pelo servidor os documentos.","E":"O servidor entregará os documentos."}'::jsonb,
   'A', 'O agente da passiva vira sujeito e o sujeito paciente vira objeto direto, no mesmo tempo.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que NÃO é possível formar a voz passiva correspondente, na transformação tradicional.',
   '{"A":"A comissão analisou o recurso.","B":"O servidor protocolou o documento.","C":"O candidato resolveu a questão.","D":"O funcionário chegou cedo.","E":"A diretoria publicou o comunicado."}'::jsonb,
   'D', '"Chegar" é intransitivo: não há objeto direto.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em “A decisão foi tomada pela diretoria”, a expressão “pela diretoria” é:',
   '{"A":"Objeto indireto","B":"Sujeito paciente","C":"Agente da passiva","D":"Complemento nominal","E":"Adjunto adverbial de tempo"}'::jsonb,
   'C', 'Indica quem tomou a decisão.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância da passiva sintética está correta.',
   '{"A":"Analisou-se os documentos.","B":"Publicou-se as decisões.","C":"Foram-se divulgado os resultados.","D":"Concederam-se os benefícios.","E":"Entregou-se os processos."}'::jsonb,
   'D', 'O verbo concorda com "os benefícios" (plural).'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'A frase “A comissão analisará os recursos” deve ser transformada corretamente para a passiva como:',
   '{"A":"Os recursos foram analisados pela comissão.","B":"Os recursos são analisados pela comissão.","C":"Os recursos serão analisados pela comissão.","D":"Os recursos seriam analisados pela comissão.","E":"Os recursos haviam sido analisados pela comissão."}'::jsonb,
   'C', 'O futuro do presente é preservado: "serão analisados".'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “Vive-se bem nesta cidade”, o pronome SE exerce função de:',
   '{"A":"Partícula apassivadora","B":"Índice de indeterminação do sujeito","C":"Pronome reflexivo","D":"Parte integrante do verbo","E":"Pronome recíproco"}'::jsonb,
   'B', '"Viver" é intransitivo: sujeito indeterminado, verbo no singular. (Enunciado reescrito em relação ao material original.)'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “O resultado foi divulgado ontem”, a oração está na voz passiva analítica porque:',
   '{"A":"O sujeito pratica a ação.","B":"O verbo está na voz reflexiva.","C":"Há verbo SER seguido de particípio.","D":"O sujeito é indeterminado.","E":"O pronome SE funciona como apassivador."}'::jsonb,
   'C', '"Foi divulgado" é SER + particípio, com sujeito paciente.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome SE integra um verbo pronominal.',
   '{"A":"Vendem-se imóveis.","B":"Precisa-se de servidores.","C":"O candidato se arrependeu.","D":"Publicaram-se os resultados.","E":"Alugam-se salas."}'::jsonb,
   'C', '"Arrepender-se" é verbo pronominal.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Na oração “A comissão concedeu o benefício aos servidores”, o objeto direto é:',
   '{"A":"A comissão","B":"Concedeu","C":"O benefício","D":"Aos servidores","E":"Servidores"}'::jsonb,
   'C', 'Concedeu o quê? O benefício.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'A transformação passiva correta de “A comissão concedeu o benefício aos servidores” é:',
   '{"A":"Os servidores foram concedidos pelo benefício.","B":"O benefício foi concedido aos servidores pela comissão.","C":"A comissão foi concedida aos servidores pelo benefício.","D":"O benefício concedeu a comissão aos servidores.","E":"Concedeu-se aos servidores pela comissão o benefício."}'::jsonb,
   'B', 'O OD vira sujeito paciente e o OI permanece OI.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma análise correta do SE.',
   '{"A":"Em “vendem-se casas”, o SE é índice de indeterminação.","B":"Em “precisa-se de funcionários”, o SE é partícula apassivadora.","C":"Em “os colegas se abraçaram”, o SE indica reciprocidade.","D":"Em “se estudar, passará”, o SE é pronome reflexivo.","E":"Em “ele se arrependeu”, o SE é conjunção integrante."}'::jsonb,
   'C', 'Cada um abraçou o outro. As demais análises estão trocadas.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'A frase “Os requerimentos foram examinados pelos servidores” pode ser reescrita corretamente, na voz ativa, como:',
   '{"A":"Os requerimentos examinaram os servidores.","B":"Os servidores examinaram os requerimentos.","C":"Os servidores foram examinados pelos requerimentos.","D":"Examinou-se os servidores pelos requerimentos.","E":"Os requerimentos eram examinados pelos servidores."}'::jsonb,
   'B', 'O agente passa a sujeito, mantendo o pretérito perfeito.'),

  ((select id from b_x4), 25, 'Língua Portuguesa',
   'A voz ativa correspondente a “O edital foi publicado pela comissão” é:',
   '{"A":"A comissão publicou o edital.","B":"A comissão publica o edital.","C":"A comissão publicará o edital.","D":"O edital publicou a comissão.","E":"Publicou-se o edital pela comissão."}'::jsonb,
   'A', 'Preserva o pretérito perfeito.'),
  ((select id from b_x4), 26, 'Língua Portuguesa',
   'A voz passiva de “A comissão havia publicado o edital” é:',
   '{"A":"O edital foi publicado pela comissão.","B":"O edital havia sido publicado pela comissão.","C":"O edital tinha publicado a comissão.","D":"O edital seria publicado pela comissão.","E":"O edital é publicado pela comissão."}'::jsonb,
   'B', 'Mais-que-perfeito: "havia sido publicado".'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Os servidores se ajudaram mutuamente”, a voz verbal é:',
   '{"A":"Ativa","B":"Passiva sintética","C":"Reflexiva recíproca","D":"Passiva analítica","E":"Indeterminada"}'::jsonb,
   'C', 'Um ajudou o outro: reflexiva com ideia de reciprocidade.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'A passiva analítica equivalente a “Concederam-se os benefícios” é:',
   '{"A":"Os benefícios foram concedidos.","B":"Os benefícios concederam-se.","C":"Concedeu-se os benefícios.","D":"Os benefícios seriam concedidos.","E":"Os benefícios são concedidos."}'::jsonb,
   'A', 'Preserva o pretérito perfeito e a voz passiva.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Necessita-se de salas”, o sujeito é:',
   '{"A":"Salas","B":"Indeterminado, com o verbo no singular","C":"Oculto","D":"Composto","E":"Paciente, com o verbo no plural"}'::jsonb,
   'B', '"Necessitar de" é transitivo indireto: SE é índice de indeterminação.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'A passiva de “A comissão estava publicando o edital” é:',
   '{"A":"O edital estava sendo publicado pela comissão.","B":"O edital foi publicado pela comissão.","C":"O edital estava publicado pela comissão.","D":"O edital era publicando pela comissão.","E":"O edital estaria sendo publicado pela comissão."}'::jsonb,
   'A', '"Estava sendo publicado" preserva o tempo e o aspecto.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Alugam-se salas”, o termo “salas” é:',
   '{"A":"Objeto direto","B":"Sujeito paciente","C":"Objeto indireto","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', 'Equivale a "Salas são alugadas".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Por que “O candidato chegou cedo” não admite a transformação usual em voz passiva?',
   '{"A":"Porque está no pretérito.","B":"Porque o verbo é intransitivo e não há objeto direto.","C":"Porque o sujeito é composto.","D":"Porque o verbo é de ligação.","E":"Porque tem adjunto adverbial."}'::jsonb,
   'B', 'A passiva parte do objeto direto, que não existe aqui.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “O servidor se queixou”, o SE é:',
   '{"A":"Partícula apassivadora","B":"Pronome reflexivo","C":"Parte integrante do verbo pronominal","D":"Índice de indeterminação","E":"Conjunção condicional"}'::jsonb,
   'C', '"Queixar-se" é verbo pronominal.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “O documento foi entregue ao candidato pelo servidor”, a expressão “ao candidato” é:',
   '{"A":"Agente da passiva","B":"Objeto indireto","C":"Sujeito paciente","D":"Objeto direto","E":"Complemento nominal"}'::jsonb,
   'B', 'Entregar algo a alguém: o OI permanece na passiva.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “O resultado foi publicado ontem”, a oração:',
   '{"A":"Não está na voz passiva por não ter agente.","B":"Está na voz passiva, mesmo sem agente expresso.","C":"Está na voz reflexiva.","D":"Tem sujeito indeterminado.","E":"É uma oração sem sujeito."}'::jsonb,
   'B', 'O agente pode ser omitido.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “A criança se penteou”, a voz verbal é:',
   '{"A":"Ativa","B":"Passiva sintética","C":"Reflexiva","D":"Passiva analítica","E":"Recíproca"}'::jsonb,
   'C', 'A criança penteou a si mesma.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
