-- TJSP — Bloco I (Língua Portuguesa) — Módulo 15: sintaxe do período composto (coordenação, subordinação, conjunções e orações reduzidas).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 15 (Módulo 15).
delete from days where track = 'tjsp' and week = 101 and day_number = 15;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 15, 'Sintaxe do período composto: orações coordenadas e subordinadas, conjunções e orações reduzidas')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Período simples e composto, coordenação × subordinação e orações coordenadas', 30, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra identificação e classificação de orações, diferença entre coordenação e subordinação, orações substantivas, adjetivas e adverbiais, valor semântico das conjunções, oração adjetiva restritiva × explicativa, orações reduzidas, relação entre sintaxe, pontuação e sentido, e reescrita sem alteração de significado.

PERÍODO SIMPLES E COMPOSTO
Simples: uma só oração, em torno de um único verbo ou locução verbal ("O candidato estudou bastante durante a noite."). Composto: duas ou mais orações ("O candidato estudou e conseguiu aprovação." "Quando cheguei, a prova já havia começado." "Espero que você consiga a aprovação." "O servidor informou que o sistema estava indisponível.").
Como contar orações: localize verbos e locuções verbais. "O servidor informou que o sistema estava funcionando corretamente." (informou; estava funcionando = 2 orações). "O servidor informou que o sistema poderia estar funcionando corretamente." (poderia estar funcionando é uma só locução verbal = ainda 2 orações). Não conte formas verbais mecanicamente: "estava estudando", "havia chegado" e "poderá realizar" costumam formar uma só oração.

COORDENAÇÃO E SUBORDINAÇÃO
Coordenação: orações sintaticamente independentes; uma não exerce função dentro da outra ("O candidato estudou e foi aprovado."). Subordinação: uma oração depende sintaticamente da outra e exerce função nela ("Espero que você seja aprovado." — a subordinada completa o verbo "espero": objeto direto).
Comparação: na coordenação, as orações são independentes e uma não exerce função na outra; pode haver ou não conjunção. Na subordinação, há dependência: a subordinada integra ou modifica a principal. Dica: a coordenação costuma estabelecer relações de adição, oposição, alternância, conclusão e explicação; a subordinação, relações substantivas, adjetivas e adverbiais.

ORAÇÕES COORDENADAS
Assindéticas: sem conjunção ("Cheguei, sentei, comecei a estudar." "O candidato leu o edital, organizou o cronograma, iniciou a preparação."). Sindéticas: introduzidas por conjunção coordenativa, de cinco tipos.
Aditiva (adição): e, nem, não só... mas também, não apenas... como também, bem como — "O candidato estudou e resolveu exercícios." "O servidor não compareceu nem justificou a ausência."
Adversativa (oposição): mas, porém, contudo, todavia, entretanto, no entanto — "Estudou bastante, mas não conseguiu aprovação." "O servidor estava preparado, porém ficou nervoso."
Alternativa (alternância, escolha): ou, ou... ou, ora... ora, quer... quer, seja... seja — "Ou você estuda, ou não alcançará seu objetivo." "Ora trabalha, ora estuda."
Conclusiva (conclusão): portanto, logo, por isso, assim, então, por conseguinte — "Estudou bastante, portanto está preparado." "O prazo terminou, logo o sistema foi encerrado." ("Logo" pode ter outros valores; considere o sentido.)
Explicativa (justificativa de afirmação, ordem ou pedido): porque, que, pois — "Não saia, porque está chovendo." "Estude, pois a prova está próxima." "Venha logo, que precisamos conversar."
Exemplo completo: "O candidato estudou muito, mas não conseguiu aprovação, portanto decidiu revisar os conteúdos, pois identificou algumas dificuldades." (mas: adversativa; portanto: conclusiva; pois: explicativa).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Orações subordinadas substantivas', 30, $$O QUE SÃO
Orações que exercem funções de substantivo na principal: sujeito, objeto direto, objeto indireto, complemento nominal, predicativo do sujeito e aposto. Geralmente introduzidas pelas conjunções integrantes "que" e "se" ("Espero que você passe." "Não sei se ele virá."). Técnica: substitua a oração por "isso" — "Espero isso." (objeto direto).

