-- TJSP — Bloco I (Língua Portuguesa) — Módulo 38: coesão textual — referenciação, substituição, repetição, elipse, anáfora, catáfora e conectivos.
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 38 (Módulo 38).
delete from days where track = 'tjsp' and week = 101 and day_number = 38;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 38, 'Coesão textual: referenciação, substituição, repetição, elipse, anáfora, catáfora e conectivos')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Coesão textual: conceito, coesão × coerência e mecanismos', 20, $$POR QUE ESTE MÓDULO IMPORTA
A coesão aparece em questões que perguntam: a que termo determinado pronome se refere? qual expressão pode substituir outra sem alterar o sentido? qual é a função de determinado conectivo? que palavra foi omitida? qual alternativa mantém a articulação entre os períodos? qual mecanismo evita repetição desnecessária?

O QUE É COESÃO TEXTUAL
Conjunto de mecanismos linguísticos que estabelecem ligações entre as partes de um texto: palavras, expressões, orações, períodos e parágrafos. Permite entender como uma informação se relaciona com outra.
Sem coesão adequada: "O servidor recebeu o processo. O processo estava incompleto. O servidor encaminhou o processo ao setor responsável. O setor responsável analisará o processo." (compreensível, mas com repetição excessiva). Com coesão: "O servidor recebeu o processo. Como ele estava incompleto, encaminhou-o ao setor responsável, que o analisará." ("ele" retoma "o processo"; "o" substitui "o processo"; "que" retoma "setor responsável"; a repetição foi reduzida).

COESÃO × COERÊNCIA
Coesão: ligação linguística entre as partes do texto. Coerência: construção de sentido lógico e consistente. Um texto pode ter mecanismos de coesão e ser incoerente: "Pedro estudou muito para a prova. Portanto, não abriu nenhum livro durante o ano." (há conectivo, mas a relação lógica é inadequada).

PRINCIPAIS MECANISMOS
Referenciação (retomar ou antecipar informações); substituição (trocar uma palavra ou expressão por outra); repetição (repetir elementos com finalidade textual); elipse (omitir termo recuperável pelo contexto); conectivos (relações entre ideias); sinonímia (retomar uma ideia por palavra de sentido semelhante); pronominalização (usar pronomes para retomar referentes).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Referenciação: anáfora, catáfora e pronomes', 30, $$REFERENCIAÇÃO
Mecanismo pelo qual o texto introduz, retoma ou antecipa elementos e informações. "A juíza analisou o processo. Ela identificou algumas irregularidades." ("ela" retoma "a juíza"; o termo retomado é o referente ou antecedente).
Anáfora (referenciação anafórica): retoma informação que já apareceu. "O candidato chegou atrasado. Ele perdeu o início da prova." "A prefeitura anunciou novas medidas. A decisão foi divulgada ontem." ("a decisão" retoma o anúncio das medidas).
Catáfora (referenciação catafórica): antecipa informação que ainda será apresentada. "Só desejo uma coisa: que todos sejam aprovados." ("uma coisa" antecipa o que vem depois dos dois-pontos). "Isto é fundamental para o concurso: estudar com regularidade."
Macete: anafórica = informação anterior; catafórica = informação posterior. A banca gosta de perguntar se um pronome retoma ou antecipa. "Maria comprou um livro. Ela começou a leitura imediatamente." (anáfora) × "Isto é o que precisamos: dedicação e disciplina." (catáfora: "isto" antecipa "dedicação e disciplina").

