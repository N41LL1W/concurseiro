-- TJSP — Bloco I (Língua Portuguesa) — Módulo 10: pontuação (vírgula, ponto e vírgula, dois-pontos, travessão e demais sinais).
-- O texto original não trazia exercícios; as 30 questões abaixo foram criadas para o módulo (gabarito conferido).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 10 (Módulo 10).
delete from days where track = 'tjsp' and week = 101 and day_number = 10;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 10, 'Pontuação: emprego da vírgula e demais sinais de pontuação')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Vírgula I: o que não separar, enumeração, vocativo, aposto e expressões explicativas', 35, $$FUNÇÃO DA PONTUAÇÃO
Organiza as ideias do texto, estabelece relações entre as orações e indica pausas, entonação e sentido. Principais sinais: ponto-final (.), vírgula (,), ponto e vírgula (;), dois-pontos (:), interrogação (?), exclamação (!), reticências (...), travessão (—), parênteses ( ) e aspas (“ ”). A vírgula é especialmente importante porque aparece com muita frequência nas provas.

REGRA FUNDAMENTAL: NÃO SEPARAR SUJEITO E VERBO
Nunca separe o sujeito do verbo por vírgula, a menos que haja uma intercalação isolada por um par de vírgulas. Errado: "Os candidatos aprovados, serão convocados." Certo: "Os candidatos aprovados serão convocados." Errado: "A documentação apresentada pelos candidatos, foi analisada." Errado: "O servidor responsável pelo atendimento, encaminhou o processo." Mesmo com sujeito longo, não há vírgula entre ele e o verbo. Pegadinha: "A quantidade de candidatos inscritos no concurso, aumentou significativamente." — a vírgula separa indevidamente sujeito e verbo.

NÃO SEPARAR O VERBO DE SEUS COMPLEMENTOS
Errado: "O servidor entregou, os documentos." "A comissão informou, aos candidatos o resultado." "O candidato necessita, de preparação adequada." Certo: sem vírgula. Se houver termo intercalado, ele é isolado por um par de vírgulas: "O servidor entregou, após a conferência, os documentos."

ENUMERAÇÃO
Vírgula separa os elementos de uma lista: "O candidato estudou Português, Matemática, Informática e Direito Constitucional." "O servidor analisou o processo, conferiu os dados, registrou as informações e encaminhou o documento." Normalmente não há vírgula antes do último elemento ligado por "e".

VOCATIVO
Termo usado para chamar ou interpelar alguém; é isolado por vírgula(s). No início: vírgula depois — "Candidato, apresente seus documentos." No meio: vírgulas antes e depois — "Apresente, candidato, seus documentos." No fim: vírgula antes — "Precisamos conversar, senhor diretor." O vocativo não é o sujeito: "João, apresente o documento." (vocativo) × "João apresentou o documento." (sujeito).

APOSTO EXPLICATIVO
Termo que explica, esclarece ou identifica outro; geralmente fica entre vírgulas: "Brasília, capital do Brasil, foi inaugurada em 1960." "Machado de Assis, importante escritor brasileiro, escreveu diversas obras." "O TJSP, Tribunal de Justiça de São Paulo, possui grande importância no Poder Judiciário."

EXPRESSÕES EXPLICATIVAS E CORRETIVAS
Isto é, ou seja, por exemplo, a saber, aliás, melhor dizendo, ou melhor: "O candidato, isto é, o responsável pela inscrição, deverá apresentar os documentos." "O servidor, ou melhor, o chefe do setor, autorizou o procedimento." "Todos foram convocados, ou seja, ninguém ficou de fora."

QUANDO NÃO USAR A VÍRGULA — QUADRO
Sujeito e verbo ("O candidato, chegou."). Verbo e objeto ("Entregou, o documento."). Verbo e complemento ("Necessita, de ajuda."). Nome e complemento ("A necessidade, de recursos."). Oração restritiva ("Os candidatos, que estudaram foram aprovados."). Atenção: expressões intercaladas, apostos e vocativos podem exigir vírgulas mesmo entre termos que normalmente não se separam.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Vírgula II: adjunto adverbial, coordenadas, subordinadas, restritiva × explicativa, "e", "pois" e mudança de sentido', 45, $$ADJUNTO ADVERBIAL DESLOCADO
Termo que indica circunstância (tempo, lugar, modo, causa, finalidade, intensidade) deslocado para o início pode ser separado por vírgula: "Durante a manhã, os candidatos realizaram a prova." "Em razão do atraso, a reunião foi cancelada." "Naquele momento, o servidor percebeu o erro." "Com bastante atenção, o candidato resolveu a questão." Quando o adjunto é curto, a vírgula é facultativa: "Hoje estudarei Português." / "Hoje, estudarei Português." Observe a extensão do termo e a clareza da frase.