SUBJETIVA (SUJEITO)
"É necessário que você estude." (o que é necessário? que você estude). "Convém que todos compareçam." "É importante que o candidato revise a matéria." "Foi divulgado que a prova será adiada." Estruturas comuns: é necessário que, é importante que, é fundamental que, convém que, parece que, foi anunciado que. Não confunda com objetiva direta: "É necessário que você estude." (subjetiva) × "Desejo que você estude." (objetiva direta).

OBJETIVA DIRETA
"Espero que você seja aprovado." "Desejo que todos compareçam." "O diretor informou que a reunião foi cancelada." "A comissão confirmou que o resultado será publicado." (informou o quê?).

OBJETIVA INDIRETA
Completa verbo que exige preposição: "Necessito de que você me ajude." "Insisto em que todos participem." "O servidor lembrou-se de que havia um prazo."

COMPLETIVA NOMINAL
Complemento nominal: completa um nome. "Tenho certeza de que você conseguirá." "Existe necessidade de que todos compareçam." "Estou convencido de que a decisão foi correta." Diferença: "Necessito de que você venha." (objetiva indireta: completa o verbo) × "Tenho necessidade de que você venha." (completiva nominal: completa o substantivo).

PREDICATIVA
Predicativo do sujeito: "A verdade é que ele não estudou." "Meu desejo é que todos sejam aprovados." "A questão é que precisamos revisar o conteúdo."

APOSITIVA
Aposto: "Tenho apenas um desejo: que você seja aprovado." "Só peço uma coisa: que respeitem as regras." "O diretor fez uma recomendação: que todos chegassem cedo."

QUADRO
Subjetiva: sujeito ("É importante que estude."). Objetiva direta: objeto direto ("Espero que passe."). Objetiva indireta: objeto indireto ("Insisto em que venha."). Completiva nominal: complemento nominal ("Tenho certeza de que virá."). Predicativa: predicativo ("A verdade é que ele saiu."). Apositiva: aposto ("Só quero isto: que vença.").
Macete com "isso": "Isso é necessário." (sujeito); "Espero isso." (OD); "Preciso disso." (OI); "Tenho certeza disso." (complemento nominal); "Meu desejo é isso." (predicativo); "Tenho um desejo: isso." (aposto). O macete ajuda, mas observe também a estrutura da principal.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Orações subordinadas adjetivas e adverbiais', 35, $$ORAÇÕES SUBORDINADAS ADJETIVAS
Exercem função semelhante à de adjetivo, caracterizando ou especificando um substantivo ou pronome da principal; introduzidas por pronomes relativos (que, quem, o qual, a qual, os quais, as quais, cujo, onde). "O candidato que estudou foi aprovado." (equivale a "O candidato estudioso...").
Restritiva: restringe o sentido do antecedente; sem vírgulas. "Os candidatos que estudaram foram aprovados." (só os que estudaram). "Os servidores que chegaram atrasados foram advertidos." Explicativa: acrescenta informação sem restringir; entre vírgulas. "Os candidatos, que estudaram bastante, foram aprovados." (todos os mencionados estudaram bastante). "Os servidores, que estavam presentes, assinaram a ata." Compare: "Os servidores que estudaram foram aprovados." (delimita o grupo) × "Os servidores, que estudaram, foram aprovados." (explicação sobre os servidores mencionados). A vírgula muda o sentido.
Relativos: que ("O livro que comprei é excelente."), quem com preposição ("O servidor a quem entreguei o documento saiu."), cujo — posse, sem artigo depois ("O candidato cujo documento foi perdido solicitou ajuda."), onde — lugar ("A cidade onde nasci é tranquila."), aonde — movimento com "a" ("A cidade aonde iremos fica distante.").