PRONOMES COMO ELEMENTOS DE REFERENCIAÇÃO
Pessoais: "O funcionário entregou o documento. Ele estava assinado." Cuidado: "O funcionário entregou o documento ao diretor. Ele estava assinado." — "ele" pode ser ambíguo (funcionário ou documento); o contexto e a concordância decidem.
Demonstrativos: este/esta/isto (pode antecipar); esse/essa/isso (pode retomar); aquele/aquela/aquilo (afastamento ou elemento mais distante). Retomada: "O candidato não apresentou os documentos. Isso prejudicou sua inscrição." Antecipação: "Isto é essencial: organização e disciplina." Na língua contemporânea, "este" e "esse" nem sempre seguem a distinção tradicional; em gramática normativa, a banca pode explorar a convenção de que "este" anuncia e "esse" retoma.
Relativos: "O processo que foi analisado apresentou irregularidades." ("que" retoma "o processo"). "A servidora, cujo relatório foi aprovado, recebeu elogios." O relativo retoma um termo e também introduz oração subordinada adjetiva.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Substituição, repetição, elipse e zeugma', 30, $$SUBSTITUIÇÃO LEXICAL
Troca de uma palavra ou expressão por outra, para evitar repetição ou acrescentar nuance. "O tribunal publicou um comunicado. O documento esclareceu as novas regras." ("o documento" substitui "um comunicado"). Possibilidades: o candidato → o estudante, o concorrente, o examinando; o tribunal → a instituição, o órgão, a corte; a decisão → a medida, a determinação, a deliberação.
Cuidado com a sinonímia: palavras semelhantes nem sempre são equivalentes. "Alegou" pode apresentar justificativa; "admitiu" indica reconhecimento; "negou" expressa rejeição. A alternativa pode trazer palavra aparentemente sinônima que altera a intenção do autor.

EXPRESSÕES RESUMIDORAS
Retomam uma ideia inteira, e não só uma palavra. "O candidato faltou à prova, perdeu o prazo de recurso e não apresentou justificativa. Esse conjunto de acontecimentos prejudicou sua participação." Outras: esse fato, tal situação, essa circunstância, esse acontecimento, essa medida, tal procedimento, essa atitude. "A administração identificou falhas no sistema, suspendeu temporariamente o serviço e comunicou os usuários. Essa providência evitou novos problemas." — "essa providência" retoma o conjunto das ações, e não só "o sistema".

REPETIÇÃO
Nem toda repetição é defeito: destaca ideia, mantém clareza, evita ambiguidade, reforça argumento, preserva precisão terminológica. "O direito à educação deve ser garantido. O direito à educação constitui uma das bases da cidadania." Em textos jurídicos e administrativos, a repetição pode ser necessária para que a substituição não gere dúvida. Não confunda repetição intencional com redundância desnecessária.

ELIPSE
Omissão de termo identificável pelo contexto. "Maria estudou Português; João, Matemática." (omitido: "estudou"). "Eu prefiro Português; ela, Direito." (omitido: "prefere"). "Na sala, apenas dois candidatos." (o verbo "havia"/"estavam" é recuperável). O termo omitido precisa ser recuperável; se não for, a construção perde clareza.

ZEUGMA
Elipse de termo já mencionado antes no texto. "Eu gosto de Português; meu irmão, de Matemática." (omitido "gosta"). "O servidor analisou os documentos; a chefe, os processos." Elipse: omissão recuperável pelo contexto, podendo não ter aparecido antes. Zeugma: omissão de termo já mencionado. Todo zeugma é elipse; nem toda elipse é zeugma.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Conectivos e seus valores', 30, $$CONECTIVOS
Palavras ou expressões que estabelecem relações entre partes do texto: conjunções, preposições, advérbios, locuções conjuntivas, expressões adverbiais. Relações: adição (e, além disso, também, bem como); oposição (mas, porém, contudo, entretanto); conclusão (portanto, logo, assim, por conseguinte); explicação (porque, pois, já que); causa (porque, visto que, uma vez que); consequência (de modo que, de forma que, tanto que); condição (se, caso, desde que); concessão (embora, ainda que, mesmo que); finalidade (para que, a fim de que); comparação (como, tal qual, assim como); conformidade (conforme, segundo, consoante); proporção (à medida que, à proporção que); tempo (quando, enquanto, assim que); alternância (ou, ora... ora, quer... quer).
Exemplos: adição — "O candidato estudou Português e resolveu questões." (além disso, também, ademais, bem como). Oposição — "O candidato estudou bastante, mas não conseguiu a aprovação." (porém, contudo, entretanto, todavia, no entanto). Conclusão — "O candidato cumpriu todo o cronograma; portanto, estava preparado." (logo, assim, por conseguinte, desse modo, dessa forma). Causa — "O candidato foi aprovado porque estudou regularmente." Explicação — "Estude, pois a prova está próxima." Concessão — "Embora estivesse cansado, o candidato continuou estudando." (ainda que, mesmo que, apesar de que, se bem que, conquanto). Condição — "Se estudar regularmente, o candidato aumentará suas chances de aprovação." (caso, desde que, contanto que, a menos que). Finalidade — "O candidato revisou o conteúdo para que pudesse resolver as questões com segurança." (a fim de que, com o objetivo de, com a finalidade de).