ORAÇÕES COORDENADAS
Orações independentes sintaticamente: "Estudei bastante, mas não consegui terminar o conteúdo." "O candidato chegou cedo, porém não encontrou a sala." "O servidor conferiu os documentos, portanto autorizou o procedimento." Conjunções adversativas e conclusivas aparecem normalmente separadas por vírgula. Adição: e, nem, mas também. Oposição: mas, porém, contudo, entretanto. Alternância: ou, ora... ora. Conclusão: portanto, logo, por isso. Explicação: porque, que, pois.

ORAÇÕES SUBORDINADAS ADVERBIAIS
Tempo, causa, condição, concessão, finalidade, consequência. Antes da principal, normalmente vêm separadas por vírgula: "Quando terminou a prova, o candidato deixou a sala." "Embora estivesse cansado, continuou estudando." "Se você estudar diariamente, terá melhores resultados." "Como estava atrasado, o servidor saiu rapidamente." Depois da principal, a vírgula pode ser dispensada: "O candidato deixou a sala quando terminou a prova." "Continuou estudando embora estivesse cansado." (a vírgula pode ser usada para dar ênfase).

ORAÇÕES ADJETIVAS: RESTRITIVAS × EXPLICATIVAS
Restritiva: restringe o sentido do substantivo; sem vírgulas. "Os candidatos que estudaram foram aprovados." (somente os que estudaram). Explicativa: acrescenta informação sobre substantivo já identificado; entre vírgulas. "Os candidatos, que estudaram bastante, foram aprovados." (todos os candidatos mencionados estudaram).
Comparação: "Os servidores que fizeram o curso receberam certificado." (apenas os que fizeram o curso) × "Os servidores, que fizeram o curso, receberam certificado." (todos os servidores mencionados fizeram o curso). "Os documentos que estavam incompletos foram devolvidos." × "Os documentos, que estavam incompletos, foram devolvidos." "Os candidatos que chegaram atrasados não entraram." × "Os candidatos, que chegaram atrasados, não entraram." Não basta ver o "que": identifique a função da oração e o sentido pretendido. Essa diferença é muito explorada.

EXPRESSÕES INTERCALADAS
Isoladas por vírgulas: "O candidato, segundo a comissão, apresentou todos os documentos." "A prova, conforme o edital, será realizada no domingo." "O servidor, na verdade, não recebeu a comunicação." "A decisão, portanto, deverá ser respeitada."

VÍRGULA ANTES DE "E"
Não é verdade que nunca se usa vírgula antes de "e". Usa-se: com sujeitos diferentes ("O servidor analisou o processo, e o diretor autorizou a decisão."); na repetição da conjunção ("E estudava, e trabalhava, e ainda cuidava da família."); para destacar oposição ou consequência ("Estudou bastante, e não conseguiu aprovação."). Não se usa quando liga elementos simples ou orações em continuidade direta, com o mesmo sujeito ("O candidato estudou Português e Matemática." "O servidor conferiu os dados e encaminhou o processo.").

CONJUNÇÕES ADVERSATIVAS E CONCLUSIVAS
Adversativas: mas, porém, contudo, entretanto, todavia — "Estudou bastante, mas não foi aprovado." "O servidor estava preparado, porém não compareceu." Conclusivas: portanto, logo, por conseguinte, assim, então — "O candidato cumpriu todos os requisitos, portanto foi aprovado." Deslocadas para o interior da oração, ficam entre vírgulas: "O candidato, portanto, foi aprovado." "O servidor, contudo, não compareceu."

A PALAVRA "POIS"
Explicativo ou causal: "Não saia, pois está chovendo." Conclusivo, deslocado, entre vírgulas: "O candidato foi aprovado; estava, pois, preparado." A posição ajuda a identificar o valor.

