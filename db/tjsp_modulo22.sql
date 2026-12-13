-- TJSP — Bloco I (Língua Portuguesa) — Módulo 22: pontuação — aprofundamento completo (aprofunda o Módulo 10).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 22 (Módulo 22).
delete from days where track = 'tjsp' and week = 101 and day_number = 22;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 22, 'Pontuação: aprofundamento completo — vírgula, ponto e vírgula, dois-pontos, travessão, parênteses, aspas e alteração de sentido')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Sinais de pontuação e vírgula: usos obrigatórios e facultativos', 40, $$O QUE É PONTUAÇÃO
Conjunto de sinais gráficos que organizam o texto, indicam relações sintáticas, marcam pausas, destacam informações e orientam a interpretação. Sinais: ponto-final (encerra uma declaração); vírgula (separa termos e orações); ponto e vírgula (separa estruturas relacionadas, em geral mais extensas); dois-pontos (introduzem explicações, enumerações ou citações); interrogação (pergunta direta); exclamação (emoção, ordem ou intensidade); travessão (falas, intercalações e destaques); parênteses (informação acessória); aspas (citações, expressões, usos especiais); reticências (interrupção, suspensão ou continuidade). A pontuação não representa simplesmente as pausas da fala: obedece principalmente à estrutura sintática e ao sentido.

VÍRGULA
Há situações de uso obrigatório, proibido e facultativo.
Enumeração: separa elementos de mesma função sintática. "O servidor conferiu os documentos, os formulários, os protocolos e os requerimentos." "A prova exige atenção, concentração, disciplina e dedicação." Normalmente não há vírgula antes do último elemento ligado por "e". Pegadinha: a vírgula pode aparecer antes de "e" quando há razão sintática ou expressiva (orações com sujeitos diferentes, destaque); não memorize que antes de "e" nunca se usa vírgula.
Vocativo: sempre isolado. "Senhor candidato, leia atentamente o enunciado." "Leia atentamente o enunciado, senhor candidato." "Senhor candidato, por favor, aguarde sua chamada." Não é sujeito: "Candidato, aguarde sua chamada." (vocativo) × "O candidato aguardou sua chamada." (sujeito).
Aposto explicativo: isolado por vírgulas. "O TJSP, órgão do Poder Judiciário estadual, possui diversas unidades." "Machado de Assis, importante escritor brasileiro, publicou diversas obras." "A Constituição Federal, promulgada em 1988, estabelece direitos fundamentais." O aposto especificativo não leva vírgulas: "O escritor Machado de Assis nasceu no Rio de Janeiro." (identifica de qual escritor se fala).
Adjunto adverbial deslocado (tempo, lugar, modo, causa, finalidade, intensidade, condição): "Ontem, o servidor concluiu o atendimento." "Durante a reunião, foram discutidas as propostas." "Com bastante atenção, o candidato resolveu as questões." "Naquela manhã, todos compareceram ao setor." Curtos, no início da oração, admitem ausência de vírgula: "Hoje faremos a revisão." / "Hoje, faremos a revisão." Regra prática: quanto mais extenso o adjunto deslocado, maior a tendência ao uso da vírgula.
Expressões explicativas, conclusivas e corretivas: isto é, ou seja, por exemplo, aliás, a saber, ou melhor, em outras palavras — "O candidato, isto é, o interessado na vaga, deverá apresentar os documentos." "O servidor concluiu o trabalho, ou melhor, finalizou a primeira etapa." "O documento estava incompleto, ou seja, faltavam informações essenciais." A pontuação considera a posição da expressão na frase.
Orações coordenadas: aditivas ("O servidor analisou o processo e encaminhou o documento."); adversativas ("Estudou durante meses, porém não obteve a aprovação." "O prazo terminou, mas o recurso ainda não havia sido analisado."); conclusivas ("O documento estava incompleto, portanto, foi devolvido." "O prazo terminou; logo, não será possível apresentar o pedido."); explicativas ("Não saia agora, pois a reunião ainda não terminou." "Leve o documento, porque ele será necessário."). A classificação depende do sentido da conjunção no contexto.
Subordinadas adverbiais: antes da principal, geralmente com vírgula — "Quando o atendimento terminou, os servidores fecharam o setor." (temporal) "Embora estivesse cansado, o candidato continuou estudando." (concessiva) "Se houver necessidade, o prazo poderá ser prorrogado." (condicional) "Como estava chovendo, a reunião foi adiada." (causal). Depois da principal, a vírgula pode ser facultativa ou necessária, conforme extensão, clareza e destaque: "O servidor saiu quando terminou o expediente." (integrada) × "O servidor saiu, quando terminou o expediente." (a vírgula dá destaque ou pausa).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Quando NÃO usar vírgula e como a vírgula muda o sentido', 20, $$QUANDO NÃO USAR VÍRGULA
Sujeito e predicado: não se separa o sujeito do verbo, mesmo quando longo. Errado: "Os candidatos que estudaram durante vários meses, conseguiram bons resultados." "O servidor responsável pela análise dos documentos, encaminhou o processo." Certo: sem vírgula.
Verbo e complemento: errado "O servidor encaminhou, o documento." "O candidato apresentou, o recurso." "A comissão analisou, os pedidos."
Nome e complemento nominal: errado "A necessidade, de aprovação é evidente." "A confiança, nos servidores é importante."
Locução verbal: errado "O servidor deverá, apresentar os documentos." "O candidato pode, solicitar revisão." Atenção: uma intercalação justifica vírgulas entre elementos que normalmente ficam juntos: "O servidor deverá, se houver necessidade, apresentar os documentos." (as vírgulas isolam a oração intercalada, e não separam indevidamente a locução).