ORAÇÕES SUBORDINADAS ADVERBIAIS
Exercem função de adjunto adverbial da principal, expressando circunstâncias. Nove tipos.
Causal (motivo): porque, como, já que, visto que, uma vez que, porquanto — "O candidato foi aprovado porque estudou." "Como estava doente, o servidor faltou." "Não compareceu, já que estava viajando."
Consecutiva (consequência): que (com tão, tanto, tal, tamanho), de modo que, de forma que, de sorte que — "Estudou tanto que conseguiu aprovação." "A prova estava tão difícil que muitos candidatos desistiram." Compare: causal ("Não foi à prova porque estava doente.") × consecutiva ("Estava tão doente que não foi à prova.").
Condicional: se, caso, desde que, contanto que, a menos que, salvo se — "Se estudar, será aprovado." "Caso precise, procure ajuda." "Desde que cumpra os requisitos, poderá participar."
Concessiva (oposição que não impede o fato principal): embora, ainda que, mesmo que, apesar de que, conquanto, se bem que — "Embora estivesse cansado, continuou estudando." "Mesmo que a prova seja difícil, não desista." Compare: "Embora estivesse cansado, estudou." (concessão) × "Porque estava cansado, não estudou." (causa).
Comparativa: como, que/do que (com mais, menos), tão... quanto — "Ele estuda mais do que o irmão." "O candidato é tão dedicado quanto o colega." "O servidor trabalha como seu antecessor trabalhava."
Conformativa (conformidade): conforme, como, segundo, consoante — "Fiz o trabalho conforme foi solicitado." "Segundo informou a comissão, o resultado será divulgado amanhã." "O documento foi elaborado como determina a legislação."
Final (finalidade): para que, a fim de que (e, em certos usos literários, porque) — "Estudou para que fosse aprovado." "O servidor explicou novamente a fim de que todos compreendessem."
Proporcional: à medida que, à proporção que, quanto mais... mais, quanto menos... menos — "À medida que estudava, aprendia mais." "Quanto mais praticava, melhor resolvia as questões."
Temporal: quando, enquanto, assim que, logo que, depois que, antes que, mal — "Quando chegou, a prova já havia começado." "Enquanto estudava, fazia anotações." "Assim que terminou a prova, saiu da sala." "Mal chegou, recebeu a notícia."
Quadro: causal (porque, já que, visto que); consecutiva (tão... que); condicional (se, caso, desde que); concessiva (embora, ainda que, mesmo que); comparativa (como, mais que, menos que); conformativa (conforme, segundo, como); final (para que, a fim de que); proporcional (à medida que, quanto mais); temporal (quando, enquanto, assim que).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Conjunções de sentidos múltiplos, orações reduzidas, pontuação e método de análise', 30, $$UMA MESMA CONJUNÇÃO, VALORES DIFERENTES
Porque: causa ("O candidato faltou porque estava doente.") ou explicação ("Não falte, porque a prova é importante."). Como: causa ("Como estava cansado, foi dormir."), comparação ("Ele trabalha como o irmão.") ou conformidade ("Fiz tudo como você orientou."). Que: explicativa ("Estude, que a prova está próxima."), consecutiva ("Estava tão cansado que dormiu imediatamente."), integrante ("Espero que você passe.") ou pronome relativo ("O livro que comprei é excelente."). Se: condição ("Se estudar, será aprovado."), conjunção integrante ("Não sei se ele virá."), índice de indeterminação ("Precisa-se de funcionários.") ou partícula apassivadora ("Vendem-se apartamentos."). Pois: explicação ("Não saia, pois está chovendo.") ou conclusão, deslocado ("Estudou bastante; será, pois, aprovado.").
Estratégia: pergunte (1) que relação existe entre as orações; (2) se a segunda explica, causa, conclui ou contrasta com a primeira; (3) se a conjunção está em seu sentido mais comum ou em outro contexto. A classificação depende da relação semântica e sintática, não só da palavra isolada.

ORAÇÕES REDUZIDAS
Subordinadas com verbo em forma nominal (infinitivo, gerúndio ou particípio), em geral sem conjunção subordinativa nem pronome relativo. "Ao chegar, avise-me." (desenvolvida: "Quando chegar, avise-me." — reduzida de infinitivo, temporal).
De infinitivo: "É importante estudar." (= É importante que você estude); "Ao terminar a prova, saia da sala." (= Quando terminar...); "Para conseguir aprovação, é necessário estudar." (= Para que consiga...). De gerúndio: "Estudando diariamente, o candidato melhorará seu desempenho." (= Se estudar diariamente...); "Chegando ao tribunal, procure a secretaria." (= Quando chegar...); "O servidor saiu, deixando os documentos sobre a mesa." (= e deixou). O sentido exato vem do contexto. De particípio: "Encerrada a reunião, todos saíram." (= Quando a reunião foi encerrada...); "Terminada a prova, os candidatos deixaram a sala."; "Publicado o edital, iniciou-se o prazo de inscrição." (= Depois que o edital foi publicado...).