CONECTIVOS QUE MUDAM DE SENTIDO
Não basta decorar que uma palavra é conjunção: observe a relação que ela estabelece. COMO: causa ("Como estava doente, não compareceu à reunião." = porque), comparação ("Ele trabalha como o irmão trabalha."), conformidade ("Faça o trabalho como foi solicitado." = conforme). POIS: explicação ("Não saia agora, pois está chovendo.") ou conclusão, deslocado ("Ele estudou bastante; está, pois, preparado." = portanto). E: adição ("O servidor abriu o processo e conferiu os documentos."); no contexto, pode sugerir consequência ou sequência ("O servidor não conferiu os documentos e o processo foi devolvido."), mas continua coordenativa aditiva na classificação. MAS: oposição ("Estudou muito, mas não alcançou a nota necessária.") ou ressalva ("A proposta é interessante, mas precisa de ajustes."). SE: condição ("Se estudar, será aprovado.") ou conjunção integrante ("Não sei se ele virá.").$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Coesão referencial × sequencial, ambiguidade, reescrita, pegadinhas e quadro', 30, $$COESÃO REFERENCIAL E SEQUENCIAL
Referencial: um elemento retoma, antecipa ou substitui outro (pronomes, sinônimos, expressões resumidoras, repetições, demonstrativos, relativos). "O tribunal publicou uma resolução. O documento entrou em vigor imediatamente." Sequencial: organiza a progressão e o encadeamento das ideias. "Primeiramente, o candidato deve estudar a teoria. Em seguida, precisa resolver questões. Por fim, deve revisar os erros." Elementos de progressão: iniciar (inicialmente, em primeiro lugar); acrescentar (além disso, também); desenvolver (nesse sentido, sob essa perspectiva); contrapor (entretanto, por outro lado); exemplificar (por exemplo); concluir (finalmente, portanto, em síntese); retomar (nesse contexto, diante disso).

AMBIGUIDADE E REFERÊNCIA INADEQUADA
Ambiguidade referencial: "Carlos avisou João de que seu documento estava vencido." (de quem é o documento?) → "...de que o documento de João estava vencido." ou "...de que seu próprio documento estava vencido." Referência inadequada: "O servidor entregou o relatório ao diretor, que estava incompleto." (quem estava incompleto?) → "O servidor entregou ao diretor o relatório, que estava incompleto." A posição dos elementos modifica a interpretação.
Excesso de conectivos: "O candidato estudou bastante. Além disso, também resolveu questões. Ademais, ainda fez revisões. Portanto, assim, estava preparado." → "O candidato estudou bastante, resolveu questões e revisou o conteúdo. Por isso, estava preparado." A banca pode pedir retirada ou substituição de conectivos, verificando se a relação lógica foi preservada.

REESCRITA E PRESERVAÇÃO DO SENTIDO
Substituição de conectivos: "Embora estivesse cansado, continuou estudando." → "Ainda que..." / "Mesmo que..." (preservam a concessão); "Porque estivesse cansado, continuou estudando." altera a relação. Equivalências frequentes: porém — contudo; entretanto — todavia; portanto — logo; porque — visto que; embora — ainda que; para que — a fim de que; conforme — segundo; assim que — logo que; além disso — ademais; caso — se (em construções adequadas). Equivalência não é substituição automática: observe a estrutura sintática, o modo e o tempo verbal exigidos.
Preservação da relação lógica: "O candidato não estudou; portanto, teve dificuldades." → "O candidato teve dificuldades porque não estudou." (altera a organização, preserva a relação causal) × "O candidato não estudou; entretanto, teve dificuldades." (inadequada: "entretanto" expressa oposição, não conclusão).