VÍRGULA E ALTERAÇÃO DE SENTIDO
"Os servidores, que chegaram atrasados, foram advertidos." (explicativa: todos os mencionados chegaram atrasados e foram advertidos) × "Os servidores que chegaram atrasados foram advertidos." (restritiva: só os que chegaram atrasados foram advertidos). "Não, espere!" (pede que espere) × "Não espere!" (orienta a não esperar). A pontuação pode modificar o conteúdo da mensagem, não apenas a entonação.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Ponto e vírgula, dois-pontos, travessão, parênteses, aspas, reticências, interrogação e exclamação', 30, $$PONTO E VÍRGULA
Pausa maior que a vírgula e menor que o ponto-final; separa orações ou elementos extensos, sobretudo os que já têm vírgulas internas. Orações coordenadas extensas: "O candidato estudou legislação, português e matemática durante a semana; no fim de semana, realizou exercícios e revisou os conteúdos." Enumeração complexa: "Para a inscrição, serão necessários os seguintes documentos: documento de identidade; comprovante de residência; certificado de escolaridade; e formulário devidamente preenchido." Orações com vírgulas internas: "Alguns candidatos preferiram revisar a legislação, que apresentava maior dificuldade; outros resolveram questões, que exigiam maior atenção." O ponto e vírgula pode ser substituído por ponto-final em muitos contextos, se a relação sintática e o sentido forem preservados; nem sempre a substituição por vírgula é adequada.

DOIS-PONTOS
Introduzem informação que explica, desenvolve ou exemplifica algo anunciado. Enumeração: "O candidato deverá apresentar três documentos: RG, CPF e comprovante de residência." Explicação: "Havia apenas uma solução: reorganizar o atendimento." Citação ou fala: "O diretor afirmou: “O atendimento será retomado amanhã.”" Esclarecimento: "O resultado foi positivo: todos os documentos foram aprovados."

TRAVESSÃO
Marca fala ("O servidor perguntou: — O senhor possui o protocolo?"), isola explicações ou intercalações ("O candidato — bastante preparado para a prova — concluiu o exame com tranquilidade."), destaca informação ("O resultado foi surpreendente — todos os candidatos foram aprovados.") e introduz conclusão ou esclarecimento ("Havia uma única exigência — apresentar os documentos no prazo."). Pode substituir vírgulas ou parênteses, com maior destaque à informação intercalada.