PONTUAÇÃO NO PERÍODO COMPOSTO
Coordenadas assindéticas: separadas por vírgula ("O candidato leu o edital, organizou o material, iniciou os estudos."). Vírgula antes de conjunções adversativas e conclusivas ("Estudou bastante, mas não foi aprovado." "O prazo terminou, portanto o sistema foi encerrado." "A prova foi difícil, contudo o candidato resolveu as questões."). Adverbiais antes da principal: vírgula ("Quando chegou, encontrou a sala vazia." "Embora estivesse cansado, continuou estudando." "Se você estudar, terá melhores resultados."); depois da principal, a vírgula pode ser dispensada ("Terá melhores resultados se estudar."). Adjetivas: restritiva sem vírgulas; explicativa entre vírgulas ("Os servidores que foram convocados deverão comparecer." × "Os servidores, que foram convocados, deverão comparecer."). Substantivas: em regra, sem vírgula separando a oração do termo regente ("Espero que você seja aprovado." "É necessário que todos compareçam." "Tenho certeza de que ele virá.").

MÉTODO DE ANÁLISE EM CINCO PASSOS
1) Localize verbos e locuções verbais. 2) Separe as orações. 3) Identifique a principal. 4) Classifique as subordinadas. 5) Observe pontuação e sentido. Exemplo: "Quando o servidor chegou, percebeu que o sistema estava indisponível." — verbos: chegou, percebeu, estava indisponível. Orações: (1) Quando o servidor chegou; (2) Percebeu; (3) que o sistema estava indisponível. Principal: percebeu. Subordinadas: temporal (adverbial) e objetiva direta (substantiva). A temporal vem deslocada, com vírgula.

QUADRO GERAL
Coordenadas: assindética (sem conjunção); aditiva, adversativa, alternativa, conclusiva, explicativa. Substantivas: subjetiva, objetiva direta, objetiva indireta, completiva nominal, predicativa, apositiva. Adjetivas: restritiva, explicativa. Adverbiais: causal, consecutiva, condicional, concessiva, comparativa, conformativa, final, proporcional, temporal.

ONDE MAIS SE ERRA
Subjetiva × objetiva direta (sujeito ou complemento do verbo). Objetiva indireta × completiva nominal (complemento de verbo ou de nome). Adjetiva restritiva × explicativa (vírgulas e sentido). Causal × explicativa (motivo do fato × justificativa de afirmação). Causal × concessiva (motivo × obstáculo que não impede). Final × consecutiva (objetivo × resultado). Temporal × proporcional (momento × evolução simultânea). Conjunção integrante × pronome relativo (introduz substantiva × retoma antecedente).$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Coordenação e subordinação', 8, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Orações subordinadas substantivas', 8, $$Use o macete do "isso".$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Orações adjetivas e adverbiais', 8, $$Restritiva × explicativa e valores das adverbiais.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Conjunções, reduzidas e pontuação', 8, $$Valor da conjunção no contexto, formas nominais e vírgulas.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: aditiva, alternativa, subjetiva, objetivas, completiva nominal, apositiva, consecutiva, conformativa, comparativa, reduzidas e pronome relativo.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'O que saber de memória, plano de revisão e próximo módulo', 8, $$O QUE VOCÊ DEVE SABER DE MEMÓRIA
Identificar período simples e composto; diferenciar coordenação de subordinação; reconhecer os cinco tipos de coordenadas sindéticas; classificar as seis substantivas; diferenciar adjetiva restritiva de explicativa; identificar os nove tipos de adverbiais; reconhecer reduzidas de infinitivo, gerúndio e particípio; identificar o valor de conjunções com mais de um sentido; aplicar as regras básicas de vírgula entre orações.

