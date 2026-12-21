-- TJSP — Bloco I (Língua Portuguesa) — Módulo 33: orações reduzidas — infinitivo, gerúndio e particípio; desenvolvimento e classificação.
-- Encerra a Parte 4 (sintaxe e análise sintática). O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 33 (Módulo 33).
delete from days where track = 'tjsp' and week = 101 and day_number = 33;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 33, 'Orações reduzidas: infinitivo, gerúndio e particípio; desenvolvimento e classificação')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Conceito e formas nominais do verbo', 25, $$POR QUE ESTE MÓDULO IMPORTA
A banca pode apresentar frases sem conjunções e pedir a relação sintática e semântica entre as orações. Objetivos: entender o que são orações reduzidas; identificar verbos no infinitivo, gerúndio e particípio; diferenciar reduzidas de desenvolvidas; transformar reduzidas em desenvolvidas; classificar depois de desenvolver; evitar confusão com locuções verbais.

O QUE SÃO ORAÇÕES REDUZIDAS
Oração subordinada reduzida: a que apresenta forma nominal do verbo (infinitivo, gerúndio ou particípio) e, normalmente, não tem conjunção subordinativa nem pronome relativo. Desenvolvida: "Quando terminou o expediente, o servidor foi embora." (conjunção "quando" e verbo conjugado "terminou"). Reduzida: "Terminado o expediente, o servidor foi embora." (particípio, sem conjunção). As duas expressam relação temporal. Outro par: "Embora estivesse cansado, o candidato continuou estudando." (desenvolvida) / "Mesmo estando cansado, o candidato continuou estudando." (reduzida de gerúndio).
Desenvolvida: geralmente com conjunção ou pronome relativo; verbo em forma finita ("Quando chegou, saiu."; "Embora estivesse cansado..."). Reduzida: geralmente sem conjunção ou relativo; verbo em infinitivo, gerúndio ou particípio ("Ao chegar, saiu."; "Mesmo estando cansado..."). Atenção: encontrar um verbo em forma nominal não basta para afirmar que há oração reduzida; é preciso verificar se a forma verbal é o núcleo de uma oração com estrutura sintática própria.

AS TRÊS FORMAS NOMINAIS
Infinitivo: termina em -ar, -er, -ir (estudar, trabalhar, escrever, compreender, decidir, permitir). Infinitivo impessoal: estudar. Infinitivo pessoal: estudar (eu), estudares (tu), estudar (ele), estudarmos (nós), estudardes (vós), estudarem (eles). O pessoal indica a pessoa ou o número do sujeito: "É importante os candidatos estudarem diariamente." ("estudarem" tem sujeito próprio: os candidatos).
Gerúndio: termina em -ando, -endo, -indo (estudando, trabalhando, escrevendo, compreendendo, decidindo); ação em desenvolvimento, simultânea ou relacionada a outra: "O candidato revisava a matéria ouvindo uma gravação."
Particípio: terminações -ado, -ido (estudado, organizado, decidido, concluído) e irregulares (feito, dito, visto, posto, aberto, escrito): "Encerrada a audiência, os servidores deixaram a sala."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Reduzidas de infinitivo, de gerúndio e de particípio', 40, $$REDUZIDAS DE INFINITIVO
Substantiva: "É necessário revisar os documentos." ("revisar os documentos" é o sujeito; desenvolvida: "É necessário que os documentos sejam revisados": substantiva subjetiva reduzida de infinitivo). "O servidor deseja participar da capacitação." (completa o verbo "deseja": objetiva direta reduzida; a forma desenvolvida pode exigir ajustes para preservar sujeito e sentido).
Adverbial: "Ao chegar ao fórum, o candidato procurou a sala de prova." (= Quando chegou ao fórum...: temporal). Final: "O servidor saiu cedo para resolver o problema." (= para que pudesse resolver). Concessiva: "Apesar de estar cansado, continuou estudando." (= Embora estivesse cansado). Causal: "Por estar doente, o candidato faltou à prova." (= Porque estava doente). Condicional: construção como "A confirmar os dados..." é menos natural; é mais claro "Se confirmar os dados, o servidor poderá concluir o cadastro."
Adjetiva: "Tenho muitos documentos para analisar." (= que devem ser analisados). "Não havia nada a fazer." (= nada que pudesse ser feito; caracteriza o pronome "nada").

