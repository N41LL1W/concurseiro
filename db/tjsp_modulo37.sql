-- TJSP — Bloco I (Língua Portuguesa) — Módulo 37: discurso direto, indireto e indireto livre — transformação, correlação verbal e alteração de pronomes, tempos e advérbios.
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 37 (Módulo 37).
delete from days where track = 'tjsp' and week = 101 and day_number = 37;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 37, 'Discurso direto, indireto e indireto livre: transformação, correlação verbal e alterações de pronomes e advérbios')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Discurso: conceito, direto e indireto', 25, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra a identificação dos tipos de discurso e a reescrita de frases com preservação do sentido.

O QUE É DISCURSO
A maneira como a fala, o pensamento ou a declaração de alguém aparece no texto. Direto: o narrador reproduz as palavras da personagem. Indireto: o narrador conta, com palavras próprias, o que a personagem disse. Indireto livre: a fala ou o pensamento da personagem se mistura à narração, sem introdução explícita. "Maria afirmou: “Estou cansada.”" (direto) / "Maria afirmou que estava cansada." (indireto) / "Maria estava cansada. Como aquele dia tinha sido longo!" (indireto livre: a exclamação revela a perspectiva da personagem).

DISCURSO DIRETO
Reproduz diretamente as palavras. Marcas: dois-pontos, travessão, aspas, verbos de elocução (dizer, afirmar, perguntar, responder, declarar). "— Não conseguirei comparecer à reunião — afirmou o servidor." "O servidor afirmou: “Não conseguirei comparecer à reunião.”" "— Você terminou o relatório? — perguntou a chefe." Características: mantém a 1ª ou a 2ª pessoa da fala original; tempos verbais do momento da fala; advérbios de tempo e lugar da perspectiva da personagem; pontuação que separa a fala da narração. Não confunda discurso direto com indireto só pela presença de verbo como "afirmou" ou "perguntou": importa como a fala é apresentada.

DISCURSO INDIRETO
O narrador relata o conteúdo da fala, sem necessariamente reproduzir as palavras exatas. "João disse: “Estou preocupado com o resultado.”" → "João disse que estava preocupado com o resultado." (mudou: "estou" → "estava"; 1ª → 3ª pessoa; sem aspas; conjunção integrante "que"). Estrutura comum: verbo de elocução + conjunção integrante + conteúdo. "Ela afirmou que precisava estudar." "O candidato declarou que conhecia o regulamento." "O servidor explicou que havia concluído o trabalho." "O diretor informou que a reunião começaria mais tarde." Perguntas de resposta sim/não usam "se": "Você terminou o serviço?" → "Ele perguntou se eu havia terminado o serviço."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Tempos verbais, pronomes e advérbios na transformação', 35, $$TEMPOS VERBAIS
Com verbo introdutor no passado, os tempos da fala original costumam se deslocar. Presente do indicativo → pretérito imperfeito ("Estou estudando." → "Disse que estava estudando."). Pretérito perfeito → mais-que-perfeito (composto ou simples) ("Concluí o trabalho." → "Disse que havia concluído o trabalho."). Pretérito imperfeito → geralmente permanece ("Eu estudava." → "Disse que estudava."). Futuro do presente → futuro do pretérito ("Farei a prova." → "Disse que faria a prova."). Futuro do pretérito → geralmente permanece ("Eu faria isso." → "Disse que faria aquilo."). Presente do subjuntivo → imperfeito do subjuntivo, conforme o contexto ("Espero que ele venha." → "Disse que esperava que ele viesse.").
Exemplos: "Ana disse: “Eu trabalho no fórum.”" → "Ana disse que trabalhava no fórum." "Pedro afirmou: “Terminei o relatório.”" → "Pedro afirmou que havia terminado o relatório." "O candidato afirmou: “Estudarei todos os dias.”" → "O candidato afirmou que estudaria todos os dias." "Ela disse: “Espero que você consiga a aprovação.”" → "Ela disse que esperava que eu conseguisse a aprovação."
A transformação não é mecânica: se o conteúdo continua verdadeiro ou atual, o tempo pode ser mantido. "O professor afirmou: “A água ferve a 100 °C ao nível do mar.”" → "O professor afirmou que a água ferve a 100 °C ao nível do mar." "O servidor informou que o atendimento funciona até as 18 horas." A banca pode apresentar uma transformação que altera desnecessariamente a relação temporal: preserve o contexto.