PARÊNTESES
Inserem informação acessória, explicativa ou complementar: "O Tribunal de Justiça de São Paulo (TJSP) publicou o comunicado." "O candidato deverá comparecer amanhã (segunda-feira)." "A legislação deverá ser observada (inclusive suas alterações posteriores)." Em geral, o conteúdo entre parênteses tem menos destaque do que o isolado por travessões.

ASPAS
Reproduzem citações, destacam palavras ou expressões, indicam ironia, marcam palavras em sentido especial e identificam títulos de textos curtos (conforme o padrão editorial). "O diretor afirmou: “O atendimento será normalizado.”" "O candidato considerou a questão “muito difícil”." "Aquele servidor é bastante “pontual”, segundo seus colegas." (podem indicar ironia, conforme o contexto). A banca pode explorar o efeito de sentido das aspas, não só a função gramatical.

RETICÊNCIAS
Indicam interrupção do pensamento, suspensão da fala, hesitação, continuidade de enumeração, suspense ou expectativa: "Eu pensei que você..." "Talvez seja melhor reconsiderar..." "Foram apresentados documentos, formulários, requerimentos..."

PONTO-FINAL, INTERROGAÇÃO E EXCLAMAÇÃO
Ponto-final encerra declaração ("O atendimento foi encerrado."). Interrogação marca pergunta direta ("O atendimento foi encerrado?"). Exclamação expressa emoção, surpresa, ordem ou intensidade ("Que excelente resultado!" "Não ultrapasse a faixa!"). Pergunta indireta não leva necessariamente ponto de interrogação: "Onde está o documento?" (direta) × "Gostaria de saber onde está o documento." (indireta).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Orações adjetivas, conjunções, pegadinhas e estratégia', 20, $$PONTUAÇÃO NAS ORAÇÕES SUBORDINADAS ADJETIVAS
Restritiva: restringe ou delimita o termo anterior; sem vírgulas. "Os candidatos que estudaram foram aprovados." Explicativa: acrescenta informação sobre o termo anterior; com vírgulas. "Os candidatos, que estudaram bastante, foram aprovados." Memorize: restritiva (sem vírgulas) limita o significado do antecedente; explicativa (com vírgulas) acrescenta explicação.

PONTUAÇÃO E CONJUNÇÕES
Mas (oposição): "Estudou, mas não passou." Porém (oposição): "Estudou; porém, não passou." Portanto (conclusão): "Estudou bastante; portanto, estava preparado." Porque (causa ou explicação): "Não saiu, porque estava doente." Embora (concessão): "Embora estivesse cansado, continuou." Quando (tempo): "Quando chegou, iniciou o trabalho." Se (condição): "Se estudar, terá melhores resultados." "Mas" costuma vir precedida de vírgula ao ligar coordenadas adversativas; "portanto" pode aparecer em posições diferentes e exigir pontuação conforme sua função e posição.

PEGADINHAS CLÁSSICAS
Vírgula entre sujeito e verbo: em regra, errada. Entre verbo e complemento: em regra, errada. Vocativo: isolado por vírgula. Aposto explicativo: isolado por vírgulas, travessões ou parênteses. Adjunto adverbial deslocado: pode exigir vírgula conforme extensão e contexto. Oração adjetiva restritiva: sem vírgulas; explicativa: com vírgulas. Ponto e vírgula: separa estruturas mais complexas. Dois-pontos: explicação, enumeração ou citação. Aspas: podem indicar ironia ou sentido especial.

ESTRATÉGIA PARA RESOLVER QUESTÕES
Quando a questão pedir para substituir, retirar ou acrescentar vírgula: 1) identifique sujeito e verbo; 2) localize os complementos verbais; 3) identifique vocativo ou aposto; 4) observe se há oração subordinada; 5) verifique se a pontuação altera o sentido; 6) analise se a nova construção continua gramaticalmente correta.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Vírgula e demais sinais', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Restritiva × explicativa, travessão, parênteses, dois-pontos e pontuação completa.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: aposto especificativo, intercalação, pergunta indireta, dois-pontos, aspas, reticências, vírgula facultativa, sentido, "e", travessão, "porém" e restritiva.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Resumo, plano de revisão e próximo módulo', 8, $$RESUMO
Enumeração: separa elementos de mesma função. Vocativo: sempre isolado. Aposto explicativo: vírgulas, travessões ou parênteses. Sujeito e verbo, verbo e complemento: não separar. Adjunto adverbial deslocado: depende da extensão e do contexto. Adjetiva restritiva: sem vírgulas; explicativa: com vírgulas. Ponto e vírgula: estruturas relacionadas e complexas. Dois-pontos: explicação, enumeração ou citação. Travessão: fala, intercalação ou destaque. Parênteses: informação acessória. Aspas: citações, ironia e usos especiais. Reticências: suspensão ou interrupção.