REDUZIDAS DE GERÚNDIO
Temporal: "Chegando ao fórum, o servidor encontrou seus colegas." (= Quando chegou). Causal: "Estando doente, o candidato não compareceu à prova." (= Como estava doente). Condicional: "Mantendo a concentração, o candidato conseguirá resolver as questões." (= Se mantiver a concentração). Concessiva: "Mesmo conhecendo o assunto, o candidato errou a questão." (= Embora conhecesse). Adjetiva: "Os servidores aguardando atendimento devem permanecer na sala." (= que estão aguardando atendimento).
O gerúndio não indica necessariamente simultaneidade: "Sendo aprovado no concurso, o candidato deverá apresentar os documentos." (condição). Não classifique só porque o verbo termina em -ndo: o contexto define o sentido.

REDUZIDAS DE PARTICÍPIO
Temporal: "Encerrada a reunião, os servidores retornaram aos seus setores." (= Quando a reunião foi encerrada). Causal: "Impedido de comparecer, o servidor justificou sua ausência." (= Como estava impedido). Condicional: "Observadas as regras, o procedimento poderá ser realizado." (= Se as regras forem observadas). Concessiva: "Mesmo advertido, o funcionário repetiu o comportamento." (= Embora tivesse sido advertido). Adjetiva: "Os documentos apresentados foram arquivados." (= que foram apresentados).
O particípio concorda com o termo a que se refere: "Encerrada a audiência", "Encerrado o expediente", "Encerradas as atividades", "Encerrados os trabalhos".$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Desenvolver, classificar, reduzida × locução verbal e pontuação', 35, $$COMO DESENVOLVER UMA ORAÇÃO REDUZIDA
1) Identifique a forma nominal. 2) Identifique o sujeito e os termos da oração. 3) Interprete a relação de sentido com a principal. 4) Escolha a conjunção ou o pronome relativo adequado. 5) Passe o verbo para forma conjugada, preservando o sentido.
"Ao terminar a prova, o candidato saiu." → "Quando terminou a prova..." (temporal). "Estando cansado, o servidor foi embora." → "Como estava cansado..." (causal). "Concluída a análise, o processo foi encaminhado." → "Quando a análise foi concluída..." (temporal). "O servidor estudou para compreender a legislação." → "...para que pudesse compreender a legislação." (final). "Mesmo conhecendo as regras, o candidato cometeu erros." → "Embora conhecesse as regras..." (concessiva). Nem sempre há uma única forma de desenvolver; importa preservar a relação de sentido e a correção gramatical.

CLASSIFICAÇÃO
As reduzidas podem ser substantivas, adjetivas ou adverbiais, independentemente da forma nominal. Substantiva: função de substantivo ("É importante estudar."). Adjetiva: caracteriza substantivo ou pronome ("Os documentos apresentados foram analisados."). Adverbial: circunstância em relação à principal ("Ao chegar, iniciou o atendimento."). Quadro de exemplos frequentes (não exaustivo): infinitivo — substantiva ("É necessário estudar."), adjetiva ("Documentos para analisar."), adverbial ("Ao chegar, avise."); gerúndio — adjetiva ("Servidores aguardando atendimento."), adverbial ("Estando doente, faltou."); particípio — adjetiva ("Documentos apresentados."), adverbial ("Encerrada a reunião, saiu.").