CASOS COMPLEMENTARES
Elipse do verbo: a vírgula marca o verbo omitido — "Ana estudou Direito; Pedro, Administração." Data e lugar: "São Paulo, 4 de dezembro de 2026." Orações reduzidas anteriores à principal: "Terminada a prova, o candidato saiu." Orações subordinadas substantivas (sujeito, objeto, predicativo) não se separam da principal: "Espero que ele venha." (errado: "Espero, que ele venha.") Oração adjetiva restritiva: sem vírgula. A vírgula nunca separa o verbo do predicativo ou do complemento.

A VÍRGULA E A MUDANÇA DE SENTIDO
"Não, espere." (negativa seguida de ordem de esperar) × "Não espere." (não aguarde). "Vamos comer, crianças." (chamado às crianças: vocativo) × "Vamos comer crianças." (sentido absurdo, por falta da vírgula). "Os servidores, que chegaram cedo, participaram da reunião." (todos chegaram cedo) × "Os servidores que chegaram cedo participaram da reunião." (somente os que chegaram cedo). A pontuação pode ser decisiva para a interpretação.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Ponto e vírgula, dois-pontos, travessão, parênteses, aspas, reticências, interrogação e exclamação', 30, $$PONTO E VÍRGULA
Pausa maior que a vírgula e menor que o ponto-final. Separa orações coordenadas extensas ("O candidato estudou durante vários meses, revisou os principais conteúdos e resolveu centenas de questões; entretanto, ainda precisava melhorar sua interpretação de textos.") e itens de enumerações complexas ou longas, sobretudo se pontuados internamente. Em listas verticais, é comum fechar os itens com ponto e vírgula ("conhecimentos de Língua Portuguesa; conhecimentos de Matemática; ...").

DOIS-PONTOS
Introduzem explicação, enumeração, esclarecimento, citação ou fala. Enumeração: "O candidato deverá estudar três disciplinas: Português, Matemática e Informática." Explicação: "O resultado foi positivo: todos os documentos foram aceitos." Citação: "O edital estabelece: “O candidato deverá comparecer no horário indicado.”" Fala: "O diretor anunciou: “A reunião está encerrada.”" Cuidado: em frase corrida, evite dois-pontos entre o verbo e o complemento ("O candidato deverá: estudar três disciplinas" é inadequado); em listas verticais, o uso após "exige", "são:" etc. é comum.

TRAVESSÃO
Indica fala em diálogo ("— Você terminou a prova? — Sim, terminei."), isola explicação ("O TJSP — Tribunal de Justiça de São Paulo — publicou o resultado.") e destaca informação ("O candidato precisava de apenas uma coisa — concentração."). Pode exercer função semelhante à das vírgulas ou dos parênteses.

PARÊNTESES
Isolam informações complementares, explicações ou observações: "O concurso será realizado em dezembro (conforme o cronograma divulgado)." "O servidor apresentou os documentos (RG, CPF e comprovante de residência)." O conteúdo entre parênteses pode ser retirado sem comprometer a estrutura principal, embora se perca a informação complementar.

ASPAS
Reproduzem citações, destacam palavras, indicam ironia e mencionam palavras em sentido especial: "O edital afirma que a inscrição é “obrigatória”." "O servidor chamou o procedimento de “simples”." "A palavra “concurso” aparece diversas vezes no texto."

RETICÊNCIAS
Indicam interrupção, suspensão do pensamento, hesitação ou continuidade: "Eu gostaria de explicar, mas..." "Talvez o resultado seja divulgado amanhã..." "Havia documentos, processos, formulários..."

INTERROGAÇÃO E EXCLAMAÇÃO
Interrogação indica pergunta direta: "Quando será publicada a lista de aprovados?" Exclamação indica emoção, surpresa, ordem ou intensidade: "Que excelente resultado!" "Atenção!" "Não desista!"$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Resumo e pegadinhas de pontuação', 10, $$AS PEGADINHAS MAIS COBRADAS
1) Vírgula entre sujeito e verbo: errado. 2) Vírgula entre verbo e complemento: errado, salvo intercalação em par. 3) Oração adjetiva restritiva sem vírgulas; explicativa entre vírgulas — e o sentido muda. 4) Aposto e vocativo isolados por vírgula. 5) Adjunto adverbial deslocado e longo: vírgula; curto: facultativa. 6) Oração subordinada adverbial anteposta: vírgula. 7) Conjunção adversativa ou conclusiva: vírgula antes (ou entre vírgulas, se deslocada). 8) Vírgula antes de "e": só em casos específicos (sujeitos diferentes, repetição, oposição). 9) Oração substantiva não se separa da principal. 10) Elipse do verbo: vírgula no lugar do verbo omitido.

