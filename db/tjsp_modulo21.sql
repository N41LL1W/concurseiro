-- TJSP — Bloco I (Língua Portuguesa) — Módulo 21: colocação pronominal — próclise, mesóclise e ênclise (aprofunda o Módulo 8).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 21 (Módulo 21).
delete from days where track = 'tjsp' and week = 101 and day_number = 21;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 21, 'Colocação pronominal: próclise, mesóclise e ênclise, locuções verbais e construções especiais (aprofundamento)')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Os três tipos de colocação e a próclise com palavras atrativas', 35, $$O QUE A BANCA COBRA
Identificação de próclise, mesóclise e ênclise; palavras que atraem o pronome; colocação em locuções verbais; pronomes em frases negativas e interrogativas; reescrita de frases mantendo a norma-padrão; diferenças entre linguagem coloquial e norma-padrão. Este módulo aprofunda o Módulo 8.

O QUE É COLOCAÇÃO PRONOMINAL
Posição que o pronome oblíquo átono ocupa em relação ao verbo. Pronomes: me (1ª sing.), te (2ª sing.), se, o, a, lhe (3ª sing.), nos (1ª pl.), vos (2ª pl.), se, os, as, lhes (3ª pl.). Três posições: próclise (antes: "Não me avisaram."), ênclise (depois: "Avisaram-me."), mesóclise (no meio: "Avisar-me-ão.").

PRÓCLISE E PALAVRAS ATRATIVAS
Há palavras que atraem o pronome para antes do verbo.
Palavras negativas (não, nunca, jamais, ninguém, nada, nem, de modo algum): "Não me avisaram." "Nunca se esqueça disso." "Ninguém lhe explicou a regra." "Jamais nos disseram a verdade." "Nada me incomoda." Pegadinha: "Não avisaram-me sobre a decisão." é inadequada; o correto é "Não me avisaram sobre a decisão."
Pronomes relativos (que, quem, cujo, onde, o qual, a qual, os quais, as quais): "O documento que me entregaram estava incompleto." "A pessoa que se apresentou foi identificada." "O candidato a quem me referi foi aprovado." "A norma à qual nos submetemos foi atualizada."
Pronomes indefinidos: "Alguém me chamou." "Todos se apresentaram." "Muitos nos procuraram." "Poucos lhe deram atenção." "Tudo se resolveu."
Pronomes demonstrativos: "Isso me preocupa." "Aquilo nos surpreendeu." "Este é o documento que lhe entregaram."
Advérbios sem pausa: "Aqui se trabalha muito." "Sempre me lembro daquele episódio." "Talvez nos chamem amanhã." "Hoje me sinto preparado." "Ainda lhe falta experiência." Com pausa, a atração pode deixar de ocorrer: "Aqui se trabalha muito." × "Aqui, trabalha-se muito."
Conjunções subordinativas: "Quando me chamaram, compareci." "Embora se esforçasse, não conseguiu." "Se lhe entregarem o documento, avise-me." "Conforme nos informaram, haverá alteração." "Porque se atrasou, perdeu a audiência." Também: caso ("Caso me procurem..."), enquanto ("Enquanto se preparava...").
Frases interrogativas: "Quem te informou?" "Quando me entregarão o resultado?" "Por que se atrasaram?" "Como lhe explicaram o procedimento?" Frases exclamativas e optativas: "Quanto me alegra essa notícia!" "Deus o proteja!" "Bons ventos nos acompanhem!"$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Ênclise e mesóclise', 25, $$ÊNCLISE
Pronome depois do verbo, ligado por hífen: "Entregaram-me o documento." "Apresentou-se ao concurso." "Informaram-nos sobre a decisão." "Encaminhe-lhe o processo."
Quando usar: na norma-padrão tradicional, quando não há palavra atrativa e o verbo inicia a oração: "Entregaram-me o resultado." "Informaram-lhe a decisão." "Apresentou-se ao diretor." "Comunicaram-nos a alteração." Na norma tradicional, não se inicia oração com pronome oblíquo átono: evite "Me entregaram o documento."; prefira "Entregaram-me o documento." Na fala, iniciar com "me" é comum, mas em prova que exige a colocação tradicional pode ser considerado inadequado.
Depois de pausa: "Aqui, trabalha-se com responsabilidade." "Naquela ocasião, apresentou-se ao juiz." "Ontem, comunicaram-nos a decisão."
Imperativo afirmativo: "Entregue-me o documento." "Apresente-se ao responsável." "Informe-nos sobre o ocorrido." "Encaminhe-lhe o processo." Imperativo negativo exige próclise: "Não me entregue o documento." "Não se atrase." "Não me interrompa." "Não lhe entregue o documento."