REDUZIDA × LOCUÇÃO VERBAL
Locução verbal: auxiliar + principal, uma unidade verbal ("O servidor estava trabalhando." "O candidato vai estudar." "O processo foi analisado."). Oração reduzida: a forma nominal é o núcleo de uma oração subordinada com função própria ("O servidor saiu para resolver o problema." — reduzida de infinitivo final). Comparação: "O servidor está trabalhando." (locução) × "O servidor saiu trabalhando." (pode haver reduzida de gerúndio, conforme análise e contexto); "O candidato vai estudar." (locução) × "O candidato estudou para passar." (reduzida final); "O documento foi analisado." (locução passiva) × "Analisado o documento, o servidor emitiu parecer." (reduzida de particípio). Algumas construções com infinitivo admitem análises diferentes conforme a gramática e o contexto: evite afirmar que todo verbo seguido de infinitivo forma necessariamente locução ou necessariamente duas orações.

PONTUAÇÃO
Segue os princípios das desenvolvidas equivalentes. Anteposta: vírgula ("Encerrada a reunião, todos deixaram a sala." "Ao chegar ao fórum, o candidato apresentou seus documentos."). Intercalada: entre vírgulas ("O servidor, mesmo estando cansado, continuou trabalhando."). Posposta: em geral sem vírgula ("O candidato estudou para conseguir a aprovação."). Adjetiva explicativa: "Os documentos, apresentados ontem, foram arquivados." × restritiva (sem vírgulas): "Os documentos apresentados ontem foram arquivados." A pontuação pode alterar a interpretação, como nas adjetivas desenvolvidas.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Pegadinhas, análise completa e resumo', 15, $$PEGADINHAS
1) Confundir forma nominal com oração reduzida: nem todo infinitivo, gerúndio ou particípio constitui oração subordinada. 2) Confundir locução verbal com oração reduzida ("está trabalhando" × "saiu para trabalhar"). 3) Classificar pelo verbo, sem analisar o sentido ("Estando doente" pode ser causa, condição ou outra relação). 4) Desenvolver sem preservar o sentido ("Embora estivesse cansado" não vira "porque estava cansado"). 5) Esquecer a função sintática: a reduzida pode ser substantiva, adjetiva ou adverbial. 6) Errar a pontuação: antepostas e intercaladas pedem vírgulas.

ANÁLISE COMPLETA
"Ao receber a intimação, o servidor comunicou o ocorrido ao diretor." — "Ao receber a intimação": adverbial temporal reduzida de infinitivo (= Quando recebeu a intimação). "Os documentos enviados pelo setor foram analisados." — "enviados pelo setor": adjetiva reduzida de particípio (= que foram enviados pelo setor). "É fundamental respeitar os prazos processuais." — "respeitar os prazos processuais": substantiva subjetiva reduzida de infinitivo (= É fundamental que os prazos processuais sejam respeitados). "Mesmo conhecendo a legislação, o candidato cometeu um erro." — adverbial concessiva reduzida de gerúndio (= Embora conhecesse a legislação). "Encerrados os trabalhos, o juiz deixou a sala." — adverbial temporal reduzida de particípio (= Quando os trabalhos foram encerrados).