COMO RESOLVER NA PROVA
Primeiro, identifique o sujeito, o verbo e os complementos: nenhum par pode ser separado. Depois, procure o que está "fora do lugar" e precisa de par de vírgulas: aposto, vocativo, expressão explicativa, intercalação e adjunto adverbial. Por fim, observe o "que" e pergunte se ele restringe ou explica, porque a vírgula muda o sentido.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Vírgula: nível básico', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 12, $$Restritiva × explicativa, mudança de sentido, ponto e vírgula, dois-pontos e travessão.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Casos complementares', 12, $$Elipse do verbo, datas, orações substantivas e reduzidas, aspas, parênteses, reticências, vocativo e interrogação.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Observações sobre as questões, plano e próximo módulo', 8, $$SOBRE AS QUESTÕES
O texto do módulo não trazia exercícios; as 30 questões foram criadas para ele, com gabarito conferido, no estilo de correção de pontuação da banca. Os erros entram automaticamente no caderno de erros do app. Em pontuação, algumas escolhas são facultativas (adjunto adverbial curto, vírgula de ênfase depois da oração adverbial); por isso as questões usam casos em que há um erro claro ou uma diferença nítida de sentido.

PLANO DE ESTUDO E REVISÃO
Estude o módulo em duas sessões: vírgula (regras de não separar + casos de uso) e demais sinais (+ questões). Amanhã: refaça as questões 1 a 10 e releia o quadro "quando não usar". Em 7 dias: refaça as erradas, com atenção à restritiva × explicativa. Em 30 dias: simulado misturando concordância, regência, crase, colocação e pontuação.

CHECKLIST
Não separo sujeito e verbo nem verbo e complemento; isolo vocativo, aposto, expressões explicativas e intercalações; trato o adjunto adverbial deslocado; pontuo orações coordenadas e subordinadas adverbiais; distingo restritiva de explicativa e o efeito no sentido; sei quando há vírgula antes de "e"; reconheço "pois" explicativo e conclusivo; uso ponto e vírgula, dois-pontos, travessão, parênteses, aspas, reticências, interrogação e exclamação.