MESÓCLISE
Pronome no interior do verbo, com verbo no futuro do presente ou no futuro do pretérito do indicativo, sem palavra atrativa. Futuro do presente: "Entregar-lhe-ei o documento." "Informar-me-ão sobre a decisão." "Comunicar-nos-ão o resultado." Futuro do pretérito: "Entregar-lhe-ia o documento." "Informar-me-iam sobre a decisão." "Comunicar-nos-iam a alteração."
Havendo palavra atrativa, usa-se a próclise: "Entregar-lhe-ei o documento." × "Não lhe entregarei o documento."; "Informar-me-iam sobre o resultado." × "Nunca me informariam sobre o resultado." A presença de palavra atrativa impede a mesóclise na norma tradicional.
Sujeito antes do verbo, sem palavra atrativa: a próclise ao futuro ("O servidor nos comunicará a decisão.") também é admitida, ao lado da mesóclise ("O servidor comunicar-nos-á a decisão.").$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Locuções verbais, formas lo/la/no/na, construções especiais, erros frequentes e reescrita', 35, $$LOCUÇÕES VERBAIS
União de dois ou mais verbos que funcionam como unidade: está estudando, vai trabalhar, pode entregar, deve apresentar, tinha informado.
Auxiliar + infinitivo, sem atrativa: o pronome pode ir junto ao infinitivo, com hífen ("O servidor vai apresentar-se."), ou antes do auxiliar ("O servidor se vai apresentar."); "O servidor vai se apresentar." é a forma mais usual na fala, aceita em contextos menos rígidos. Com palavra atrativa: "Não se deve atrasar." (mais segura) ou "Não deve atrasar-se."
Auxiliar + gerúndio: "Está se preparando." / "Está preparando-se." Com atrativa: "Não se está preparando adequadamente."
Auxiliar + particípio: o pronome nunca vai depois do particípio. "O documento havia se perdido." / "O documento se havia perdido." (errado: "havia perdido-se").

QUADRO DE PALAVRAS ATRATIVAS
Não ("Não me avisaram."), nunca ("Nunca se esqueça."), ninguém ("Ninguém lhe contou."), que ("O documento que me entregaram..."), quem ("Quem te chamou?"), quando ("Quando me procuraram..."), se ("Se me chamarem..."), embora ("Embora se esforçasse..."), talvez ("Talvez nos procurem."), sempre ("Sempre me lembro."), tudo ("Tudo se resolveu."), alguém ("Alguém me procurou."). Memorize: palavras negativas, pronomes relativos, indefinidos, conjunções subordinativas e advérbios sem pausa.

FORMAS DO PRONOME: LO, LA, NO, NA
Verbos terminados em R, S ou Z: o, a, os, as viram lo, la, los, las, e a consoante final cai: entregar + o = entregá-lo; fazer + a = fazê-la; encontrar + os = encontrá-los; refazer + as = refazê-las; amar + o = amá-lo. "Vou entregar o documento." → "Vou entregá-lo." "Preciso fazer a atividade." → "Preciso fazê-la." "O servidor vai encontrar os processos." → "Vai encontrá-los."
Verbos terminados em som nasal: no, na, nos, nas: entregaram + o = entregaram-no; põem + a = põem-na; encontraram + os = encontraram-nos.
Mesóclise com o/a/os/as: entregarei + o = entregá-lo-ei; farei + a = fá-la-ei; comunicaremos + a = comunicá-la-emos. "Entregá-lo-ei amanhã." "Comunicá-la-emos posteriormente."