RESUMO
Infinitivo: "Ao chegar, avisou." → "Quando chegou, avisou." Gerúndio: "Estando doente, faltou." → "Porque estava doente, faltou." Particípio: "Encerrada a sessão, saiu." → "Quando a sessão foi encerrada, saiu."$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Classificação das reduzidas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Desenvolvimento, valores semânticos e locução verbal × reduzida.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Classificação, pontuação, intercalação e reescrita com reduzidas.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: valores temporal, concessivo, condicional, causal, final, adjetivas reduzidas, concordância do particípio e infinitivo pessoal.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Reconheço infinitivo, gerúndio e particípio; identifico quando uma forma nominal constitui oração; diferencio reduzidas de desenvolvidas; classifico reduzidas substantivas, adjetivas e adverbiais; desenvolvo uma oração sem alterar seu sentido; diferencio locuções verbais de orações reduzidas; aplico a pontuação. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 34 — valores e funções das conjunções: causa, consequência, condição, concessão, oposição, conclusão e finalidade. É o primeiro módulo da Parte 5 (sintaxe aplicada e construção textual) e retoma os Módulos 29 e 32 com foco em interpretação, substituição de conectivos e reescrita.
Marque este bloco como concluído para fechar o Módulo 33.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Em “Ao terminar a audiência, o juiz deixou a sala”, a oração inicial é:',
   '{"A":"Subordinada substantiva reduzida de infinitivo.","B":"Subordinada adjetiva reduzida de infinitivo.","C":"Subordinada adverbial temporal reduzida de infinitivo.","D":"Coordenada assindética.","E":"Subordinada adverbial causal desenvolvida."}'::jsonb,
   'C', 'Equivale a "Quando terminou a audiência": temporal reduzida de infinitivo.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração subordinada adverbial reduzida de gerúndio com valor causal.',
   '{"A":"Mesmo estudando, o candidato errou.","B":"Estando doente, o servidor não compareceu.","C":"O servidor saiu caminhando.","D":"Os candidatos aguardando atendimento entraram.","E":"O candidato estudou para passar."}'::jsonb,
   'B', '"Estando doente" = "como estava doente".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “Os documentos apresentados serão arquivados”, a expressão “apresentados” corresponde a:',
   '{"A":"Oração subordinada adjetiva reduzida de particípio.","B":"Oração subordinada adverbial temporal.","C":"Oração subordinada substantiva objetiva direta.","D":"Locução verbal.","E":"Oração coordenada explicativa."}'::jsonb,
   'A', 'Equivale a "que foram apresentados" e caracteriza "documentos".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva reduzida de infinitivo.',
   '{"A":"Ao chegar, avise.","B":"É necessário revisar o processo.","C":"Os documentos enviados foram arquivados.","D":"Mesmo cansado, continuou.","E":"Encerrada a sessão, saiu."}'::jsonb,
   'B', '"Revisar o processo" é o sujeito de "é necessário".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'A oração reduzida “Estudando diariamente, o candidato melhorará seu desempenho” pode ser desenvolvida, preservando o sentido, por:',
   '{"A":"Embora estude diariamente, o candidato melhorará seu desempenho.","B":"Se estudar diariamente, o candidato melhorará seu desempenho.","C":"Porque estudou diariamente, o candidato melhorará seu desempenho.","D":"Quando estudou diariamente, o candidato melhorará seu desempenho.","E":"Conforme estudava diariamente, o candidato melhorará seu desempenho."}'::jsonb,
   'B', 'O gerúndio expressa condição para a melhora.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “Encerrada a reunião, os servidores retornaram aos setores”, a oração reduzida expressa:',
   '{"A":"Finalidade.","B":"Comparação.","C":"Tempo.","D":"Condição.","E":"Consequência."}'::jsonb,
   'C', 'Equivale a "Quando a reunião foi encerrada".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que há uma oração subordinada adjetiva reduzida de gerúndio.',
   '{"A":"O candidato vai estudar.","B":"Os servidores aguardando atendimento devem permanecer na sala.","C":"Ao chegar, apresentou os documentos.","D":"É necessário revisar o texto.","E":"Estando cansado, saiu."}'::jsonb,
   'B', '"Aguardando atendimento" caracteriza "servidores" (= que estão aguardando).'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O candidato estudou para conseguir a aprovação”, a oração reduzida é:',
   '{"A":"Substantiva subjetiva.","B":"Adjetiva restritiva.","C":"Adverbial final.","D":"Adverbial causal.","E":"Adverbial concessiva."}'::jsonb,
   'C', '"Para conseguir a aprovação" indica o objetivo.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que a expressão destacada constitui uma locução verbal, e não uma oração reduzida.',
   '{"A":"O servidor saiu para resolver o problema.","B":"O candidato está estudando.","C":"Ao receber o documento, assinou o protocolo.","D":"Encerrada a audiência, deixou a sala.","E":"Mesmo conhecendo a matéria, errou."}'::jsonb,
   'B', '"Está estudando" é auxiliar + gerúndio: locução verbal.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A forma desenvolvida adequada para “Por estar doente, o servidor faltou” é:',
   '{"A":"Embora estivesse doente, o servidor faltou.","B":"Quando estava doente, o servidor faltou.","C":"Porque estava doente, o servidor faltou.","D":"Se estivesse doente, o servidor faltou.","E":"Para que estivesse doente, o servidor faltou."}'::jsonb,
   'C', '"Por estar doente" expressa causa.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “Mesmo advertido, o funcionário repetiu o comportamento”, a oração reduzida é:',
   '{"A":"Adverbial causal.","B":"Adverbial concessiva.","C":"Adverbial final.","D":"Adjetiva restritiva.","E":"Substantiva subjetiva."}'::jsonb,
   'B', 'Equivale a "embora tivesse sido advertido".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o particípio forma uma oração subordinada adverbial condicional.',
   '{"A":"Os documentos analisados foram arquivados.","B":"Encerrada a reunião, todos saíram.","C":"Observadas as regras, o procedimento poderá ser realizado.","D":"O processo foi analisado pelo servidor.","E":"O servidor tinha analisado o processo."}'::jsonb,
   'C', 'Equivale a "Se as regras forem observadas".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “É importante os candidatos estudarem diariamente”, a oração reduzida exerce função de:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Sujeito.","D":"Adjunto adverbial.","E":"Agente da passiva."}'::jsonb,
   'C', 'Equivale a "É importante que os candidatos estudem": sujeito oracional.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'A forma desenvolvida de “Ao receber a intimação, o servidor comunicou o fato” é:',
   '{"A":"Embora recebesse a intimação, comunicou o fato.","B":"Quando recebeu a intimação, comunicou o fato.","C":"Porque recebeu a intimação, comunicou o fato.","D":"Se recebesse a intimação, comunicaria o fato.","E":"Para que recebesse a intimação, comunicou o fato."}'::jsonb,
   'B', '"Ao + infinitivo" indica tempo.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que há oração subordinada adjetiva reduzida de infinitivo.',
   '{"A":"O servidor saiu para trabalhar.","B":"Tenho documentos para analisar.","C":"É necessário estudar.","D":"Ao terminar, saiu.","E":"Por estar cansado, faltou."}'::jsonb,
   'B', '"Para analisar" caracteriza "documentos" (= que devem ser analisados).'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “Chegando ao fórum, o candidato procurou a sala de prova”, o gerúndio expressa:',
   '{"A":"Necessariamente consequência.","B":"Tempo, no contexto apresentado.","C":"Finalidade.","D":"Comparação.","E":"Conformidade."}'::jsonb,
   'B', 'Equivale a "Quando chegou ao fórum".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração reduzida está incorretamente desenvolvida, com alteração do sentido original.',
   '{"A":"Ao chegar, avisou. → Quando chegou, avisou.","B":"Por estar doente, faltou. → Porque estava doente, faltou.","C":"Mesmo cansado, trabalhou. → Embora estivesse cansado, trabalhou.","D":"Para passar, estudou. → Porque passou, estudou.","E":"Encerrada a reunião, saiu. → Quando a reunião foi encerrada, saiu."}'::jsonb,
   'D', '"Para passar" indica finalidade; "porque passou" passa a causa, invertendo a relação.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “Analisado o documento, o servidor emitiu parecer”, a expressão inicial é:',
   '{"A":"Oração subordinada adjetiva reduzida de particípio.","B":"Oração subordinada adverbial reduzida de particípio, com valor temporal.","C":"Oração subordinada substantiva objetiva direta.","D":"Locução verbal na voz passiva.","E":"Oração coordenada conclusiva."}'::jsonb,
   'B', 'Equivale a "Quando o documento foi analisado".'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração reduzida apresenta valor concessivo.',
   '{"A":"Estando doente, faltou.","B":"Ao chegar, avisou.","C":"Mesmo conhecendo a matéria, errou a questão.","D":"Para conseguir aprovação, estudou.","E":"Concluída a análise, publicou o resultado."}'::jsonb,
   'C', '"Mesmo conhecendo" = "embora conhecesse".'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'A frase “Os documentos enviados pelo setor foram analisados” pode ser desenvolvida como:',
   '{"A":"Os documentos que enviaram pelo setor foram analisados.","B":"Os documentos que foram enviados pelo setor foram analisados.","C":"Os documentos porque foram enviados pelo setor foram analisados.","D":"Os documentos embora enviados pelo setor foram analisados.","E":"Os documentos quando enviados pelo setor foram analisados."}'::jsonb,
   'B', 'Adjetiva reduzida de particípio, com sentido passivo.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “É fundamental respeitar os prazos”, a oração reduzida de infinitivo é classificada como:',
   '{"A":"Subordinada substantiva subjetiva.","B":"Subordinada adjetiva restritiva.","C":"Subordinada adverbial temporal.","D":"Subordinada substantiva objetiva indireta.","E":"Coordenada assindética."}'::jsonb,
   'A', 'Equivale a "que os prazos sejam respeitados": sujeito.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração reduzida está corretamente pontuada.',
   '{"A":"Ao terminar a prova o candidato, saiu.","B":"Ao terminar a prova, o candidato saiu.","C":"Ao, terminar a prova o candidato saiu.","D":"O candidato, saiu ao terminar a prova.","E":"O candidato saiu ao, terminar a prova."}'::jsonb,
   'B', 'A reduzida anteposta é seguida de vírgula, sem separar sujeito e verbo.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Os servidores, concluídos os trabalhos, deixaram o prédio”, a expressão intercalada é:',
   '{"A":"Oração reduzida de particípio com valor adverbial temporal.","B":"Oração subordinada substantiva subjetiva.","C":"Oração adjetiva restritiva.","D":"Locução verbal.","E":"Oração coordenada adversativa."}'::jsonb,
   'A', 'Equivale a "quando os trabalhos foram concluídos", isolada por vírgulas.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que a forma nominal não constitui, por si só, uma oração subordinada reduzida.',
   '{"A":"Ao terminar, saiu.","B":"Estando cansado, faltou.","C":"Encerrada a sessão, deixou o local.","D":"O candidato está estudando.","E":"Para conseguir a aprovação, revisou a matéria."}'::jsonb,
   'D', '"Está estudando" é locução verbal.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Considere: “É necessário que os documentos sejam revisados antes de serem arquivados”. A reescrita que utiliza orações reduzidas, preservando o sentido essencial, é:',
   '{"A":"É necessário revisar os documentos antes de arquivá-los.","B":"É necessário que revisar os documentos antes de arquivá-los.","C":"É necessário revisados os documentos antes de arquivá-los.","D":"É necessário revisando os documentos antes de arquivá-los.","E":"É necessário os documentos revisar antes arquivados."}'::jsonb,
   'A', 'Infinitivos: "revisar os documentos" (sujeito) e "antes de arquivá-los" (temporal), com pronome "-los".'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “Ao receber a intimação, o servidor comunicou o fato”, “Ao receber a intimação” tem valor:',
   '{"A":"Temporal.","B":"Causal.","C":"Concessivo.","D":"Final.","E":"Comparativo."}'::jsonb,
   'A', 'Equivale a "Quando recebeu a intimação".'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Mesmo conhecendo a legislação, o candidato cometeu um erro”, a oração reduzida de gerúndio tem valor:',
   '{"A":"Causal.","B":"Condicional.","C":"Concessivo.","D":"Final.","E":"Temporal."}'::jsonb,
   'C', 'Equivale a "embora conhecesse a legislação".'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “Observadas as regras, o procedimento poderá ser realizado”, a oração reduzida de particípio tem valor:',
   '{"A":"Causal.","B":"Condicional.","C":"Concessivo.","D":"Final.","E":"Comparativo."}'::jsonb,
   'B', 'Equivale a "se as regras forem observadas".'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “Tenho muitos documentos para analisar”, a oração “para analisar” é:',
   '{"A":"Adverbial final reduzida de infinitivo.","B":"Adjetiva reduzida de infinitivo.","C":"Substantiva subjetiva.","D":"Substantiva objetiva direta.","E":"Locução verbal."}'::jsonb,
   'B', 'Caracteriza "documentos" (= que devem ser analisados).'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “Não havia nada a fazer”, a expressão “a fazer” é:',
   '{"A":"Oração adverbial temporal.","B":"Oração adjetiva reduzida de infinitivo.","C":"Locução verbal.","D":"Oração substantiva subjetiva.","E":"Oração coordenada."}'::jsonb,
   'B', 'Caracteriza o pronome "nada" (= nada que pudesse ser feito).'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Impedido de comparecer, o servidor justificou sua ausência”, a oração reduzida de particípio tem valor:',
   '{"A":"Causal.","B":"Concessivo.","C":"Final.","D":"Temporal.","E":"Condicional."}'::jsonb,
   'A', 'Equivale a "como estava impedido de comparecer".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'A forma desenvolvida de “Os servidores aguardando atendimento devem permanecer na sala” é:',
   '{"A":"Os servidores quando aguardam atendimento devem permanecer na sala.","B":"Os servidores que estão aguardando atendimento devem permanecer na sala.","C":"Os servidores embora aguardem atendimento devem permanecer na sala.","D":"Os servidores porque aguardam atendimento devem permanecer na sala.","E":"Os servidores se aguardam atendimento devem permanecer na sala."}'::jsonb,
   'B', 'Adjetiva reduzida de gerúndio: "que estão aguardando".'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Encerrados os trabalhos, o juiz deixou a sala”, o particípio “Encerrados” concorda com:',
   '{"A":"O juiz.","B":"Os trabalhos.","C":"A sala.","D":"O verbo “deixou”.","E":"Nenhum termo."}'::jsonb,
   'B', 'O particípio concorda com o termo a que se refere: "os trabalhos".'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “Os documentos, apresentados ontem, foram arquivados”, as vírgulas indicam que a expressão “apresentados ontem” tem valor:',
   '{"A":"Restritivo.","B":"Explicativo.","C":"Conclusivo.","D":"Condicional.","E":"Concessivo."}'::jsonb,
   'B', 'Isolada por vírgulas, acrescenta informação sobre os documentos.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “É importante os candidatos estudarem diariamente”, a forma “estudarem” é:',
   '{"A":"Infinitivo pessoal.","B":"Gerúndio.","C":"Particípio.","D":"Presente do indicativo.","E":"Futuro do subjuntivo."}'::jsonb,
   'A', 'É infinitivo pessoal, com sujeito próprio: "os candidatos".'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O servidor saiu para resolver o problema”, a oração reduzida expressa:',
   '{"A":"Causa.","B":"Finalidade.","C":"Concessão.","D":"Tempo.","E":"Comparação."}'::jsonb,
   'B', '"Para resolver o problema" indica o objetivo da saída.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'A forma desenvolvida de “Concluída a análise, o processo foi encaminhado” é:',
   '{"A":"Embora a análise tenha sido concluída, o processo foi encaminhado.","B":"Quando a análise foi concluída, o processo foi encaminhado.","C":"Porque a análise foi concluída, o processo foi encaminhado.","D":"Se a análise fosse concluída, o processo foi encaminhado.","E":"Para que a análise fosse concluída, o processo foi encaminhado."}'::jsonb,
   'B', 'Particípio com valor temporal.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