PLANO DE REVISÃO
Revise as regras de emprego da vírgula; memorize os casos em que a vírgula não pode separar termos; diferencie adjetivas restritivas e explicativas; revise ponto e vírgula e dois-pontos; estude os efeitos de sentido da pontuação; refaça as questões erradas; refaça o simulado depois de 48 horas. Prioridade para o TJSP: vírgula, adjetivas restritivas e explicativas e questões de reescrita em que retirar ou incluir uma vírgula altera o sentido. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 23 — frase, oração e período: conceitos, estrutura, identificação de verbos e organização sintática. Começa a parte de análise sintática, que é a base para sujeito, predicado e os demais termos da oração.
Marque este bloco como concluído para fechar o Módulo 22.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula está empregada corretamente.',
   '{"A":"O servidor, encaminhou o processo ao setor responsável.","B":"Os candidatos que chegaram atrasados, foram advertidos.","C":"Senhores candidatos, aguardem a autorização para iniciar a prova.","D":"A comissão analisou, os documentos apresentados.","E":"O resultado da avaliação, foi divulgado."}'::jsonb,
   'C', 'A vírgula isola o vocativo. Nas demais, separa sujeito e verbo (A, B, E) ou verbo e complemento (D).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula separa corretamente um aposto explicativo.',
   '{"A":"O servidor, responsável pelo atendimento, orientou os interessados.","B":"O servidor responsável, pelo atendimento orientou os interessados.","C":"O servidor responsável pelo atendimento, orientou os interessados.","D":"O servidor, responsável pelo atendimento orientou os interessados.","E":"O servidor responsável pelo atendimento orientou, os interessados."}'::jsonb,
   'A', 'O aposto explicativo vem entre duas vírgulas: "responsável pelo atendimento".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A pontuação está correta em:',
   '{"A":"Embora estivesse cansado o candidato, continuou estudando.","B":"Embora estivesse cansado, o candidato continuou estudando.","C":"Embora, estivesse cansado o candidato continuou estudando.","D":"Embora estivesse, cansado, o candidato continuou estudando.","E":"Embora estivesse cansado o candidato continuou, estudando."}'::jsonb,
   'B', 'A oração concessiva anteposta é separada da principal por vírgula, sem separar sujeito e verbo.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que não há vírgula e a pontuação está correta (a vírgula NÃO deve ser empregada).',
   '{"A":"Durante a manhã, o setor permaneceu fechado.","B":"Candidato, leia as instruções.","C":"O servidor que analisou o pedido apresentou o relatório.","D":"O servidor, responsável pelo setor, apresentou o relatório.","E":"Ao final da reunião, todos foram dispensados."}'::jsonb,
   'C', '"Que analisou o pedido" é oração restritiva: sem vírgulas. As demais têm adjunto adverbial, vocativo ou aposto, que pedem vírgula.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em qual alternativa a retirada da vírgula altera significativamente o sentido?',
   '{"A":"Ontem, o servidor chegou cedo.","B":"O candidato, que estudou bastante, foi aprovado.","C":"Senhores, aguardem a chamada.","D":"O servidor, portanto, concluiu o trabalho.","E":"Naquela manhã, houve atendimento."}'::jsonb,
   'B', 'Sem as vírgulas, "que estudou bastante" deixa de ser explicativa e passa a restringir, mudando o sentido.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que o ponto e vírgula foi empregado adequadamente.',
   '{"A":"O candidato; estudou durante meses.","B":"O servidor encaminhou o processo; ao setor responsável.","C":"Foram analisados os recursos, as petições e os documentos; em seguida, publicou-se o resultado.","D":"O diretor; afirmou que o prazo terminaria amanhã.","E":"A comissão decidiu; pela aprovação do pedido."}'::jsonb,
   'C', 'O ponto e vírgula separa orações coordenadas já pontuadas. Nas demais, separa termos que não devem ser separados.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Os dois-pontos foram empregados para introduzir uma enumeração em:',
   '{"A":"O candidato afirmou: que estava preparado.","B":"Havia uma exigência: apresentar os documentos no prazo.","C":"Foram solicitados três documentos: RG, CPF e comprovante de residência.","D":"O servidor: concluiu o atendimento.","E":"A comissão: analisou o pedido."}'::jsonb,
   'C', 'Os dois-pontos anunciam a lista de documentos. B introduz explicação; A, D e E são inadequados.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação do vocativo está correta.',
   '{"A":"Aguarde, senhor, sua vez.","B":"Aguarde senhor sua vez.","C":"Aguarde senhor, sua vez.","D":"Aguarde, senhor sua vez.","E":"Aguarde senhor sua, vez."}'::jsonb,
   'A', 'O vocativo no meio da frase fica entre vírgulas.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'A alternativa em que a vírgula separa corretamente uma oração coordenada adversativa é:',
   '{"A":"O candidato estudou, mas não conseguiu concluir a prova.","B":"O candidato, estudou mas não conseguiu concluir a prova.","C":"O candidato estudou mas, não conseguiu concluir a prova.","D":"O candidato estudou mas não, conseguiu concluir a prova.","E":"O candidato, estudou, mas não conseguiu concluir a prova."}'::jsonb,
   'A', 'A vírgula vem antes da conjunção adversativa "mas", sem outras vírgulas indevidas.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que NÃO há erro de pontuação.',
   '{"A":"A análise dos documentos, foi concluída.","B":"O servidor apresentou, o relatório final.","C":"Os candidatos, deverão aguardar o resultado.","D":"Se houver necessidade, o prazo será prorrogado.","E":"O diretor responsável, comunicou a decisão."}'::jsonb,
   'D', 'A oração condicional anteposta é separada por vírgula. As demais separam sujeito e verbo ou verbo e complemento.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a oração adjetiva é explicativa.',
   '{"A":"Os documentos que estavam incompletos foram devolvidos.","B":"Os servidores que participaram da reunião receberam o comunicado.","C":"Os candidatos que entregaram os formulários foram convocados.","D":"Os processos, que estavam arquivados, foram reabertos.","E":"As pessoas que chegaram cedo foram atendidas."}'::jsonb,
   'D', 'Está entre vírgulas e apenas acrescenta uma explicação. As demais são restritivas.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em qual alternativa o travessão foi utilizado para isolar uma informação intercalada?',
   '{"A":"— O atendimento será retomado amanhã.","B":"O candidato — bastante confiante — concluiu a prova.","C":"O servidor perguntou: — O documento está pronto?","D":"A comissão decidiu — aprovar o pedido.","E":"O diretor afirmou — que o prazo terminaria."}'::jsonb,
   'B', 'O par de travessões isola "bastante confiante". Em A e C, marcam fala; em D e E, separam termos que não devem ser separados.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação está correta.',
   '{"A":"O servidor deverá, apresentar os documentos.","B":"A comissão analisou, cuidadosamente o pedido.","C":"O candidato, apresentou o recurso no prazo.","D":"Após a análise dos documentos, o pedido foi deferido.","E":"Os documentos apresentados, foram conferidos."}'::jsonb,
   'D', 'Adjunto adverbial extenso deslocado, seguido de vírgula. As demais separam elementos que não devem ser separados.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “O servidor, segundo a chefia, cumpriu todas as determinações”, as vírgulas isolam:',
   '{"A":"Um vocativo.","B":"Um sujeito composto.","C":"Uma expressão intercalada.","D":"Um objeto direto.","E":"Um predicativo do sujeito."}'::jsonb,
   'C', '"Segundo a chefia" é uma expressão intercalada.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que os parênteses foram empregados adequadamente.',
   '{"A":"O Tribunal de Justiça (TJSP publicou o comunicado.","B":"O Tribunal de Justiça (TJSP) publicou o comunicado.","C":"O Tribunal de Justiça TJSP) publicou o comunicado.","D":"O Tribunal (de Justiça TJSP publicou o comunicado.","E":"O Tribunal de Justiça) (TJSP publicou o comunicado."}'::jsonb,
   'B', 'Os parênteses abrem e fecham em torno da informação acessória (a sigla).'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A pontuação que preserva o sentido de “Somente os candidatos que apresentaram recurso serão convocados” é:',
   '{"A":"Somente os candidatos, que apresentaram recurso, serão convocados.","B":"Somente os candidatos que apresentaram recurso serão convocados.","C":"Somente, os candidatos que apresentaram recurso serão convocados.","D":"Somente os candidatos que apresentaram, recurso serão convocados.","E":"Somente os candidatos, que apresentaram recurso serão, convocados."}'::jsonb,
   'B', 'A oração restritiva não leva vírgulas. Em A, as vírgulas a tornariam explicativa.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula foi empregada para separar uma oração subordinada adverbial temporal anteposta.',
   '{"A":"O servidor concluiu o trabalho quando o expediente terminou.","B":"Quando o expediente terminou, o servidor concluiu o trabalho.","C":"O servidor, quando concluiu o trabalho terminou o expediente.","D":"O servidor concluiu, quando o expediente terminou o trabalho.","E":"Quando, o expediente terminou o servidor concluiu o trabalho."}'::jsonb,
   'B', 'A temporal anteposta é seguida de vírgula.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em qual alternativa os dois-pontos introduzem uma explicação?',
   '{"A":"O candidato levou: RG, CPF e comprovante.","B":"A decisão foi necessária: o prazo havia terminado e não cabia prorrogação.","C":"O servidor: encaminhou o processo.","D":"A reunião começou: às oito horas.","E":"O diretor afirmou: que retornaria."}'::jsonb,
   'B', 'Depois de uma frase completa, os dois-pontos introduzem a explicação da decisão.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação está correta segundo a norma-padrão.',
   '{"A":"Os servidores, que chegaram atrasados foram advertidos.","B":"Os servidores que chegaram atrasados foram advertidos.","C":"Os servidores que chegaram, atrasados foram advertidos.","D":"Os servidores, que chegaram, atrasados foram advertidos.","E":"Os servidores que, chegaram atrasados foram advertidos."}'::jsonb,
   'B', 'Restritiva sem vírgulas e sem separar sujeito e verbo. Em A, falta a vírgula de fechamento.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa cuja pontuação está inteiramente adequada.',
   '{"A":"O candidato, após revisar o conteúdo, resolveu as questões; em seguida, conferiu as respostas.","B":"O candidato após revisar, o conteúdo resolveu as questões; em seguida conferiu, as respostas.","C":"O candidato, após revisar o conteúdo resolveu as questões em seguida, conferiu as respostas.","D":"O candidato após revisar o conteúdo, resolveu as questões; em seguida conferiu as respostas.","E":"O candidato, após revisar o conteúdo, resolveu, as questões; em seguida, conferiu, as respostas."}'::jsonb,
   'A', 'A intercalação "após revisar o conteúdo" está entre vírgulas e o ponto e vírgula separa as orações coordenadas.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada, em que “Machado de Assis” é aposto especificativo (identifica de qual escritor se fala).',
   '{"A":"O escritor, Machado de Assis nasceu no Rio de Janeiro.","B":"O escritor Machado de Assis nasceu no Rio de Janeiro.","C":"O escritor Machado de Assis, nasceu no Rio de Janeiro.","D":"O escritor, Machado de Assis, nasceu no Rio de Janeiro.","E":"O, escritor Machado de Assis nasceu no Rio de Janeiro."}'::jsonb,
   'B', 'O aposto especificativo não é separado por vírgulas.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O servidor deverá, se houver necessidade, apresentar os documentos”, as vírgulas isolam:',
   '{"A":"Um vocativo.","B":"Uma oração subordinada intercalada.","C":"Um aposto.","D":"Um sujeito.","E":"Um objeto direto."}'::jsonb,
   'B', '"Se houver necessidade" é oração condicional intercalada na locução verbal.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que o ponto de interrogação está empregado corretamente.',
   '{"A":"Gostaria de saber onde está o documento?","B":"Onde está o documento?","C":"Quero saber se o prazo terminou?","D":"Informaram que o prazo terminou?","E":"Perguntei quando seria o resultado?"}'::jsonb,
   'B', 'Só a pergunta direta leva interrogação. As demais são declarações com pergunta indireta.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “O diretor afirmou: “O atendimento será retomado amanhã.””, os dois-pontos introduzem:',
   '{"A":"Uma enumeração.","B":"Uma citação.","C":"Uma explicação.","D":"Uma conclusão.","E":"Um vocativo."}'::jsonb,
   'B', 'Introduzem a fala do diretor, entre aspas.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “Aquele servidor é bastante “pontual”, segundo seus colegas, mas chegou atrasado todos os dias”, as aspas em “pontual” indicam:',
   '{"A":"Citação literal de um texto.","B":"Ironia.","C":"Título de obra.","D":"Estrangeirismo.","E":"Linguagem técnica."}'::jsonb,
   'B', 'O contexto (chegava atrasado) revela o sentido irônico.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “Foram apresentados documentos, formulários, requerimentos...”, as reticências indicam:',
   '{"A":"Interrupção do pensamento.","B":"Continuidade da enumeração.","C":"Hesitação.","D":"Ironia.","E":"Citação."}'::jsonb,
   'B', 'Sugerem que a lista poderia continuar.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula é facultativa.',
   '{"A":"Hoje, faremos a revisão.","B":"O servidor, encaminhou o processo.","C":"Candidato aguarde sua vez.","D":"Os candidatos, que estudaram foram aprovados.","E":"Não espere, o resultado."}'::jsonb,
   'A', 'Adjunto adverbial curto no início admite a vírgula ou não ("Hoje faremos..."). Em B, a vírgula é proibida; em C, obrigatória; em D, há erro.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'A diferença entre “Não, espere!” e “Não espere!” mostra que a vírgula:',
   '{"A":"Pode alterar o conteúdo da mensagem.","B":"Só altera a entonação.","C":"Não tem nenhum efeito.","D":"Transforma o verbo em substantivo.","E":"Indica sempre um aposto."}'::jsonb,
   'A', 'Com a vírgula, o comando é esperar; sem ela, é não esperar.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa em que a vírgula antes de “e” se justifica pela mudança de sujeito.',
   '{"A":"O servidor analisou o processo, e o diretor autorizou a decisão.","B":"O candidato estudou Português, e Matemática.","C":"O servidor conferiu os dados, e encaminhou o processo.","D":"Os servidores, e os candidatos chegaram.","E":"Estudou, e passou."}'::jsonb,
   'A', 'Há dois sujeitos diferentes (o servidor / o diretor).'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “Havia uma única exigência — apresentar os documentos no prazo”, o travessão tem a função de:',
   '{"A":"Marcar a fala de um personagem.","B":"Isolar uma intercalação.","C":"Introduzir esclarecimento e dar destaque.","D":"Indicar ironia.","E":"Separar sujeito e verbo."}'::jsonb,
   'C', 'Introduz o esclarecimento da exigência, com destaque.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa corretamente pontuada.',
   '{"A":"Estudou; porém não passou.","B":"Estudou; porém, não passou.","C":"Estudou porém; não passou.","D":"Estudou, porém; não passou.","E":"Estudou; porém não, passou."}'::jsonb,
   'B', 'Com ponto e vírgula antes de "porém", a conjunção costuma vir seguida de vírgula.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Em “Os candidatos que estudaram foram aprovados”, a ausência de vírgulas indica que:',
   '{"A":"Todos os candidatos estudaram.","B":"Só os candidatos que estudaram foram aprovados.","C":"Nenhum candidato estudou.","D":"A oração é explicativa.","E":"Não há relação entre estudar e ser aprovado."}'::jsonb,
   'B', 'Oração restritiva: delimita o grupo dos aprovados.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