PRONOMES PESSOAIS E POSSESSIVOS
Mudam conforme a perspectiva: eu → ele/ela; nós → eles/elas; meu/minha → seu/sua, dele/dela; nosso/nossa → deles/delas; você → eu, ele, ela ou outra forma, conforme o contexto. "Mariana disse: “Eu entregarei meu documento.”" → "Mariana disse que ela entregaria seu documento." (ou, com clareza: "...entregaria o documento dela."). Cuidado com "seu": "Carlos disse a Pedro: “Seu relatório está correto.”" → "Carlos disse a Pedro que o relatório dele estava correto." pode ser ambíguo; explicite: "o relatório de Pedro". A clareza importa, mas sem mudar o sentido.

ADVÉRBIOS DE TEMPO E LUGAR
Aqui → ali/lá. Agora → naquele momento/então. Hoje → naquele dia. Ontem → no dia anterior. Amanhã → no dia seguinte. Esta semana → naquela semana. Na semana passada → na semana anterior. Na próxima semana → na semana seguinte. Este lugar → aquele lugar. Neste momento → naquele momento. "O servidor afirmou: “Hoje trabalharei aqui.”" → "O servidor afirmou que naquele dia trabalharia ali." "Ela disse: “Amanhã entregarei os documentos.”" → "Ela disse que no dia seguinte entregaria os documentos." Não há obrigação absoluta de trocar "aqui" por "ali" ou "hoje" por "naquele dia": se o narrador está no mesmo lugar ou a referência temporal continua válida, a expressão pode ser mantida. O importante é preservar a referência de tempo e espaço.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Perguntas, ordens e pedidos, exclamações', 30, $$PERGUNTAS
Sim ou não: usa-se "se". "O diretor perguntou: “Você terminou o relatório?”" → "O diretor perguntou se eu havia terminado o relatório." "A professora perguntou: “Todos compreenderam a explicação?”" → "A professora perguntou se todos haviam compreendido a explicação."
Com interrogativos (quem, onde, quando, como, por quê, quanto): normalmente se mantêm. "Onde você mora?" → "Perguntou onde eu morava." "Quando chegará?" → "Perguntou quando ele chegaria." "Por que faltou?" → "Perguntou por que eu havia faltado." "Como resolveu o problema?" → "Perguntou como eu havia resolvido o problema." "Quem entregou o documento?" → "Perguntou quem havia entregado o documento." No indireto não há ponto de interrogação ao final: "Ela perguntou se eu conhecia o regulamento." (afirmação sobre o ato de perguntar).

ORDENS, PEDIDOS E RECOMENDAÇÕES
O imperativo costuma ser substituído por oração com verbo no subjuntivo. "O juiz determinou: “Apresente os documentos.”" → "O juiz determinou que apresentasse os documentos." "Maria pediu: “Aguarde um instante.”" → "Maria pediu que aguardassem um instante." "O chefe ordenou: “Não saiam da sala.”" → "O chefe ordenou que não saíssem da sala." "O professor recomendou: “Revisem a matéria.”" → "O professor recomendou que revisassem a matéria." Imperativo → indireto: "Estude!" → "Pediu que estudasse." "Não falem!" → "Ordenou que não falassem." "Aguarde!" → "Solicitou que aguardasse." "Façam!" → "Determinou que fizessem." Pegadinha: transformação com indicativo no lugar do subjuntivo compromete a correção.

EXCLAMAÇÕES E MANIFESTAÇÕES EMOCIONAIS
Alegria, surpresa, medo, indignação, espanto, admiração: o narrador costuma usar verbos que identificam a emoção. "Ela exclamou: “Que notícia maravilhosa!”" → "Ela exclamou que aquela era uma notícia maravilhosa." "O servidor disse: “Que absurdo!”" → "O servidor demonstrou indignação diante daquela situação." (paráfrase: preserva a ideia geral, não todos os elementos expressivos). Em reescrita, a banca pode cobrar a preservação da intensidade ou da avaliação.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Indireto livre, verbos de elocução, pontuação e método', 35, $$DISCURSO INDIRETO LIVRE
Mistura a voz do narrador com a perspectiva da personagem; não exige verbo introdutor nem conjunção "que"/"se". Direto: "João pensou: “Será que conseguirei passar na prova?”" Indireto: "João pensou se conseguiria passar na prova." Indireto livre: "João estava preocupado. Será que conseguiria passar na prova?" (a pergunta é integrada à narração, mas expressa o pensamento de João). Características: sem verbo introdutor explícito; sem conjunção integrante; mistura voz narrativa e perspectiva; preserva marcas de emoção, dúvida e subjetividade; comum em textos literários e narrativos. Exemplo: "Maria caminhava em direção ao fórum. Estava atrasada novamente! Por que não havia saído mais cedo?" (a última frase traz a perspectiva de Maria). Comparação: "Maria pensou: “Estou atrasada!”" (direto); "Maria pensou que estava atrasada." (indireto); "Maria estava atrasada. Como aquilo era irritante!" (indireto livre).