CONSTRUÇÕES ESPECIAIS
Infinitivo pessoal: "Para me preparar, preciso estudar." / "Para preparar-me, preciso estudar." Preposição, por si só, não torna a próclise obrigatória: "Antes de me apresentar, revisei o conteúdo." "Sem se identificar, não poderá entrar." Orações coordenadas: depende da palavra atrativa de cada oração — "Estudou muito e se preparou para a prova." "Estudou muito, mas não se preparou adequadamente."

ERROS FREQUENTES
"Não avisaram-me." → "Não me avisaram." "Me entregaram o processo." → "Entregaram-me o processo." "Nunca disseram-me isso." → "Nunca me disseram isso." "Entregarão-me o documento." → "Entregar-me-ão o documento." "Não entregar-me-ão o documento." → "Não me entregarão o documento." "O documento havia perdido-se." → "havia se perdido." "Não pode-se atrasar." → "Não se pode atrasar."

COMO A BANCA COBRA
Reescrita com pronome. "O servidor não entregou o documento ao responsável." → "O servidor não o entregou ao responsável." (o pronome fica antes do verbo, atraído por "não"). "O funcionário entregará o documento amanhã." → "O funcionário entregá-lo-á amanhã." (futuro do presente, sem atrativa: mesóclise possível).

RESUMO
Palavra negativa, relativo, indefinido, conjunção subordinativa e advérbio sem pausa: próclise. Início de oração sem atrativo e imperativo afirmativo: ênclise. Futuro do presente ou do pretérito sem atrativo: mesóclise. Depois de particípio: não colocar o pronome. Dica: antes de escolher a alternativa, procure primeiro as palavras atrativas (não, nunca, que, quando, alguém...).$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Colocação pronominal', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Formas lo/la, mesóclise, locuções verbais e reescrita.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: lo/la/no/na, mesóclise com o, interrogativa, optativa, pausa, infinitivo, gerúndio, conjunção e coordenadas.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'revisao', 'Ajustes, plano de revisão e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
Seção das formas do pronome: "farei + a" ficou "fá-la-ei" (e não "fazê-la-ei"); o trecho confuso "entregar-lho" foi removido, e a forma correta é "entregá-lo-ei". Questão 20: o enunciado original usava "ignorar as regras", cujo verbo com SE precisaria concordar com o plural; foi reescrito no singular ("a regra") para a questão testar só a colocação. Os erros entram automaticamente no caderno de erros do app.

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: memorize as palavras atrativas e faça exemplos de próclise. Dia 2: estude os casos de ênclise e mesóclise. Dia 3: revise locuções verbais e as formas lo/la/no/na. Dia 4: resolva questões de colocação pronominal. Dia 5: refaça as erradas e revise o quadro-resumo.