DEZ ARMADILHAS
1) Anáfora retoma, catáfora antecipa. 2) O referente pode ser uma oração ou um período inteiro. 3) Zeugma é um tipo de elipse. 4) Nem toda repetição é defeito. 5) Sinônimos nem sempre são equivalentes. 6) O mesmo conectivo pode ter valores diferentes. 7) Conectivo não garante coerência. 8) Pronomes podem gerar ambiguidade. 9) Coesão referencial e sequencial são diferentes. 10) A substituição precisa preservar o sentido, e não só ser gramatical.

QUADRO
Coesão: ligação entre partes do texto. Anáfora: retomada ("Maria chegou. Ela sentou."). Catáfora: antecipação ("Isto é certo: estudarei."). Substituição: troca ("o livro → a obra"). Repetição: reapresentação ("direito à educação"). Elipse: omissão recuperável. Zeugma: elipse de termo já mencionado ("João estudou; Ana, também."). Coesão referencial: isso, ela, aquele fato. Coesão sequencial: inicialmente, depois, finalmente. Conectivos: mas, porque, portanto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Referenciação e conectivos', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Ambiguidade, catáfora, expressões resumidoras, repetição funcional e substituição de conectivos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Pronome retomando objeto, lógica do conectivo, enumeração, coesão × coerência e expressão de consequência.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: anáfora, catáfora, elipse, substituição, coesão sequencial, valor de "pois", ambiguidade, incoerência, equivalência e excesso de conectivos.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico anáfora e catáfora; reconheço o referente de pronomes; identifico quando uma expressão retoma um período inteiro; reconheço substituição lexical; diferencio elipse e zeugma; identifico conectivos e suas relações de sentido; distingo coesão referencial de sequencial; identifico ambiguidades referenciais; avalio se uma substituição preserva o sentido; reconheço problemas de articulação entre períodos. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Questão 19: nenhuma alternativa original mostrava repetição funcional (a B era um caso de pronome relativo). As alternativas foram reescritas: a A passou a trazer "O direito à educação deve ser garantido. O direito à educação constitui uma das bases da cidadania.", exemplo do próprio texto. No texto, o exemplo "será, pois, aprovado?" foi trocado por uma afirmação, mais claro para o valor conclusivo de "pois".