VERBOS DE ELOCUÇÃO E EFEITOS DE SENTIDO
Disse (neutro); afirmou (assertivo); declarou (formal); questionou (pergunta ou contestação); indagou (pergunta); ordenou (imposição); solicitou (pedido formal); pediu (pedido); admitiu (reconhecimento de algo); confessou (revelação, em geral pessoal); alegou (justificativa ou argumento); negou (rejeição); retrucou (resposta em tom de contestação); exclamou (manifestação expressiva). "O servidor disse que não havia recebido o documento." (neutro) / "...alegou que..." (apresenta justificativa) / "...admitiu que..." (reconhecimento do fato). Substituir um verbo por outro pode alterar a intenção ou a avaliação transmitida.

PONTUAÇÃO
Direto: dois-pontos e travessão ou aspas ("O diretor afirmou: — A reunião começará às 14 horas." / "O diretor afirmou: “A reunião começará às 14 horas.”"). Indireto: fala integrada ao período, sem travessão ou aspas ("O diretor afirmou que a reunião começaria às 14 horas."). Direto × indireto: “Estou preparado.” → Disse que estava preparado.; “Você estudou?” → Perguntou se eu havia estudado.; “Saia imediatamente!” → Ordenou que saísse imediatamente.; “Que surpresa!” → Exclamou que era uma surpresa.