PRÓXIMO MÓDULO
Módulo 22 — preposições, conjunções e interjeições: classificação, emprego, conectivos e relações de sentido (de acordo com o planejamento de Português do painel, que agora vai até o módulo 59).
Marque este bloco como concluído para fechar o Módulo 21.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta segundo a norma-padrão tradicional.',
   '{"A":"Não avisaram-me sobre a reunião.","B":"Nunca disseram-me a verdade.","C":"Não me comunicaram a decisão.","D":"Jamais entregaram-me os documentos.","E":"Não apresentaram-se ao responsável."}'::jsonb,
   'C', 'Palavras negativas (não, nunca, jamais) atraem o pronome: próclise.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um caso de mesóclise.',
   '{"A":"Não me entregaram o documento.","B":"Entregaram-me o documento.","C":"Entregar-me-ão o documento.","D":"Quem me entregou o documento?","E":"Sempre me avisam sobre as mudanças."}'::jsonb,
   'C', 'O pronome está no interior do verbo no futuro do presente.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A alternativa em que a próclise é exigida pela presença de palavra atrativa é:',
   '{"A":"Entregaram-me o documento.","B":"Apresentou-se ao diretor.","C":"Não se esqueça do prazo.","D":"Informaram-nos sobre a decisão.","E":"Comunicaram-lhe o resultado."}'::jsonb,
   'C', 'O "não" atrai o pronome. As demais iniciam a oração com o verbo, sem atrativo: ênclise.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Me informaram o resultado ontem.","B":"Informaram-me o resultado ontem.","C":"Informaram o resultado-me ontem.","D":"Informaram o resultado me ontem.","E":"Informaram-me ontem o resultado, não."}'::jsonb,
   'B', 'Oração iniciada pelo verbo, sem atrativo: ênclise.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em qual alternativa o pronome foi atraído por um pronome relativo?',
   '{"A":"Sempre me lembro disso.","B":"O documento que me entregaram está incompleto.","C":"Ninguém me procurou.","D":"Não me avisaram.","E":"Talvez me chamem."}'::jsonb,
   'B', 'O "que" retoma "documento": pronome relativo. A: advérbio; C: indefinido; D: negação; E: advérbio de dúvida.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Entregarão-me o resultado amanhã.","B":"Entregar-me-ão o resultado amanhã.","C":"Me entregarão o resultado amanhã.","D":"Entregarão o resultado-me amanhã.","E":"Entregarão o resultado me amanhã."}'::jsonb,
   'B', 'Futuro do presente sem atrativo: mesóclise. A ênclise ao futuro (A) e iniciar com "me" (C) são inadequadas.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'A alternativa que apresenta colocação pronominal adequada ao imperativo negativo é:',
   '{"A":"Apresente-se amanhã.","B":"Não apresente-se amanhã.","C":"Não se apresente amanhã.","D":"Apresenta-se amanhã.","E":"Se apresente amanhã."}'::jsonb,
   'C', 'O imperativo negativo tem palavra atrativa ("não"): próclise.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal em locução verbal.',
   '{"A":"O documento havia perdido-se.","B":"O documento havia se perdido.","C":"O documento havia perdido o-se.","D":"O documento se havia perdido-se.","E":"O documento havia-se perdido-se."}'::jsonb,
   'B', 'Com particípio, o pronome nunca vai depois dele: "havia se perdido".'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a frase em que o advérbio favorece a próclise.',
   '{"A":"Aqui, trabalha-se muito.","B":"Aqui se trabalha muito.","C":"Trabalha-se aqui muito.","D":"Trabalha muito-se aqui.","E":"Trabalha-se muito aqui, sempre."}'::jsonb,
   'B', 'Advérbio sem pausa antes do verbo: próclise. Em A, a vírgula separa o advérbio e permite a ênclise.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está inadequada.',
   '{"A":"Ninguém me explicou a regra.","B":"Quando me chamaram, compareci.","C":"O candidato apresentou-se ao fiscal.","D":"Não pode-se ignorar o edital.","E":"Entregaram-lhe o documento."}'::jsonb,
   'D', 'Com "não", a próclise é exigida: "Não se pode ignorar o edital."'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'A forma correta de substituir “entregar o documento” por pronome é:',
   '{"A":"Entregar-o.","B":"Entregá-lo.","C":"Entregar-lo.","D":"Entregá-o.","E":"Entregando-o-lo."}'::jsonb,
   'B', 'Verbo terminado em R: o R cai e o pronome vira "lo": "entregá-lo".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Quem informou-lhe a decisão?","B":"Quem lhe informou a decisão?","C":"Quem informou a decisão-lhe?","D":"Quem informou lhe a decisão?","E":"Quem se informou-lhe a decisão?"}'::jsonb,
   'B', 'O pronome interrogativo "quem" atrai o pronome: próclise.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A alternativa em que o pronome foi atraído por uma conjunção subordinativa é:',
   '{"A":"Entregaram-me o processo.","B":"Embora se esforçasse, não conseguiu.","C":"Apresentou-se ao juiz.","D":"Comunicaram-nos a decisão.","E":"Informaram-lhe o horário."}'::jsonb,
   'B', '"Embora" (concessiva) atrai o pronome.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta colocação pronominal correta.',
   '{"A":"Jamais dir-lhe-ei a verdade.","B":"Jamais lhe direi a verdade.","C":"Jamais direi-lhe a verdade.","D":"Jamais direi a verdade-lhe.","E":"Jamais lhe direi-lhe a verdade."}'::jsonb,
   'B', '"Jamais" é palavra atrativa: próclise (e não mesóclise).'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Em qual alternativa ocorre ênclise?',
   '{"A":"Não me avisaram.","B":"Quem te procurou?","C":"Entregaram-nos os documentos.","D":"Talvez se apresente.","E":"Nunca lhe disseram isso."}'::jsonb,
   'C', 'O pronome vem depois do verbo e ligado por hífen: "Entregaram-nos". As demais têm próclise.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao pronome em relação ao infinitivo em “Para ___ , preciso estudar” (preparar + me).',
   '{"A":"Para preparar-me, preciso estudar.","B":"Para me preparar, preciso estudar.","C":"Ambas as construções são admitidas.","D":"Para preparar me, preciso estudar.","E":"Para me-preparar, preciso estudar."}'::jsonb,
   'C', 'Com infinitivo, tanto "para preparar-me" quanto "para me preparar" são admitidas.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta colocação pronominal inadequada.',
   '{"A":"Não se deve descumprir o prazo.","B":"O servidor vai apresentar-se amanhã.","C":"O servidor vai se apresentar amanhã.","D":"O documento havia se extraviado.","E":"O servidor havia extraviado-se."}'::jsonb,
   'E', 'O pronome não pode vir depois do particípio ("extraviado-se").'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a próclise ocorre por causa de um pronome indefinido.',
   '{"A":"Sempre me procuram.","B":"Alguém me chamou.","C":"Quando me chamaram, compareci.","D":"Não me avisaram.","E":"O documento que me entregaram sumiu."}'::jsonb,
   'B', '"Alguém" é pronome indefinido. A: advérbio; C: conjunção; D: negação; E: pronome relativo.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa correta segundo a norma-padrão tradicional.',
   '{"A":"O servidor comunicar-nos-á a decisão.","B":"O servidor nos comunicará a decisão.","C":"As duas construções (A e B) podem ser corretas.","D":"O servidor comunicará-nos a decisão.","E":"O servidor comunicará a decisão-nos."}'::jsonb,
   'C', 'Sem atrativo, a mesóclise é a forma tradicional; com o sujeito antes do verbo, a próclise ao futuro também é admitida. A ênclise ao futuro (D) é inadequada.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa inteiramente correta quanto à colocação pronominal.',
   '{"A":"Não se deve ignorar a regra, e os candidatos devem respeitá-la.","B":"Não deve-se ignorar a regra, e os candidatos devem respeitá-la.","C":"Não se deve ignorar a regra, e os candidatos devem a respeitar.","D":"Não deve ignorar-se a regra, e os candidatos devem respeitar-la.","E":"Não se deve ignorar a regra, e os candidatos devem respeitá-la-se."}'::jsonb,
   'A', '"Não se deve" (próclise atraída por "não") e "respeitá-la" (ênclise ao infinitivo, com forma "la"). As demais têm ênclise ao auxiliar após "não", "a respeitar" ou formas inexistentes. (Alternativas reescritas em relação ao material original.)'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Substituindo “a atividade” por pronome em “Vou entregar a atividade.”, obtém-se:',
   '{"A":"Vou entregar-la.","B":"Vou entregá-la.","C":"Vou entregar-a.","D":"Vou entregá-a.","E":"Vou entregarla."}'::jsonb,
   'B', 'Verbo terminado em R: "entregá-la".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Entregaram o documento.”, a substituição de “o documento” por pronome resulta em:',
   '{"A":"Entregaram-o.","B":"Entregaram-lo.","C":"Entregaram-no.","D":"Entregaram-lho.","E":"Entregaram-na."}'::jsonb,
   'C', 'Verbo terminado em som nasal: o pronome vira "no".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Reescrevendo “O funcionário entregará o documento amanhã.” com mesóclise e pronome no lugar de “o documento”, temos:',
   '{"A":"O funcionário entregar-o-á amanhã.","B":"O funcionário entregá-lo-á amanhã.","C":"O funcionário entregará-o amanhã.","D":"O funcionário o-entregará amanhã.","E":"O funcionário entregar-lo-á amanhã."}'::jsonb,
   'B', 'Mesóclise com pronome "o": entregar + o + á = "entregá-lo-á".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Como explicaram-lhe o procedimento?","B":"Como lhe explicaram o procedimento?","C":"Como explicaram o procedimento-lhe?","D":"Como explicaram lhe o procedimento?","E":"Como lhe explicaram-lhe o procedimento?"}'::jsonb,
   'B', 'O interrogativo "como" atrai o pronome: próclise.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à frase optativa.',
   '{"A":"Deus proteja-o!","B":"Deus o proteja!","C":"Deus proteja o!","D":"Deus protejá-o!","E":"Deus proteja-lo!"}'::jsonb,
   'B', 'Frases optativas (desejo) favorecem a próclise.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que a ênclise é admitida em razão da vírgula após o advérbio.',
   '{"A":"Ontem, comunicaram-nos a decisão.","B":"Nunca comunicaram-nos a decisão.","C":"Não comunicaram-nos a decisão.","D":"Quando comunicaram-nos a decisão.","E":"Alguém comunicaram-nos a decisão."}'::jsonb,
   'A', 'A pausa afasta a atração do advérbio. Nas demais, há palavra atrativa sem pausa.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome está corretamente posicionado com infinitivo precedido de “não”.',
   '{"A":"Para não me atrasar, saí cedo.","B":"Para não atrasar me, saí cedo.","C":"Para me atrasar não, saí cedo.","D":"Para não-me atrasar, saí cedo.","E":"Para atrasar-não-me, saí cedo."}'::jsonb,
   'A', 'Com infinitivo, a próclise ao verbo principal é admitida ("para não me atrasar").'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Está preparando se.","B":"Está se preparando.","C":"Está preparado-se.","D":"Está preparando-se-lo.","E":"Se está preparando-se."}'::jsonb,
   'B', 'Auxiliar + gerúndio: o pronome pode ficar antes do gerúndio ("está se preparando") ou depois, ligado por hífen.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa corretamente escrita.',
   '{"A":"Porque atrasou-se, perdeu a audiência.","B":"Porque se atrasou, perdeu a audiência.","C":"Porque atrasou se, perdeu a audiência.","D":"Porque, atrasou-se, perdeu a audiência.","E":"Porque atrasou-se-, perdeu a audiência."}'::jsonb,
   'B', 'A conjunção subordinativa "porque" atrai o pronome: próclise.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Estudou muito, mas não preparou-se adequadamente.","B":"Estudou muito, mas não se preparou adequadamente.","C":"Estudou muito, mas preparou se não adequadamente.","D":"Estudou muito, mas não preparou se adequadamente.","E":"Estudou muito, mas não preparou-se-lhe adequadamente."}'::jsonb,
   'B', 'O "não" da segunda oração atrai o pronome: próclise.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Em tratando-se do assunto, a atenção é essencial.","B":"Em se tratando do assunto, a atenção é essencial.","C":"Em tratando se do assunto, a atenção é essencial.","D":"Em se tratando-se do assunto, a atenção é essencial.","E":"Tratando-se em do assunto, a atenção é essencial."}'::jsonb,
   'B', '"Em + gerúndio" exige próclise: "em se tratando".'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Sem se identificar, não poderá entrar.","B":"Sem identificar se, não poderá entrar.","C":"Sem -se identificar, não poderá entrar.","D":"Sem identificar-o-se, não poderá entrar.","E":"Se sem identificar, não poderá entrar."}'::jsonb,
   'A', 'A preposição "sem" não obriga a próclise, mas "sem se identificar" é construção correta.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