REVISÃO EM CINCO DIAS
Dia 1: coordenação e subordinação; os cinco tipos de coordenadas. Dia 2: substantivas e suas seis classificações. Dia 3: adjetivas e adverbiais. Dia 4: conjunções, reduzidas e pontuação. Dia 5: refazer as 20 questões sem consultar. Meta: pelo menos 16 acertos em 20; se errar classificações, volte ao quadro geral. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 16 — interpretação de textos e compreensão textual, em aprofundamento voltado à banca: compreensão e interpretação, explícito e implícito, inferência e pressupostos, tema e ideia central, tese e argumentos, ponto de vista, fato e opinião, ironia e humor, relações lógico-discursivas, reescrita e equivalência de sentido, ambiguidade e estratégias para textos longos. Retoma o Módulo 11.
Marque este bloco como concluído para fechar o Módulo 15.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um período composto por coordenação.',
   '{"A":"Espero que você consiga a aprovação.","B":"Quando chegou, encontrou a sala vazia.","C":"O candidato estudou e resolveu os exercícios.","D":"É necessário que todos compareçam.","E":"O servidor informou que o sistema estava indisponível."}'::jsonb,
   'C', 'As duas orações são independentes, ligadas pela aditiva "e". As demais têm oração subordinada (substantiva ou adverbial).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O candidato estudou bastante, mas não conseguiu aprovação”, a oração introduzida por “mas” é coordenada sindética:',
   '{"A":"Aditiva.","B":"Adversativa.","C":"Alternativa.","D":"Conclusiva.","E":"Explicativa."}'::jsonb,
   'B', '"Mas" expressa oposição entre estudar bastante e não ser aprovado.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração coordenada sindética apresenta valor conclusivo.',
   '{"A":"Estude, pois a prova está próxima.","B":"Não compareceu, mas justificou a ausência.","C":"O prazo terminou, portanto o sistema foi encerrado.","D":"Ou você estuda, ou será prejudicado.","E":"Chegou cedo e organizou os documentos."}'::jsonb,
   'C', '"Portanto" introduz conclusão. A é explicativa; B, adversativa; D, alternativa; E, aditiva.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “Não saia, porque está chovendo”, a oração introduzida por “porque” apresenta valor:',
   '{"A":"Conclusivo.","B":"Adversativo.","C":"Explicativo.","D":"Alternativo.","E":"Aditivo."}'::jsonb,
   'C', 'Justifica uma ordem ("não saia"): coordenada sindética explicativa.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre oração coordenada assindética.',
   '{"A":"O candidato estudou e passou.","B":"Embora estivesse cansado, continuou estudando.","C":"Cheguei, sentei, comecei a prova.","D":"Espero que você consiga.","E":"Quando chegou, encontrou o diretor."}'::jsonb,
   'C', 'As orações estão justapostas, sem conjunção.'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Em “É importante que todos estudem”, a oração “que todos estudem” é subordinada substantiva:',
   '{"A":"Objetiva direta.","B":"Objetiva indireta.","C":"Subjetiva.","D":"Completiva nominal.","E":"Predicativa."}'::jsonb,
   'C', '"O que é importante? Que todos estudem": a oração é sujeito.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Em “Espero que você seja aprovado”, a oração subordinada exerce função de:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'B', 'Quem espera, espera algo: objeto direto (objetiva direta).'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva objetiva indireta.',
   '{"A":"Desejo que você passe.","B":"É necessário que todos estudem.","C":"Insisto em que você participe.","D":"A verdade é que ele saiu.","E":"Tenho certeza de que você virá."}'::jsonb,
   'C', '"Insistir" exige "em": a oração completa o verbo e é objeto indireto. A: OD; B: subjetiva; D: predicativa; E: completiva nominal.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Em “Tenho certeza de que ele será aprovado”, a oração destacada é subordinada substantiva:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Completiva nominal.","E":"Apositiva."}'::jsonb,
   'D', 'Completa o sentido do substantivo "certeza": completiva nominal.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva predicativa.',
   '{"A":"Espero que você compareça.","B":"É importante que todos estudem.","C":"A verdade é que precisamos revisar.","D":"Tenho necessidade de que ele venha.","E":"O diretor informou que haverá reunião."}'::jsonb,
   'C', 'A oração é predicativo do sujeito "a verdade". A e E: objetivas diretas; B: subjetiva; D: completiva nominal.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Em “Os candidatos que estudaram foram aprovados”, a oração “que estudaram” é:',
   '{"A":"Subordinada substantiva subjetiva.","B":"Subordinada adjetiva restritiva.","C":"Subordinada adjetiva explicativa.","D":"Subordinada adverbial causal.","E":"Coordenada sindética explicativa."}'::jsonb,
   'B', 'Sem vírgulas, restringe o grupo dos candidatos: adjetiva restritiva.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada adjetiva é explicativa.',
   '{"A":"Os alunos que estudaram passaram.","B":"Os servidores que chegaram cedo participaram.","C":"Os candidatos, que estavam preparados, iniciaram a prova.","D":"Os livros que comprei chegaram.","E":"Os processos que foram analisados foram arquivados."}'::jsonb,
   'C', 'A oração está entre vírgulas e apenas acrescenta uma explicação: explicativa.'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Em “Embora estivesse cansado, o candidato continuou estudando”, a oração inicial é subordinada adverbial:',
   '{"A":"Causal.","B":"Condicional.","C":"Concessiva.","D":"Consecutiva.","E":"Temporal."}'::jsonb,
   'C', '"Embora" expressa obstáculo que não impede o fato principal: concessiva.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração subordinada adverbial apresenta valor de finalidade.',
   '{"A":"Estudou porque desejava aprovação.","B":"Estudou para que fosse aprovado.","C":"Estudou embora estivesse cansado.","D":"Estudou quando chegou em casa.","E":"Estudou tanto que conseguiu aprovação."}'::jsonb,
   'B', '"Para que fosse aprovado" indica a finalidade. A: causal; C: concessiva; D: temporal; E: consecutiva.'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Em “À medida que estudava, compreendia melhor o conteúdo”, a oração inicial é subordinada adverbial:',
   '{"A":"Temporal.","B":"Causal.","C":"Proporcional.","D":"Comparativa.","E":"Conformativa."}'::jsonb,
   'C', '"À medida que" indica fatos que evoluem juntos: proporcional.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Em “Como estava doente, o servidor não compareceu”, a conjunção “como” expressa:',
   '{"A":"Comparação.","B":"Conformidade.","C":"Causa.","D":"Consequência.","E":"Finalidade."}'::jsonb,
   'C', 'A oração apresenta o motivo da ausência: causal.'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Em “Não sei se o candidato comparecerá”, a oração introduzida por “se” é subordinada substantiva:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Completiva nominal.","E":"Apositiva."}'::jsonb,
   'B', 'Quem não sabe, não sabe algo: a oração completa "sei" sem preposição (objetiva direta).'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma oração reduzida de gerúndio.',
   '{"A":"Quando chegou, encontrou a sala vazia.","B":"Estudando diariamente, o candidato melhorará seu desempenho.","C":"Terminada a prova, os candidatos saíram.","D":"Espero que você seja aprovado.","E":"Embora estivesse cansado, continuou estudando."}'::jsonb,
   'B', '"Estudando diariamente" tem o verbo no gerúndio. C é reduzida de particípio.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação está adequada e a oração adjetiva é explicativa.',
   '{"A":"Os candidatos que estudaram, foram aprovados.","B":"Os servidores que chegaram cedo, participaram da reunião.","C":"Os candidatos, que estavam preparados, iniciaram a prova.","D":"Os documentos, que foram entregues ontem foram analisados.","E":"Os funcionários, que trabalham no setor chegaram cedo."}'::jsonb,
   'C', 'A explicativa vem isolada por duas vírgulas. Em A e B, a vírgula separa sujeito e verbo; em D e E falta uma das vírgulas.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Analise: “Quando terminou a prova, o candidato entregou o cartão-resposta e saiu da sala.” Assinale a alternativa correta.',
   '{"A":"“Quando terminou a prova” é oração subordinada substantiva.","B":"“O candidato entregou o cartão-resposta” é oração subordinada adverbial.","C":"“Quando terminou a prova” é oração subordinada adverbial temporal.","D":"“E saiu da sala” é oração subordinada substantiva objetiva direta.","E":"O período é simples."}'::jsonb,
   'C', '"Quando terminou a prova" indica o momento: adverbial temporal. O período tem três orações; as duas últimas são coordenadas entre si.'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Em “O servidor não compareceu nem justificou a ausência”, a oração “nem justificou a ausência” é coordenada sindética:',
   '{"A":"Adversativa.","B":"Aditiva.","C":"Alternativa.","D":"Conclusiva.","E":"Explicativa."}'::jsonb,
   'B', '"Nem" soma uma negação a outra: aditiva.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Em “Ou você estuda, ou será prejudicado”, a oração coordenada é:',
   '{"A":"Alternativa.","B":"Aditiva.","C":"Adversativa.","D":"Conclusiva.","E":"Explicativa."}'::jsonb,
   'A', '"Ou... ou" indica alternância ou escolha.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Em “Foi divulgado que a prova será adiada”, a oração “que a prova será adiada” é subordinada substantiva:',
   '{"A":"Objetiva direta.","B":"Subjetiva.","C":"Predicativa.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'B', 'O que foi divulgado? Que a prova será adiada: a oração é sujeito de "foi divulgado".'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Em “O servidor lembrou-se de que havia um prazo”, a oração “de que havia um prazo” é subordinada substantiva:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Objetiva indireta.","D":"Completiva nominal.","E":"Predicativa."}'::jsonb,
   'C', '"Lembrar-se" exige "de": a oração completa o verbo como objeto indireto.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta oração subordinada substantiva completiva nominal.',
   '{"A":"Necessito de que você me ajude.","B":"Insisto em que todos participem.","C":"Existe necessidade de que todos compareçam.","D":"É necessário que todos compareçam.","E":"Desejo que todos compareçam."}'::jsonb,
   'C', 'A oração completa o substantivo "necessidade". A e B: objetivas indiretas; D: subjetiva; E: objetiva direta.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Em “Só peço uma coisa: que respeitem as regras”, a oração “que respeitem as regras” é subordinada substantiva:',
   '{"A":"Subjetiva.","B":"Objetiva direta.","C":"Predicativa.","D":"Apositiva.","E":"Completiva nominal."}'::jsonb,
   'D', 'A oração explica o conteúdo do termo "uma coisa": apositiva.'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Em “Estava tão doente que não foi à prova”, a oração “que não foi à prova” é subordinada adverbial:',
   '{"A":"Causal.","B":"Consecutiva.","C":"Final.","D":"Concessiva.","E":"Condicional."}'::jsonb,
   'B', '"Tão... que" expressa consequência.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Em “Fiz o trabalho conforme foi solicitado”, a oração “conforme foi solicitado” é subordinada adverbial:',
   '{"A":"Conformativa.","B":"Causal.","C":"Temporal.","D":"Proporcional.","E":"Concessiva."}'::jsonb,
   'A', '"Conforme" expressa conformidade.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'Em “Ele estuda mais do que o irmão”, a oração (elíptica) “do que o irmão [estuda]” é subordinada adverbial:',
   '{"A":"Comparativa.","B":"Consecutiva.","C":"Final.","D":"Temporal.","E":"Condicional."}'::jsonb,
   'A', 'Estabelece comparação com "mais... do que".'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Em “Terminada a prova, os candidatos saíram”, a oração reduzida “Terminada a prova” é de:',
   '{"A":"Infinitivo.","B":"Gerúndio.","C":"Particípio.","D":"Pretérito.","E":"Futuro."}'::jsonb,
   'C', '"Terminada" é particípio; equivale a "Quando a prova terminou".'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Em “Ao chegar, avise-me”, a oração reduzida de infinitivo “Ao chegar” equivale a “Quando chegar” e tem valor:',
   '{"A":"Causal.","B":"Temporal.","C":"Concessivo.","D":"Final.","E":"Condicional."}'::jsonb,
   'B', 'Indica o momento em que se deve avisar: valor temporal.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'Em “O livro que comprei é excelente”, a palavra “que” é:',
   '{"A":"Conjunção integrante.","B":"Pronome relativo.","C":"Conjunção consecutiva.","D":"Conjunção explicativa.","E":"Advérbio."}'::jsonb,
   'B', '"Que" retoma "livro" e introduz oração adjetiva: pronome relativo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