MÉTODO
1) Quem fala? 2) A quem se dirige? 3) Tempo do verbo introdutor. 4) Ajuste pronomes pessoais e possessivos. 5) Ajuste advérbios de tempo e lugar. 6) A frase é afirmativa, interrogativa, imperativa ou exclamativa? 7) Conjunção adequada ("que", "se"). 8) Confira se o sentido original foi preservado. Exemplo: "O candidato afirmou: “Eu entregarei meus documentos amanhã.”" → "O candidato afirmou que entregaria seus documentos no dia seguinte." (preserva a relação temporal e ajusta pronomes e advérbio); "...que entregou seus documentos no dia anterior" e "...que entregará seus documentos ontem" estão erradas.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Transformações básicas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Perguntas, ordens, tempos mantidos, verbos de elocução e pontuação.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Proibição em indireto, indireto livre, nuance de verbos, mudança de local e identificação do indireto livre.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: tempos, advérbios, perguntas, ordens, exclamação, indireto livre e pontuação.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Diferencio os três tipos de discurso; transformo discurso direto em indireto; ajusto tempos verbais, pronomes e advérbios de tempo e lugar; transformo perguntas, ordens e pedidos; reconheço o discurso indireto livre; preservo o sentido original da declaração. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 38 — coesão textual: referenciação, substituição, repetição, elipse, anáfora, catáfora e conectivos.
Marque este bloco como concluído para fechar o Módulo 37.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta corretamente a transformação para o discurso indireto: Pedro afirmou: “Estou preparado para a prova.”',
   '{"A":"Pedro afirmou que está preparado para a prova.","B":"Pedro afirmou que estava preparado para a prova.","C":"Pedro afirmou que estivera preparado para a prova.","D":"Pedro afirmou que estaria preparado para a prova.","E":"Pedro afirmou que tinha preparado para a prova."}'::jsonb,
   'B', 'Presente → pretérito imperfeito.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A frase “Ana disse: ‘Entregarei o relatório amanhã.’” está corretamente transformada em:',
   '{"A":"Ana disse que entregava o relatório ontem.","B":"Ana disse que entregaria o relatório no dia seguinte.","C":"Ana disse que entregará o relatório no dia anterior.","D":"Ana disse que entregou o relatório amanhã.","E":"Ana disse que entregaria o relatório ontem."}'::jsonb,
   'B', 'Futuro do presente → futuro do pretérito; "amanhã" → "no dia seguinte".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “O diretor perguntou: ‘Você concluiu o serviço?’”, a forma indireta adequada é:',
   '{"A":"O diretor perguntou que eu concluí o serviço.","B":"O diretor perguntou se eu havia concluído o serviço.","C":"O diretor perguntou que havia concluído o serviço.","D":"O diretor perguntou para eu concluía o serviço.","E":"O diretor perguntou caso eu concluí o serviço."}'::jsonb,
   'B', 'Pergunta de sim ou não: "se"; pretérito perfeito → mais-que-perfeito.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a transformação adequada: “Onde você trabalha?”, perguntou o entrevistador.',
   '{"A":"O entrevistador perguntou se eu trabalhava onde.","B":"O entrevistador perguntou onde eu trabalhava.","C":"O entrevistador perguntou que lugar eu trabalhava.","D":"O entrevistador perguntou onde trabalharei.","E":"O entrevistador perguntou onde trabalho ontem."}'::jsonb,
   'B', 'O interrogativo é mantido e o presente passa ao imperfeito.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'A frase “O chefe ordenou: ‘Não deixem os documentos sobre a mesa.’” pode ser reescrita corretamente como:',
   '{"A":"O chefe ordenou que não deixassem os documentos sobre a mesa.","B":"O chefe ordenou que não deixam os documentos sobre a mesa.","C":"O chefe ordenou para que não deixaram os documentos sobre a mesa.","D":"O chefe ordenou que não deixariam os documentos sobre a mesa.","E":"O chefe ordenou que não deixarão os documentos sobre a mesa."}'::jsonb,
   'A', 'O imperativo passa para o subjuntivo (imperfeito).'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta discurso indireto livre.',
   '{"A":"João afirmou: “Não voltarei.”","B":"João afirmou que não voltaria.","C":"João não voltaria, afirmou João.","D":"João caminhava depressa. Não podia perder o ônibus!","E":"João perguntou se perderia o ônibus."}'::jsonb,
   'D', 'A exclamação traz o pensamento da personagem integrado à narração, sem verbo introdutor.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “A professora disse: ‘Espero que vocês compreendam a matéria.’”, a transformação mais adequada é:',
   '{"A":"A professora disse que esperava que nós compreendêssemos a matéria.","B":"A professora disse que espera que vocês compreenderam a matéria.","C":"A professora disse que esperou que nós compreenderemos a matéria.","D":"A professora disse que esperava que nós compreendemos a matéria.","E":"A professora disse que esperaria que nós compreenderemos a matéria."}'::jsonb,
   'A', 'Presente → imperfeito; presente do subjuntivo → imperfeito do subjuntivo; "vocês" → "nós".'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que a transformação preserva a relação temporal: “Ontem, concluí a análise”, afirmou o servidor.',
   '{"A":"O servidor afirmou que, no dia anterior, havia concluído a análise.","B":"O servidor afirmou que, no dia seguinte, concluiria a análise.","C":"O servidor afirmou que, naquele dia, concluirá a análise.","D":"O servidor afirmou que, no dia anterior, concluirá a análise.","E":"O servidor afirmou que, amanhã, havia concluído a análise."}'::jsonb,
   'A', 'Ontem → no dia anterior; pretérito perfeito → mais-que-perfeito.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'A transformação correta de “Maria disse: ‘Este documento é meu.’” é:',
   '{"A":"Maria disse que aquele documento era dela.","B":"Maria disse que este documento é meu.","C":"Maria disse que aquele documento será meu.","D":"Maria disse que esse documento foi seu ontem.","E":"Maria disse que aquele documento seria dele."}'::jsonb,
   'A', 'Este → aquele; é → era; meu → dela.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo introdutor acrescenta ideia de reconhecimento de um fato.',
   '{"A":"O candidato perguntou que havia errado.","B":"O candidato admitiu que havia errado.","C":"O candidato ordenou que havia errado.","D":"O candidato indagou que havia errado.","E":"O candidato exclamou que havia errado."}'::jsonb,
   'B', '"Admitir" é reconhecer o fato.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'A transformação adequada de “A servidora perguntou: ‘Quando os resultados serão divulgados?’” é:',
   '{"A":"A servidora perguntou se os resultados seriam divulgados quando.","B":"A servidora perguntou quando os resultados seriam divulgados.","C":"A servidora perguntou que os resultados serão divulgados.","D":"A servidora perguntou quando os resultados foram divulgados amanhã.","E":"A servidora perguntou para quando os resultados divulgariam."}'::jsonb,
   'B', 'Mantém o interrogativo "quando" e passa o futuro ao futuro do pretérito.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O pai pediu: ‘Feche a janela, por favor.’”, a forma indireta adequada é:',
   '{"A":"O pai pediu que fechava a janela.","B":"O pai pediu que fechasse a janela.","C":"O pai pediu que fechará a janela.","D":"O pai pediu se fechasse a janela.","E":"O pai pediu que fechou a janela."}'::jsonb,
   'B', 'Pedido: subjuntivo (imperfeito).'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma transformação inadequada de discurso direto para indireto.',
   '{"A":"“Estou cansado”, disse ele. → Ele disse que estava cansado.","B":"“Farei a inscrição”, disse ela. → Ela disse que faria a inscrição.","C":"“Você chegou?”, perguntou Ana. → Ana perguntou se eu havia chegado.","D":"“Não saiam!”, ordenou o chefe. → O chefe ordenou que não saíssem.","E":"“Ontem choveu”, disse Paulo. → Paulo disse que no dia seguinte havia chovido."}'::jsonb,
   'E', '"Ontem" corresponde a "no dia anterior", e não a "no dia seguinte".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “O servidor afirmou que o atendimento funciona até as 18 horas”, a manutenção do presente “funciona” é:',
   '{"A":"Sempre incorreta, porque o verbo introdutor está no passado.","B":"Possível, se a informação continuar válida no momento do relato.","C":"Obrigatória em todo discurso indireto.","D":"Incorreta porque toda oração subordinada exige subjuntivo.","E":"Possível somente em perguntas."}'::jsonb,
   'B', 'A transformação não é mecânica: o tempo pode ser mantido quando a informação é atual.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma pergunta indireta corretamente construída.',
   '{"A":"O fiscal perguntou que documento eu havia apresentado.","B":"O fiscal perguntou qual documento eu havia apresentado.","C":"O fiscal perguntou qual documento havia eu apresentado?","D":"O fiscal perguntou se qual documento eu apresentei.","E":"O fiscal perguntou para qual documento eu apresentaria?"}'::jsonb,
   'B', 'Mantém o interrogativo, sem interrogação e com o tempo ajustado.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A frase “O diretor declarou: ‘Nós resolveremos o problema hoje.’” pode ser transformada em:',
   '{"A":"O diretor declarou que eles resolveriam o problema naquele dia.","B":"O diretor declarou que nós resolvemos o problema ontem.","C":"O diretor declarou que eles resolverão o problema no dia anterior.","D":"O diretor declarou que eles resolveram o problema amanhã.","E":"O diretor declarou que nós resolveríamos o problema ontem."}'::jsonb,
   'A', 'Futuro → futuro do pretérito; "hoje" → "naquele dia".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Identifique a alternativa em que há discurso direto.',
   '{"A":"A testemunha afirmou que viu o acidente.","B":"A testemunha disse ter visto o acidente.","C":"A testemunha declarou: “Vi o acidente.”","D":"A testemunha confirmou que havia visto o acidente.","E":"A testemunha relatou o que presenciara."}'::jsonb,
   'C', 'Reproduz a fala entre aspas, após dois-pontos.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “O servidor pensou: ‘Por que não conferi os dados?’”, a transformação indireta adequada é:',
   '{"A":"O servidor pensou por que não conferira os dados.","B":"O servidor pensou se não conferiu os dados.","C":"O servidor pensou que por que não conferia os dados.","D":"O servidor pensou por que não conferirá os dados.","E":"O servidor pensou para que não conferira os dados."}'::jsonb,
   'A', 'Mantém "por que" e passa o pretérito perfeito ao mais-que-perfeito simples ("conferira").'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação está adequada ao discurso indireto.',
   '{"A":"Ela afirmou: que estava preparada.","B":"Ela afirmou — que estava preparada.","C":"Ela afirmou que estava preparada.","D":"Ela afirmou, “que estava preparada”.","E":"Ela afirmou? que estava preparada."}'::jsonb,
   'C', 'O indireto integra a fala ao período, sem dois-pontos, travessão ou aspas.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em qual alternativa o verbo introdutor altera a nuance da declaração, atribuindo-lhe valor de justificativa apresentada?',
   '{"A":"O réu disse que não estava no local.","B":"O réu alegou que não estava no local.","C":"O réu perguntou se estava no local.","D":"O réu ordenou que não estava no local.","E":"O réu exclamou que não estava no local."}'::jsonb,
   'B', '"Alegar" indica a apresentação de um argumento ou justificativa.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa correta para a transformação de “A mãe disse: ‘Não esqueça seus documentos.’”',
   '{"A":"A mãe disse que não esquece seus documentos.","B":"A mãe pediu que eu não esquecesse meus documentos.","C":"A mãe pediu se eu não esquecesse meus documentos.","D":"A mãe disse que não esqueceria seus documentos.","E":"A mãe pediu que não esquecerei meus documentos."}'::jsonb,
   'B', 'A ordem passa ao subjuntivo e os pronomes se ajustam ("seus" → "meus").'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'A respeito do discurso indireto livre, assinale a afirmação correta.',
   '{"A":"Reproduz obrigatoriamente a fala entre aspas.","B":"Exige sempre a conjunção integrante “que”.","C":"Combina a voz do narrador com a perspectiva da personagem.","D":"É sempre introduzido por um verbo no passado.","E":"É uma forma exclusiva de textos jornalísticos."}'::jsonb,
   'C', 'É a mistura da voz do narrador com a da personagem.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição do verbo introdutor preserva necessariamente a mesma nuance de sentido de “admitiu”.',
   '{"A":"Ordenou.","B":"Negou.","C":"Reconheceu.","D":"Questionou.","E":"Determinou."}'::jsonb,
   'C', '"Reconhecer" tem sentido próximo de "admitir".'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Considere: “O gerente afirmou: ‘Estamos analisando o pedido aqui e responderemos amanhã.’” Assinale a transformação mais adequada, supondo que o relato seja feito posteriormente e em outro local.',
   '{"A":"O gerente afirmou que estavam analisando o pedido ali e que responderiam no dia seguinte.","B":"O gerente afirmou que estão analisando o pedido aqui e responderam ontem.","C":"O gerente afirmou que estiveram analisando o pedido lá e responderão amanhã.","D":"O gerente afirmou que estariam analisando o pedido aqui e que responderam no dia anterior.","E":"O gerente afirmou que estavam analisando o pedido amanhã e que responderiam ontem."}'::jsonb,
   'A', 'Presente → imperfeito; futuro → futuro do pretérito; "aqui" → "ali"; "amanhã" → "no dia seguinte".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que a fala da personagem está incorporada à narração, caracterizando discurso indireto livre.',
   '{"A":"O candidato disse: “Estou nervoso.”","B":"O candidato disse que estava nervoso.","C":"O candidato estava nervoso. E se não conseguisse responder às questões?","D":"O candidato perguntou se estava nervoso.","E":"O candidato afirmou estar nervoso."}'::jsonb,
   'C', 'A pergunta aparece sem verbo introdutor, expressando o pensamento do candidato.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   '“Estou estudando”, disse o candidato. A forma indireta correta é:',
   '{"A":"O candidato disse que estava estudando.","B":"O candidato disse que está estudando ontem.","C":"O candidato disse que estudará.","D":"O candidato disse que estudou.","E":"O candidato disse se estava estudando."}'::jsonb,
   'A', 'Presente → imperfeito.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   '“Concluí o trabalho”, afirmou Pedro. A forma indireta correta é:',
   '{"A":"Pedro afirmou que conclui o trabalho.","B":"Pedro afirmou que havia concluído o trabalho.","C":"Pedro afirmou que concluiria o trabalho.","D":"Pedro afirmou que concluirá o trabalho.","E":"Pedro afirmou que concluía o trabalho."}'::jsonb,
   'B', 'Pretérito perfeito → mais-que-perfeito.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   '“Hoje trabalharei aqui”, afirmou o servidor. A forma indireta adequada é:',
   '{"A":"O servidor afirmou que naquele dia trabalharia ali.","B":"O servidor afirmou que hoje trabalhou aqui.","C":"O servidor afirmou que no dia anterior trabalharia ali.","D":"O servidor afirmou que no dia seguinte trabalhou aqui.","E":"O servidor afirmou que naquele dia trabalharei ali."}'::jsonb,
   'A', 'Hoje → naquele dia; aqui → ali; futuro → futuro do pretérito.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Quem entregou o documento?”, perguntou a chefe. A forma indireta adequada é:',
   '{"A":"A chefe perguntou se quem entregou o documento.","B":"A chefe perguntou quem havia entregado o documento.","C":"A chefe perguntou que entregou o documento.","D":"A chefe perguntou quem entregará o documento.","E":"A chefe perguntou quem entregue o documento."}'::jsonb,
   'B', 'Mantém "quem" e passa ao mais-que-perfeito.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Maria pediu: “Aguarde um instante.” A forma indireta correta é:',
   '{"A":"Maria pediu que aguardassem um instante.","B":"Maria pediu que aguardam um instante.","C":"Maria pediu se aguardassem um instante.","D":"Maria pediu que aguardarão um instante.","E":"Maria pediu que aguardaram um instante."}'::jsonb,
   'A', 'Pedido: subjuntivo (imperfeito).'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'O servidor afirmou: “Não conseguirei comparecer.” Esta construção é exemplo de discurso:',
   '{"A":"Indireto.","B":"Direto.","C":"Indireto livre.","D":"Reflexivo.","E":"Nominal."}'::jsonb,
   'B', 'Reproduz as palavras entre aspas, após dois-pontos.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Ela exclamou: “Que notícia maravilhosa!” A forma indireta adequada é:',
   '{"A":"Ela exclamou que aquela era uma notícia maravilhosa.","B":"Ela exclamou que é uma notícia maravilhosa amanhã.","C":"Ela exclamou se aquela era uma notícia maravilhosa.","D":"Ela exclamou que aquela seria uma notícia maravilhosa ontem.","E":"Ela exclamou que que notícia maravilhosa."}'::jsonb,
   'A', 'O verbo de elocução mantém a avaliação expressa na exclamação.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Maria caminhava em direção ao fórum. Estava atrasada novamente! Por que não havia saído mais cedo?”, a frase que traz a perspectiva da personagem em discurso indireto livre é:',
   '{"A":"Maria caminhava em direção ao fórum.","B":"Por que não havia saído mais cedo?","C":"Nenhuma, pois não há verbo introdutor.","D":"Maria caminhava.","E":"Em direção ao fórum."}'::jsonb,
   'B', 'A pergunta expressa o pensamento de Maria, integrada à narração.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “O réu alegou que não estava no local”, o verbo “alegou” indica, em relação a “disse”:',
   '{"A":"Neutralidade.","B":"Apresentação de justificativa ou argumento.","C":"Pergunta.","D":"Ordem.","E":"Exclamação."}'::jsonb,
   'B', '"Alegar" atribui valor de justificativa à declaração.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “O professor afirmou que a água ferve a 100 °C ao nível do mar”, a manutenção do presente é possível porque:',
   '{"A":"O verbo introdutor está no futuro.","B":"A informação é uma verdade atual, que continua válida.","C":"O discurso é direto.","D":"Toda frase subordinada fica no presente.","E":"O verbo ferver não admite outro tempo."}'::jsonb,
   'B', 'Informações permanentes ou ainda válidas podem manter o presente.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à pontuação do discurso indireto de “Ela perguntou: ‘Você conhece o regulamento?’”.',
   '{"A":"Ela perguntou se eu conhecia o regulamento.","B":"Ela perguntou se eu conhecia o regulamento?","C":"Ela perguntou: se eu conhecia o regulamento.","D":"Ela perguntou — se eu conhecia o regulamento.","E":"Ela perguntou “se eu conhecia o regulamento”?"}'::jsonb,
   'A', 'No indireto, a pergunta integra o período e não leva ponto de interrogação.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   '“Amanhã entregarei os documentos”, disse ela. A forma indireta correta é:',
   '{"A":"Ela disse que no dia seguinte entregaria os documentos.","B":"Ela disse que amanhã entregou os documentos.","C":"Ela disse que ontem entregaria os documentos.","D":"Ela disse que no dia anterior entregará os documentos.","E":"Ela disse que entregarei os documentos no dia seguinte."}'::jsonb,
   'A', 'Amanhã → no dia seguinte; futuro do presente → futuro do pretérito.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