PRÓXIMO MÓDULO
Módulo 11 — revisão geral e simulado de Português (fecha o Bloco I): interpretação, coesão, vocabulário, classes de palavras, concordância, regência, crase, colocação pronominal e pontuação, no padrão do edital (15 questões).
Marque este bloco como concluído para fechar o Módulo 10.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula separa indevidamente o sujeito do verbo.',
   '{"A":"O candidato, apressado, deixou a sala.","B":"Os candidatos aprovados, serão convocados.","C":"Durante a prova, os candidatos permaneceram em silêncio.","D":"Candidatos, apresentem os documentos.","E":"A prova, conforme o edital, será realizada no domingo."}'::jsonb,
   'B', 'Em B, a vírgula separa o sujeito ("Os candidatos aprovados") do verbo ("serão convocados"). Nas demais, as vírgulas isolam adjetivo intercalado, adjunto adverbial, vocativo e expressão intercalada.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"O servidor entregou, os documentos ao magistrado.","B":"O servidor entregou os documentos, ao magistrado.","C":"O servidor entregou os documentos ao magistrado.","D":"O servidor, entregou os documentos ao magistrado.","E":"O servidor entregou, os documentos, ao magistrado."}'::jsonb,
   'C', 'Não se separa o verbo de seus complementos nem o sujeito do verbo.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação da enumeração está correta.',
   '{"A":"O edital cobra Português, Matemática, Informática, e Direito.","B":"O edital cobra Português, Matemática, Informática e Direito.","C":"O edital cobra, Português, Matemática, Informática e Direito.","D":"O edital cobra Português Matemática, Informática e Direito.","E":"O edital cobra Português, Matemática, Informática e, Direito."}'::jsonb,
   'B', 'Os elementos da enumeração são separados por vírgula; antes do último, ligado por "e", normalmente não há vírgula.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em qual alternativa o vocativo está corretamente isolado?',
   '{"A":"Candidato apresente seus documentos.","B":"Candidato, apresente seus documentos.","C":"Apresente candidato seus documentos.","D":"Apresente seus documentos candidato.","E":"Candidato; apresente seus documentos."}'::jsonb,
   'B', 'O vocativo no início da frase vem seguido de vírgula. No meio e no fim, ficaria entre vírgulas ou precedido de vírgula.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o aposto está corretamente pontuado.',
   '{"A":"Brasília capital do Brasil, foi inaugurada em 1960.","B":"Brasília, capital do Brasil foi inaugurada em 1960.","C":"Brasília, capital do Brasil, foi inaugurada em 1960.","D":"Brasília capital, do Brasil foi inaugurada em 1960.","E":"Brasília, capital, do Brasil, foi inaugurada em 1960."}'::jsonb,
   'C', 'O aposto explicativo vem entre vírgulas: "capital do Brasil".'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Todos foram convocados ou seja ninguém ficou de fora.","B":"Todos foram convocados, ou seja, ninguém ficou de fora.","C":"Todos foram convocados ou seja, ninguém ficou de fora.","D":"Todos foram convocados, ou seja ninguém ficou de fora.","E":"Todos foram convocados; ou seja ninguém, ficou de fora."}'::jsonb,
   'B', 'A expressão explicativa "ou seja" é isolada por vírgulas.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Em razão do atraso do sistema, a reunião foi cancelada.","B":"Em razão do atraso do sistema, a reunião, foi cancelada.","C":"Em razão, do atraso do sistema a reunião foi cancelada.","D":"Em razão do atraso, do sistema a reunião foi cancelada.","E":"Em razão do atraso do sistema a reunião, foi cancelada."}'::jsonb,
   'A', 'O adjunto adverbial deslocado e longo é separado por vírgula; não se separa o sujeito do verbo.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Estudei bastante mas não terminei o conteúdo.","B":"Estudei bastante, mas não terminei o conteúdo.","C":"Estudei bastante, mas, não terminei o conteúdo.","D":"Estudei, bastante mas não terminei o conteúdo.","E":"Estudei bastante mas, não terminei o conteúdo."}'::jsonb,
   'B', 'A conjunção adversativa "mas" vem precedida de vírgula e sem outra vírgula depois dela.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Quando terminou a prova o candidato deixou a sala.","B":"Quando terminou a prova, o candidato deixou a sala.","C":"Quando terminou, a prova o candidato deixou a sala.","D":"Quando terminou a prova o candidato, deixou a sala.","E":"Quando, terminou a prova o candidato deixou a sala."}'::jsonb,
   'B', 'A oração subordinada adverbial anteposta é separada da principal por vírgula.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Os candidatos, que estudaram foram aprovados.","B":"Os candidatos que estudaram, foram aprovados.","C":"Os candidatos que estudaram foram aprovados.","D":"Os, candidatos que estudaram foram aprovados.","E":"Os candidatos que, estudaram foram aprovados."}'::jsonb,
   'C', 'A oração adjetiva restritiva não é separada por vírgula; também não se separa o sujeito do verbo.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Considere a frase: “Os servidores, que fizeram o curso, receberam certificado.” A pontuação indica que:',
   '{"A":"Apenas alguns servidores fizeram o curso.","B":"Todos os servidores mencionados fizeram o curso e receberam o certificado.","C":"Nenhum servidor fez o curso.","D":"Os servidores receberam certificado mesmo sem fazer o curso.","E":"O curso foi feito somente por parte dos servidores."}'::jsonb,
   'B', 'Com vírgulas, a oração é explicativa: a informação vale para todos os servidores mencionados.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Considere a frase: “Os servidores que fizeram o curso receberam certificado.” Ela significa que:',
   '{"A":"Todos os servidores fizeram o curso.","B":"Somente os servidores que fizeram o curso receberam o certificado.","C":"Nenhum servidor recebeu o certificado.","D":"O curso era obrigatório a todos.","E":"A informação sobre o curso é apenas explicativa."}'::jsonb,
   'B', 'Sem vírgulas, a oração é restritiva: limita o grupo dos que receberam o certificado.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula está empregada de forma INCORRETA.',
   '{"A":"O candidato, segundo a comissão, apresentou todos os documentos.","B":"Machado de Assis, importante escritor brasileiro, escreveu diversas obras.","C":"O servidor necessita, de preparação adequada.","D":"Naquele momento, o servidor percebeu o erro.","E":"O candidato estudou Português, Matemática e Informática."}'::jsonb,
   'C', 'Em C, a vírgula separa o verbo "necessita" de seu complemento "de preparação adequada".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjunção conclusiva está corretamente pontuada.',
   '{"A":"O candidato portanto, foi aprovado.","B":"O candidato, portanto, foi aprovado.","C":"O candidato portanto foi, aprovado.","D":"O, candidato portanto foi aprovado.","E":"O candidato portanto, foi, aprovado."}'::jsonb,
   'B', 'A conjunção conclusiva deslocada para o interior da oração fica entre vírgulas.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que “pois” tem valor conclusivo e está corretamente pontuado.',
   '{"A":"Não saia, pois está chovendo.","B":"O candidato foi aprovado; estava, pois, preparado.","C":"Estudou pois, foi aprovado.","D":"Pois, não saia está chovendo.","E":"Não saia pois, está chovendo."}'::jsonb,
   'B', '"Pois" conclusivo vem deslocado e entre vírgulas ("estava, pois, preparado"). Em A, "pois" é explicativo.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula antes de “e” se justifica pela mudança de sujeito.',
   '{"A":"O servidor analisou o processo, e o diretor autorizou a decisão.","B":"O candidato estudou Português, e Matemática.","C":"O servidor conferiu os dados, e encaminhou o processo.","D":"Os candidatos, e os servidores chegaram.","E":"Estudou, e foi aprovado."}'::jsonb,
   'A', 'Em A há dois sujeitos diferentes (o servidor / o diretor). Nas demais, o "e" liga elementos simples ou orações de mesmo sujeito.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o ponto e vírgula está empregado adequadamente.',
   '{"A":"O candidato estudou durante meses, revisou os principais conteúdos e resolveu centenas de questões; entretanto, ainda precisava melhorar a interpretação de textos.","B":"O candidato; estudou durante meses.","C":"Os candidatos; que estudaram foram aprovados.","D":"Estudou; Português.","E":"O servidor entregou; os documentos."}'::jsonb,
   'A', 'O ponto e vírgula separa orações extensas, com a conjunção "entretanto" seguida de vírgula. Nas demais, separa termos que não devem ser separados.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego dos dois-pontos está adequado.',
   '{"A":"O candidato deverá estudar três disciplinas: Português, Matemática e Informática.","B":"O candidato deverá: estudar três disciplinas.","C":"Estudou: Português e, Matemática.","D":"O resultado foi: positivo.","E":"O diretor disse que: a reunião terminou."}'::jsonb,
   'A', 'Os dois-pontos introduzem a enumeração após uma frase completa. Nas demais, separam verbo de complemento ou conjunção integrante da oração.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que o travessão isola corretamente uma explicação.',
   '{"A":"O TJSP — Tribunal de Justiça de São Paulo — publicou o resultado.","B":"O TJSP — Tribunal de Justiça de São Paulo, publicou o resultado.","C":"O TJSP, Tribunal de Justiça de São Paulo — publicou o resultado.","D":"O TJSP Tribunal — de Justiça de São Paulo — publicou o resultado.","E":"— O TJSP Tribunal de Justiça de São Paulo publicou o resultado."}'::jsonb,
   'A', 'O travessão duplo isola a explicação intercalada, sem misturar com vírgula.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Desafio: assinale a alternativa corretamente pontuada.',
   '{"A":"Os candidatos que, chegaram atrasados não entraram.","B":"Os candidatos que chegaram atrasados não entraram, porque a prova já havia começado.","C":"Os candidatos, que chegaram atrasados não entraram; porque a prova já havia começado.","D":"Os candidatos que chegaram, atrasados não entraram, porque a prova já havia começado.","E":"Os candidatos que chegaram atrasados, não entraram porque, a prova já havia começado."}'::jsonb,
   'B', 'Oração restritiva sem vírgulas; sujeito e verbo não são separados; a oração causal vem depois da principal, com vírgula antes de "porque".'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “Ana estudou Direito; Pedro, Administração.”, a vírgula depois de “Pedro” indica:',
   '{"A":"Aposto.","B":"Vocativo.","C":"Omissão do verbo (elipse).","D":"Oração restritiva.","E":"Separação indevida entre sujeito e verbo."}'::jsonb,
   'C', 'A vírgula marca a elipse do verbo "estudou" na segunda oração.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"São Paulo 4 de dezembro de 2026.","B":"São Paulo, 4 de dezembro de 2026.","C":"São Paulo 4, de dezembro de 2026.","D":"São Paulo, 4, de dezembro de 2026.","E":"São Paulo 4 de dezembro, de 2026."}'::jsonb,
   'B', 'Na indicação de local e data, há vírgula depois do nome do lugar.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula separa indevidamente a oração subordinada substantiva da principal.',
   '{"A":"Espero que ele venha.","B":"Espero, que ele venha.","C":"Quando ele vier, avisarei.","D":"Se você estudar, será aprovado.","E":"Ele disse que viria, mas não veio."}'::jsonb,
   'B', 'A oração substantiva ("que ele venha") é complemento do verbo "espero" e não se separa dele por vírgula.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Terminada a prova o candidato saiu.","B":"Terminada a prova, o candidato saiu.","C":"Terminada, a prova o candidato saiu.","D":"Terminada a prova o candidato, saiu.","E":"Terminada a prova; o candidato, saiu."}'::jsonb,
   'B', 'A oração reduzida anteposta à principal é separada por vírgula, sem separar o sujeito do verbo.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em qual alternativa as aspas servem para reproduzir uma citação textual?',
   '{"A":"O edital estabelece: “O candidato deverá comparecer no horário indicado.”","B":"O servidor chamou o procedimento de “simples”, embora fosse complexo.","C":"A palavra “concurso” aparece diversas vezes no texto.","D":"O candidato achou a prova “fácil”, mas errou muitas questões.","E":"Chamou a decisão de “justa”, com evidente ironia."}'::jsonb,
   'A', 'Em A, as aspas reproduzem a fala do edital. Em B, D e E indicam ironia; em C, mencionam a palavra.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “O servidor apresentou os documentos (RG, CPF e comprovante de residência).”, os parênteses:',
   '{"A":"Isolam informação complementar.","B":"Indicam fala.","C":"Indicam dúvida obrigatória.","D":"Isolam o sujeito.","E":"Substituem os dois-pontos obrigatoriamente."}'::jsonb,
   'A', 'Os parênteses isolam uma informação complementar, que detalha os documentos.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “Eu gostaria de explicar, mas...”, as reticências indicam:',
   '{"A":"Pergunta.","B":"Ordem.","C":"Interrupção do pensamento.","D":"Enumeração completa.","E":"Citação."}'::jsonb,
   'C', 'As reticências indicam suspensão ou interrupção do pensamento.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Na frase “Vamos comer, crianças.”, a vírgula isola:',
   '{"A":"Aposto.","B":"Vocativo.","C":"Oração restritiva.","D":"Adjunto adverbial.","E":"Sujeito."}'::jsonb,
   'B', '"Crianças" é vocativo: é a quem se dirige o chamado. Sem a vírgula, o sentido seria absurdo.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Entre “Não, espere.” e “Não espere.” há mudança de sentido porque:',
   '{"A":"Na primeira, o “não” é uma negativa seguida da ordem de esperar; na segunda, a ordem é não esperar.","B":"As duas têm o mesmo sentido.","C":"Na segunda há vocativo.","D":"Na primeira há aposto.","E":"Na segunda há oração explicativa."}'::jsonb,
   'A', 'A vírgula separa o "não" do verbo e altera completamente o comando.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação final está adequada a uma frase interrogativa direta.',
   '{"A":"Quando será publicada a lista de aprovados?","B":"Quando será publicada a lista de aprovados.","C":"Por que o candidato faltou.","D":"Quem apresentou o recurso.","E":"Qual documento foi enviado."}'::jsonb,
   'A', 'A pergunta direta termina com ponto de interrogação.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