PRÓXIMO MÓDULO
Módulo 39 — coerência textual: relações lógicas, contradições, progressão temática, unidade e organização das ideias.
Marque este bloco como concluído para fechar o Módulo 38.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Leia: “O tribunal publicou uma nova resolução. O documento entrará em vigor na próxima semana.” A expressão “O documento” retoma:',
   '{"A":"A próxima semana.","B":"O tribunal.","C":"A nova resolução.","D":"A publicação.","E":"O período anterior inteiro, sem especificação."}'::jsonb,
   'C', 'Substituição lexical: "o documento" = "uma nova resolução".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre catáfora.',
   '{"A":"João chegou cedo. Ele aguardou na recepção.","B":"O processo foi arquivado. Essa decisão encerrou o caso.","C":"Ela explicou tudo: a servidora apresentou os documentos e esclareceu as dúvidas.","D":"Maria comprou um livro. A obra era extensa.","E":"O candidato estudou. Isso foi importante."}'::jsonb,
   'C', '"Tudo" antecipa o que é detalhado depois dos dois-pontos. As demais retomam o que veio antes.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “Pedro estudou Português; Ana, Matemática”, ocorre:',
   '{"A":"Pleonasmo.","B":"Zeugma.","C":"Catáfora.","D":"Anáfora lexical.","E":"Ambiguidade obrigatória."}'::jsonb,
   'B', 'Omissão do verbo "estudou", já mencionado.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que “isso” retoma uma informação anterior.',
   '{"A":"Isto é necessário: estudar todos os dias.","B":"Isso é o que desejo: aprovação.","C":"O candidato faltou à prova. Isso prejudicou sua classificação.","D":"Esta é a questão: como estudar?","E":"Isto será explicado a seguir: a regra de pontuação."}'::jsonb,
   'C', '"Isso" retoma o fato de ter faltado. Nas demais, antecipa o que vem depois.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “A administração suspendeu o atendimento e comunicou os usuários. Essa medida foi necessária”, a expressão “Essa medida” retoma:',
   '{"A":"Apenas a palavra usuários.","B":"Somente o atendimento.","C":"O conjunto de ações relatadas anteriormente.","D":"A administração, exclusivamente.","E":"Uma informação que ainda será apresentada."}'::jsonb,
   'C', 'Expressão resumidora das duas ações.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta coesão referencial por pronome relativo.',
   '{"A":"O candidato estudou, portanto foi aprovado.","B":"O servidor que analisou o processo identificou falhas.","C":"O servidor estudou e resolveu questões.","D":"O candidato chegou cedo, mas estava nervoso.","E":"A prova foi difícil; entretanto, o candidato concluiu."}'::jsonb,
   'B', '"Que" retoma "servidor".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “Maria gosta de Literatura; sua irmã, de História”, a omissão do verbo caracteriza:',
   '{"A":"Catáfora.","B":"Zeugma.","C":"Pleonasmo.","D":"Conjunção conclusiva.","E":"Substituição lexical."}'::jsonb,
   'B', 'Omissão do verbo "gosta", já mencionado.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale o conectivo que estabelece relação de concessão em “_____ estivesse cansado, o candidato continuou estudando.”',
   '{"A":"Porque.","B":"Portanto.","C":"Embora.","D":"Logo.","E":"Conforme."}'::jsonb,
   'C', '"Embora" é concessiva.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Na frase “Como estava atrasado, o servidor solicitou transporte”, o conectivo “como” apresenta valor de:',
   '{"A":"Comparação.","B":"Conformidade.","C":"Causa.","D":"Conclusão.","E":"Alternância."}'::jsonb,
   'C', 'Equivale a "porque estava atrasado".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o conectivo expressa conclusão.',
   '{"A":"Embora estivesse preparado, errou.","B":"Estudou bastante; portanto, estava preparado.","C":"Não saiu porque estava chovendo.","D":"Se estudar, será aprovado.","E":"Estudou e resolveu questões."}'::jsonb,
   'B', '"Portanto" é conclusivo.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “O candidato estudou, mas não foi aprovado”, o conectivo “mas” estabelece:',
   '{"A":"Adição.","B":"Conclusão.","C":"Oposição.","D":"Finalidade.","E":"Condição."}'::jsonb,
   'C', 'Contraste entre estudar e não ser aprovado.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome apresenta referência ambígua.',
   '{"A":"Maria chegou. Ela estava cansada.","B":"O tribunal publicou a decisão. O documento foi divulgado.","C":"Carlos contou a João que seu resultado havia sido divulgado.","D":"O candidato estudou. Isso foi útil.","E":"A servidora leu o relatório, que estava completo."}'::jsonb,
   'C', '"Seu" pode se referir a Carlos ou a João.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “Só quero isto: que todos cumpram o regulamento”, o pronome “isto” exerce função:',
   '{"A":"Anafórica, pois retoma regulamento.","B":"Catafórica, pois antecipa a informação seguinte.","C":"De sujeito de “cumpram”.","D":"De conjunção conclusiva.","E":"De substituição do verbo."}'::jsonb,
   'B', 'Antecipa o que vem após os dois-pontos.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a expressão destacada resume uma informação anterior.',
   '{"A":"O candidato chegou. Ele sentou.","B":"O servidor abriu o processo. O documento estava completo.","C":"A equipe revisou os dados, corrigiu os erros e atualizou o sistema. Essas providências melhoraram o serviço.","D":"O diretor chegou quando a reunião começou.","E":"O processo que estava pendente foi concluído."}'::jsonb,
   'C', '"Essas providências" resume as três ações.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Qual alternativa apresenta um mecanismo de coesão sequencial?',
   '{"A":"O pronome “ele” retoma João.","B":"A expressão “esse fato” retoma uma oração.","C":"A palavra “documento” substitui “relatório”.","D":"A expressão “em seguida” organiza a sequência dos acontecimentos.","E":"A omissão do verbo caracteriza zeugma."}'::jsonb,
   'D', 'Organiza a progressão do texto.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O servidor não compareceu, pois estava doente”, o conectivo “pois” expressa:',
   '{"A":"Conclusão.","B":"Explicação ou causa.","C":"Alternância.","D":"Comparação.","E":"Finalidade."}'::jsonb,
   'B', 'Justifica a ausência.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a substituição que preserva o sentido concessivo: “Embora estivesse chovendo, o evento ocorreu.”',
   '{"A":"Porque estivesse chovendo, o evento ocorreu.","B":"Portanto estivesse chovendo, o evento ocorreu.","C":"Ainda que estivesse chovendo, o evento ocorreu.","D":"Logo estivesse chovendo, o evento ocorreu.","E":"Conforme estivesse chovendo, o evento ocorreu."}'::jsonb,
   'C', '"Ainda que" é concessiva.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “O candidato não revisou o conteúdo; por isso, cometeu erros”, a expressão “por isso” indica:',
   '{"A":"Oposição.","B":"Consequência ou conclusão contextual.","C":"Condição.","D":"Comparação.","E":"Concessão."}'::jsonb,
   'B', 'Os erros decorrem da falta de revisão.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a repetição de uma expressão pode ser considerada funcional, por reforçar o tema.',
   '{"A":"O direito à educação deve ser garantido. O direito à educação constitui uma das bases da cidadania.","B":"O processo, processo, processo, foi analisado.","C":"O servidor analisou o processo e o processo do processo.","D":"O processo foi analisado pelo servidor que analisou o processo analisado.","E":"Analisou analisou analisou o processo."}'::jsonb,
   'A', 'Reforça o tema central. As demais são redundâncias sem função. (Alternativas reescritas em relação ao material original.)'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “A prova foi difícil; entretanto, o candidato conseguiu terminá-la”, o conectivo pode ser substituído, sem alteração relevante de sentido, por:',
   '{"A":"Portanto.","B":"Além disso.","C":"Contudo.","D":"Porque.","E":"Assim que."}'::jsonb,
   'C', '"Contudo" também é adversativo.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Leia: “O servidor recebeu os documentos e os encaminhou ao setor competente.” O pronome “os” retoma:',
   '{"A":"O servidor.","B":"O setor competente.","C":"Os documentos.","D":"A competência.","E":"O recebimento."}'::jsonb,
   'C', 'Pronome oblíquo que retoma "os documentos".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que há inadequação na relação lógica estabelecida pelo conectivo.',
   '{"A":"Estava doente, por isso faltou.","B":"Estudou muito, entretanto não foi aprovado.","C":"Não saiu porque estava chovendo.","D":"Estudou bastante, portanto estava preparado.","E":"Estava preparado, embora tenha estudado e revisado cuidadosamente, por isso foi aprovado."}'::jsonb,
   'E', 'Em E, "embora" (concessão) contradiz a ideia de preparo resultante de estudo e revisão.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O diretor apresentou duas propostas. A primeira reduzia custos; a segunda ampliava o atendimento”, os termos “a primeira” e “a segunda”:',
   '{"A":"Antecipam informações futuras.","B":"Retomam e organizam as duas propostas apresentadas.","C":"São conjunções conclusivas.","D":"Introduzem condição.","E":"Não estabelecem coesão."}'::jsonb,
   'B', 'Retomam e distinguem as propostas.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta corretamente a diferença entre coesão e coerência.',
   '{"A":"Coesão é lógica; coerência é pontuação.","B":"Coesão é ligação linguística; coerência é construção lógica de sentido.","C":"Ambas significam repetição de palavras.","D":"Coerência depende exclusivamente de conjunções.","E":"Coesão e coerência são conceitos idênticos."}'::jsonb,
   'B', 'Coesão: mecanismos linguísticos; coerência: sentido lógico.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'No trecho “O setor identificou falhas no procedimento. Diante disso, decidiu revisar as etapas”, a expressão “Diante disso”:',
   '{"A":"Introduz uma informação sem relação com a anterior.","B":"Retoma a identificação de falhas e estabelece relação de consequência.","C":"Retoma exclusivamente a palavra “setor”.","D":"É um pronome relativo.","E":"Introduz uma comparação."}'::jsonb,
   'B', 'Retoma o fato anterior e liga a decisão a ele.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “Maria comprou um livro. Ela começou a leitura imediatamente”, o pronome “Ela” faz referenciação:',
   '{"A":"Anafórica.","B":"Catafórica.","C":"Zeugmática.","D":"Conclusiva.","E":"Concessiva."}'::jsonb,
   'A', 'Retoma "Maria", já mencionada.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Isto é fundamental para o concurso: estudar com regularidade”, o pronome “Isto” é:',
   '{"A":"Anafórico.","B":"Catafórico.","C":"Reflexivo.","D":"Relativo.","E":"Integrante."}'::jsonb,
   'B', 'Antecipa "estudar com regularidade".'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “Eu prefiro Português; ela, Direito”, o termo omitido na segunda parte é:',
   '{"A":"Prefere.","B":"Prefiro.","C":"Prefere-se.","D":"Prefiram.","E":"Preferir."}'::jsonb,
   'A', 'Omissão do verbo "preferir" na 3ª pessoa: "ela prefere Direito" (zeugma).'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “O tribunal publicou o edital. A instituição divulgou também o cronograma”, a expressão “A instituição” é exemplo de:',
   '{"A":"Substituição lexical.","B":"Catáfora.","C":"Elipse.","D":"Conectivo de oposição.","E":"Zeugma."}'::jsonb,
   'A', 'Troca de "o tribunal" por outra expressão equivalente.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “Primeiramente, o candidato deve estudar a teoria. Em seguida, precisa resolver questões. Por fim, deve revisar os erros”, as expressões destacadas fazem coesão:',
   '{"A":"Referencial, por retomarem pronomes.","B":"Sequencial, por organizarem a progressão do texto.","C":"Por zeugma.","D":"Por catáfora.","E":"Por repetição lexical."}'::jsonb,
   'B', 'Organizam a ordem das ideias.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Estude, pois a prova está próxima”, o conectivo “pois” expressa:',
   '{"A":"Conclusão.","B":"Explicação.","C":"Alternância.","D":"Comparação.","E":"Concessão."}'::jsonb,
   'B', 'Justifica a recomendação.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “O servidor entregou o relatório ao diretor, que estava incompleto”, o problema de coesão é:',
   '{"A":"Excesso de conectivos.","B":"Referência inadequada ou ambígua do pronome relativo.","C":"Zeugma.","D":"Catáfora.","E":"Ausência de verbo."}'::jsonb,
   'B', 'Não está claro a quem "que estava incompleto" se refere.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Pedro estudou muito para a prova. Portanto, não abriu nenhum livro durante o ano”, o problema é de:',
   '{"A":"Coerência, pois o conectivo estabelece uma relação lógica inadequada.","B":"Coesão por falta de pronomes.","C":"Pontuação apenas.","D":"Concordância verbal.","E":"Regência."}'::jsonb,
   'A', 'Há conectivo, mas as ideias se contradizem: incoerência.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'O conectivo “Porém” pode ser substituído, sem alteração relevante de sentido, por:',
   '{"A":"Portanto.","B":"Contudo.","C":"Logo.","D":"Porque.","E":"Conforme."}'::jsonb,
   'B', 'Ambos são adversativos.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Qual versão melhora a articulação de “O candidato estudou bastante. Além disso, também resolveu questões. Ademais, ainda fez revisões. Portanto, assim, estava preparado”?',
   '{"A":"O candidato estudou bastante, resolveu questões e revisou o conteúdo. Por isso, estava preparado.","B":"O candidato estudou bastante. Também. Além disso. Estava preparado.","C":"Estudou bastante, portanto assim também ademais estava preparado.","D":"O candidato estava preparado. Além disso, portanto, estudou.","E":"O candidato, portanto, estudou, ademais, preparado."}'::jsonb,
   'A', 'Elimina o excesso de conectivos e preserva a relação lógica.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O candidato estudou. Ademais, resolveu questões”, “Ademais” pode ser substituído por:',
   '{"A":"Além disso.","B":"Portanto.","C":"Contudo.","D":"Porque.","E":"Embora."}'::jsonb,
   'A', 'Ambos expressam adição.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O candidato faltou à prova, perdeu o prazo de recurso e não apresentou justificativa. Esse conjunto de acontecimentos prejudicou sua participação”, a expressão “Esse conjunto de acontecimentos” retoma:',
   '{"A":"Somente “prova”.","B":"Somente “justificativa”.","C":"As três situações descritas anteriormente.","D":"O candidato.","E":"Uma informação posterior."}'::jsonb,
   'C', 'Expressão resumidora das três ações.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
