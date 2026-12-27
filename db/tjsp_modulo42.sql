-- TJSP — Bloco I (Língua Portuguesa) — Módulo 42: ambiguidade sintática — identificação, causas, resolução e reescrita de períodos ambíguos.
-- O texto original não trazia gabarito e as 25 questões vinham com 4 alternativas: foi acrescentada uma 5ª alternativa (E) a cada uma, no padrão dos demais módulos, e 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 42 (Módulo 42).
delete from days where track = 'tjsp' and week = 101 and day_number = 42;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 42, 'Ambiguidade sintática: identificação, causas, resolução e reescrita de períodos ambíguos')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Ambiguidade: conceito e tipos lexical, sintática e referencial', 30, $$OBJETIVOS
Identificar frases com mais de uma interpretação; reconhecer as causas; entender a influência de pronomes, adjuntos, complementos e da ordem das palavras; corrigir períodos ambíguos; resolver questões de reescrita sem alterar o sentido original.

O QUE É AMBIGUIDADE
Uma palavra, expressão ou construção permite mais de uma interpretação. "O servidor encontrou o diretor com o documento." (1: o servidor encontrou o diretor que estava com o documento; 2: o servidor, com o documento, encontrou o diretor). O problema é a expressão "com o documento", que pode se relacionar a elementos diferentes. Uma frase ambígua não é necessariamente incorreta: pode estar bem estruturada e carecer de clareza. A banca pode apresentar um período e pedir uma reescrita que elimine a ambiguidade sem alterar a informação pretendida.

AMBIGUIDADE LEXICAL
Palavra com mais de um significado. "O banco estava fechado." (instituição financeira ou assento). "O rapaz procurou uma manga." (parte da roupa ou fruta). A interpretação depende do contexto. Para eliminar: "A instituição financeira estava fechada." / "O rapaz procurou uma manga da fruta."

AMBIGUIDADE SINTÁTICA
A organização dos elementos permite diferentes relações sintáticas. "O policial observou o homem com o binóculo." (o policial usou o binóculo, ou o homem estava com o binóculo; "com o binóculo" pode ser adjunto adverbial de instrumento ou termo relacionado ao homem). Reescritas: "Utilizando um binóculo, o policial observou o homem." / "O policial observou o homem que estava com o binóculo."

AMBIGUIDADE REFERENCIAL
Não fica claro a quem ou a que um pronome ou expressão se refere. "João conversou com Pedro depois que ele saiu do trabalho." (quem saiu?). Reescrita: "Depois que Pedro saiu do trabalho, João conversou com ele." Ou: "João saiu do trabalho e, depois, conversou com Pedro." (outra organização dos acontecimentos: use só se for o sentido pretendido).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Possessivo, adjunto adverbial e posição de expressões', 25, $$AMBIGUIDADE POR PRONOME POSSESSIVO
"Maria informou Ana de que sua inscrição havia sido cancelada." (de Maria ou de Ana?). Reescritas: "Maria informou Ana de que a inscrição de Ana havia sido cancelada." / "Maria informou Ana de que a própria inscrição havia sido cancelada." ("a própria inscrição" pode esclarecer a referência a Maria, se esse for o sentido pretendido).

AMBIGUIDADE POR ADJUNTO ADVERBIAL
"O diretor informou ontem que o processo seria encerrado." ("ontem" indica o dia da informação ou o dia do encerramento?). Reescritas: "Ontem, o diretor informou que o processo seria encerrado." (momento da informação); "O diretor informou que, no dia seguinte, o processo seria encerrado." (momento do encerramento, relativo à data em que a informação foi dada). A posição do advérbio pode gerar dúvida.

POSIÇÃO DE EXPRESSÕES
"Apenas os servidores experientes participaram da reunião." (somente os experientes participaram) × "Os servidores experientes participaram apenas da reunião." (a participação deles ficou restrita à reunião). "Apenas" muda de alcance conforme a posição (retoma o Módulo 40).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Adjetivas, sujeito e objeto, reduzidas e subordinadas', 35, $$ORAÇÕES ADJETIVAS
"Os servidores que chegaram atrasados foram advertidos." (restritiva: somente os que chegaram atrasados) × "Os servidores, que chegaram atrasados, foram advertidos." (explicativa: os servidores mencionados chegaram atrasados). "Os candidatos que estudaram foram aprovados." (delimita) × "Os candidatos, que estudaram, foram aprovados." (acrescenta explicação). Atenção: nem toda diferença de interpretação é tecnicamente ambiguidade; muitas vezes a pontuação estabelece dois sentidos distintos e cada construção é clara isoladamente. A banca pode explorar a diferença em questões de pontuação e preservação do sentido.

SUJEITO E OBJETO (ADJETIVO PRÓXIMO DE DOIS SUBSTANTIVOS)
"O pai encontrou o filho nervoso." (quem estava nervoso?). Reescritas: "Nervoso, o pai encontrou o filho." / "O pai encontrou o filho, que estava nervoso." "A professora observou a aluna distraída." → "A professora, que estava distraída, observou a aluna." / "A professora observou a aluna, que estava distraída." Quando houver adjetivo próximo de dois substantivos possíveis, verifique a qual deles se relaciona.

ORAÇÕES REDUZIDAS
Podem gerar dúvida quanto ao sujeito ou à relação entre os acontecimentos. "Ao sair do fórum, o documento foi entregue ao servidor." (a saída é associada ao sujeito "o documento": relação inadequada) → "Ao sair do fórum, o servidor recebeu o documento." "Terminada a audiência, o advogado conversou com o cliente." (clara). Não confunda ambiguidade com erro de correlação de sujeito: a oração reduzida pode ter problema de construção mesmo sem ser propriamente de dupla interpretação.

ORAÇÕES SUBSTANTIVAS COM PRONOME
"O diretor informou ao servidor que seu contrato seria renovado." (do diretor ou do servidor?) → "O diretor informou ao servidor que o contrato do servidor seria renovado." "O funcionário comunicou ao gerente que estava atrasado." (quem estava atrasado?) → "O funcionário comunicou ao gerente: “Estou atrasado.”" ou "O funcionário comunicou ao gerente que o próprio gerente estava atrasado." A escolha depende da informação original.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Ordem dos termos, polissemia e estratégias de correção', 30, $$ORDEM DOS TERMOS
"O servidor somente analisou os documentos." (restringe a ação: apenas analisou, sem outras atividades) × "Somente o servidor analisou os documentos." (restringe o sujeito: ninguém além dele). "O juiz julgou o processo rapidamente." (modo) × "Rapidamente, o juiz julgou o processo." (o advérbio passa a ter maior destaque sobre o acontecimento como um todo). A posição altera o foco informativo e, em certas construções, provoca ambiguidade.

POLISSEMIA × AMBIGUIDADE
Polissemia: uma palavra com vários significados relacionados ou possíveis ("A cabeça do aluno doía." — sentido habitual; "Ele é a cabeça do setor." — sentido figurado: liderança). Ambiguidade: uma construção permite mais de uma interpretação ("O aluno viu o professor com o telescópio." — não está claro quem estava com o telescópio ou quem o utilizou). Pegadinha: uma palavra polissêmica não torna automaticamente a frase ambígua; o contexto pode eliminar a dúvida.

COMO CORRIGIR
1) Repetir o substantivo: "João contou a Pedro que seu carro estava quebrado." → "...que o carro de Pedro estava quebrado." 2) Substituir o pronome por expressão nominal: "Maria disse a Ana que sua prova havia sido anulada." → "...que a prova de Ana havia sido anulada." 3) Alterar a ordem dos termos: "O servidor encontrou o diretor com o documento." → "Com o documento em mãos, o servidor encontrou o diretor." 4) Usar oração subordinada: "O funcionário observou o homem com a mochila." → "O funcionário observou o homem que carregava a mochila." 5) Pontuação adequada: "Os candidatos que estudaram foram aprovados." → se todos estudaram: "Os candidatos, que estudaram, foram aprovados." A pontuação não deve ser usada para simplesmente mudar o sentido: precisa corresponder à informação pretendida.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Reescrita na VUNESP, pegadinhas e resumo', 15, $$QUESTÕES DE REESCRITA
A banca pode pedir a alternativa que: elimine a ambiguidade; preserve o sentido; mantenha a correção gramatical; evite repetição desnecessária; torne a referência pronominal clara; organize adequadamente os termos. "Paulo informou Carlos de que sua nomeação havia sido publicada." → reescrita que esclareça que a nomeação é de Carlos: "Paulo informou Carlos de que a nomeação de Carlos havia sido publicada." (a substituição de "sua" por "de Carlos" elimina a ambiguidade referencial).

PEGADINHAS
1) Pronome possessivo: "seu" e "sua" podem retomar mais de um referente. 2) Pronome pessoal: "ele" pode não indicar quem praticou a ação. 3) Adjunto adverbial: "ontem", "com o documento", "rapidamente" podem gerar dúvida de associação. 4) Adjetivo: pode parecer ligado a mais de um substantivo. 5) Palavra polissêmica: sentidos diferentes. 6) Posição dos termos: altera foco ou sentido. 7) Pontuação: vírgulas mudam a classificação e o significado das orações.

RESUMO
Lexical: palavra com mais de um significado. Sintática: mais de uma relação entre os termos. Referencial: dúvida sobre o referente de pronome ou expressão. Possessivos: "seu" e "sua" geram dúvida. Adjuntos adverbiais: a posição provoca dupla interpretação. Adjetivos: verificar a qual substantivo se referem. Orações adjetivas: as vírgulas modificam a interpretação. Ordem dos termos: altera foco e sentido. Reescrita: eliminar a dúvida sem modificar a informação.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Identificação de ambiguidade', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Adjuntos, adjetivos, reduzidas, comunicar com ambiguidade e reescrita.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Sentido figurado, pontuação explicativa, possessivo e conceito geral de ambiguidade.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: tipos de ambiguidade, estratégias de correção, restritiva × explicativa e polissemia.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico ambiguidade lexical e sintática; identifico problemas de referência pronominal; reconheço ambiguidade provocada por "seu" e "sua"; identifico o alcance de "apenas" e "somente"; entendo a diferença entre oração adjetiva restritiva e explicativa; reescrevo períodos ambíguos; preservo o sentido original ao eliminar uma ambiguidade. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
As 25 questões vinham com 4 alternativas: foi acrescentada uma quinta (E) a cada uma, no padrão dos outros módulos (o gabarito não mudou). A seção que tratava "ambiguidade causada pela coordenação" na verdade traz orações substantivas com pronome; o título foi corrigido. A segunda reescrita do exemplo de "ontem" foi reformulada para deixar clara a referência ("no dia seguinte"). Na questão 18, a alternativa mais clara é a B, que repete o sujeito ("Carlos revisou"); a C ainda deixa dúvida sobre quem revisou.

PRÓXIMO MÓDULO
Módulo 43 — ortografia oficial: emprego de letras, grafias semelhantes, dificuldades ortográficas e palavras frequentemente confundidas. Começa a parte de ortografia e convenções da escrita.
Marque este bloco como concluído para fechar o Módulo 42.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a frase que apresenta ambiguidade referencial.',
   '{"A":"O servidor entregou o relatório ao diretor.","B":"João conversou com Pedro quando ele chegou.","C":"O candidato realizou a prova pela manhã.","D":"A comissão publicou o resultado ontem.","E":"A servidora recebeu o resultado do concurso."}'::jsonb,
   'B', '"Ele" pode ser João ou Pedro.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O policial observou o homem com o binóculo”, a ambiguidade ocorre porque:',
   '{"A":"O verbo está no tempo errado.","B":"A expressão “com o binóculo” pode se relacionar ao policial ou ao homem.","C":"O sujeito está oculto.","D":"O objeto direto não existe.","E":"O objeto está no plural."}'::jsonb,
   'B', 'A expressão pode ser instrumento ou característica do homem.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa que elimina a ambiguidade de “Maria avisou Ana que sua inscrição havia sido cancelada”, considerando que a inscrição era de Ana.',
   '{"A":"Maria avisou Ana que a inscrição de Ana havia sido cancelada.","B":"Maria avisou Ana que sua inscrição havia sido cancelada.","C":"Maria avisou que a inscrição dela havia sido cancelada.","D":"Maria avisou Ana sobre a inscrição.","E":"Maria avisou Ana que ela teve a inscrição cancelada."}'::jsonb,
   'A', 'Troca o possessivo por "de Ana".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A frase “O banco estava fechado” pode apresentar ambiguidade lexical porque:',
   '{"A":"O verbo está no plural.","B":"A palavra “banco” possui mais de um significado possível.","C":"Não existe sujeito.","D":"O predicado está incompleto.","E":"O verbo está na voz passiva."}'::jsonb,
   'B', 'Banco: instituição ou assento.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a reescrita que esclarece que o servidor estava com o documento: “O servidor encontrou o diretor com o documento.”',
   '{"A":"O servidor encontrou o diretor que estava com o documento.","B":"Com o documento em mãos, o servidor encontrou o diretor.","C":"O diretor encontrou o servidor com o documento.","D":"O servidor encontrou o diretor, que utilizava o documento.","E":"O servidor, sem o documento, encontrou o diretor."}'::jsonb,
   'B', 'A ordem esclarece quem estava com o documento.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “O pai encontrou o filho nervoso”, a ambiguidade decorre:',
   '{"A":"Da ausência de verbo.","B":"Da possível associação do adjetivo “nervoso” a diferentes substantivos.","C":"Da presença de conjunção.","D":"Da falta de preposição.","E":"Do uso de crase."}'::jsonb,
   'B', '"Nervoso" pode se referir ao pai ou ao filho.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a frase em que “apenas” restringe o sujeito.',
   '{"A":"O servidor apenas analisou os documentos.","B":"O servidor analisou apenas os documentos.","C":"Apenas o servidor analisou os documentos.","D":"O servidor analisou os documentos apenas ontem.","E":"O servidor só analisou os documentos."}'::jsonb,
   'C', '"Apenas o servidor" = ninguém além dele.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'A frase “Os candidatos que estudaram foram aprovados” apresenta oração adjetiva:',
   '{"A":"Explicativa.","B":"Restritiva.","C":"Substantiva subjetiva.","D":"Adverbial causal.","E":"Coordenada sindética explicativa."}'::jsonb,
   'B', 'Delimita quais candidatos foram aprovados.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Ao inserir vírgulas em “Os candidatos que estudaram foram aprovados”, a oração adjetiva passa a ser:',
   '{"A":"Restritiva.","B":"Explicativa.","C":"Substantiva objetiva.","D":"Adverbial temporal.","E":"Substantiva subjetiva."}'::jsonb,
   'B', 'Entre vírgulas, acrescenta informação.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa que elimina a ambiguidade de “João informou Pedro de que seu contrato seria renovado”, considerando que o contrato era de Pedro.',
   '{"A":"João informou Pedro de que o contrato de Pedro seria renovado.","B":"João informou Pedro de que seu contrato seria renovado.","C":"João informou de que o contrato seria renovado.","D":"João informou Pedro sobre seu contrato.","E":"João informou Pedro de que o contrato lhe seria renovado."}'::jsonb,
   'A', 'Explicita o possuidor.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “O diretor informou ontem que o processo seria encerrado”, a posição de “ontem” pode gerar dúvida sobre:',
   '{"A":"O sujeito do verbo informar.","B":"O momento da informação ou do encerramento.","C":"O objeto direto de informar.","D":"A concordância do verbo.","E":"O objeto indireto da oração."}'::jsonb,
   'B', '"Ontem" pode se ligar a "informou" ou a "seria encerrado".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta polissemia, mas não necessariamente ambiguidade no contexto.',
   '{"A":"O banco da praça estava quebrado.","B":"O servidor encontrou o diretor com o documento.","C":"João avisou Pedro que ele seria transferido.","D":"O professor viu o aluno com o telescópio.","E":"O candidato viu o professor com o binóculo."}'::jsonb,
   'A', 'O contexto ("da praça") elimina a dúvida sobre "banco". As demais têm ambiguidade sintática ou referencial.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A frase “Ao sair do fórum, o documento foi entregue ao servidor” apresenta problema porque:',
   '{"A":"O documento não pode ser sujeito.","B":"A oração reduzida associa a saída ao documento, produzindo uma relação inadequada.","C":"O verbo está no futuro.","D":"A preposição “ao” está incorreta.","E":"O verbo “sair” é transitivo direto."}'::jsonb,
   'B', 'Quem saiu deveria ser o sujeito da principal.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a reescrita que esclarece que a professora estava distraída: “A professora observou a aluna distraída.”',
   '{"A":"Distraída, a professora observou a aluna.","B":"A professora observou a aluna, que estava distraída.","C":"A professora, que observou a aluna, estava distraída.","D":"A aluna observou a professora distraída.","E":"A aluna, que estava distraída, observou a professora."}'::jsonb,
   'A', 'O adjetivo deslocado se liga ao sujeito.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'A frase “O funcionário comunicou ao gerente que estava atrasado” é ambígua porque:',
   '{"A":"O verbo comunicar é intransitivo.","B":"Não está claro se quem estava atrasado era o funcionário ou o gerente.","C":"O sujeito está no plural.","D":"O verbo está na voz passiva.","E":"O verbo está no pretérito perfeito."}'::jsonb,
   'B', 'O sujeito de "estava" não está explícito.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Qual alternativa elimina a ambiguidade de “O funcionário comunicou ao gerente que estava atrasado”, considerando que o funcionário estava atrasado?',
   '{"A":"O funcionário comunicou ao gerente que este estava atrasado.","B":"O funcionário comunicou ao gerente: “Estou atrasado.”","C":"O funcionário comunicou ao gerente que ele estava atrasado.","D":"O funcionário comunicou que o gerente estava atrasado.","E":"O funcionário comunicou ao gerente que o gerente estava atrasado."}'::jsonb,
   'B', 'O discurso direto deixa claro quem está atrasado.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “O diretor encontrou o assessor preocupado”, a expressão “preocupado” pode:',
   '{"A":"Ser interpretada como característica do diretor ou do assessor.","B":"Ser obrigatoriamente objeto direto.","C":"Indicar finalidade.","D":"Ser uma conjunção adversativa.","E":"Indicar condição obrigatória."}'::jsonb,
   'A', 'Pode se ligar a qualquer dos dois substantivos.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta maior clareza referencial.',
   '{"A":"Carlos entregou o processo a Marcos depois que ele o revisou.","B":"Carlos entregou o processo a Marcos depois que Carlos revisou o processo.","C":"Carlos entregou o processo a Marcos depois que o revisou.","D":"Carlos entregou-lhe o processo depois que ele o revisou.","E":"Carlos entregou o processo a Marcos depois que ele revisou."}'::jsonb,
   'B', 'Repete o sujeito e elimina a dúvida.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'A frase “O servidor somente analisou o processo” indica que:',
   '{"A":"Somente o servidor realizou a análise.","B":"A atividade realizada pelo servidor ficou restrita à análise.","C":"O processo foi analisado por todos.","D":"Ninguém analisou o processo.","E":"O servidor foi o único a analisar o processo."}'::jsonb,
   'B', '"Somente" antes do verbo restringe a ação.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a ambiguidade foi eliminada pela alteração da ordem dos termos.',
   '{"A":"O diretor encontrou o servidor com o relatório.","B":"Com o relatório em mãos, o servidor encontrou o diretor.","C":"O servidor encontrou o diretor que estava com o relatório.","D":"O diretor encontrou o servidor que estava com o relatório.","E":"O diretor encontrou o servidor, com o relatório."}'::jsonb,
   'B', 'A adjunta deslocada para o início esclarece quem tem o relatório. C e D usam oração relativa.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “A cabeça do setor apresentou o relatório”, a palavra “cabeça” foi empregada:',
   '{"A":"Exclusivamente em sentido anatômico.","B":"Em sentido figurado, indicando liderança ou responsável.","C":"Como pronome relativo.","D":"Como conjunção integrante.","E":"Como verbo auxiliar."}'::jsonb,
   'B', 'Polissemia: sentido figurado.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação contribui para uma interpretação explicativa.',
   '{"A":"Os servidores que chegaram atrasados foram advertidos.","B":"Os servidores, que chegaram atrasados, foram advertidos.","C":"Os servidores chegaram atrasados e foram advertidos.","D":"Os servidores chegaram, atrasados foram advertidos.","E":"Os servidores chegaram atrasados, advertidos."}'::jsonb,
   'B', 'Oração entre vírgulas: explicativa.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'A ambiguidade em “O diretor informou ao servidor que seu pedido foi aceito” decorre principalmente:',
   '{"A":"Da concordância nominal.","B":"Da possibilidade de o possessivo “seu” retomar mais de um referente.","C":"Do uso de voz passiva.","D":"Da ausência de sujeito.","E":"Do uso de crase."}'::jsonb,
   'B', '"Seu" pode ser do diretor ou do servidor.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Considerando que o pedido era do servidor, assinale a reescrita mais clara.',
   '{"A":"O diretor informou ao servidor que o pedido do servidor foi aceito.","B":"O diretor informou ao servidor que seu pedido foi aceito.","C":"O diretor informou que o pedido dele foi aceito.","D":"O diretor informou ao servidor sobre o pedido.","E":"O diretor informou ao servidor que o pedido dele foi aceito."}'::jsonb,
   'A', 'Explicita o possuidor.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a afirmação correta sobre ambiguidade.',
   '{"A":"Toda frase ambígua apresenta erro gramatical.","B":"Toda palavra polissêmica torna a frase ambígua.","C":"Uma frase pode estar gramaticalmente correta e ainda permitir interpretações diferentes.","D":"A ambiguidade só ocorre quando há pronome possessivo.","E":"A ambiguidade independe do contexto."}'::jsonb,
   'C', 'Ambiguidade é falta de clareza, não necessariamente erro.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'A frase “A manga estava rasgada” apresenta ambiguidade:',
   '{"A":"Lexical, porque “manga” tem mais de um significado.","B":"Referencial, por causa de um pronome.","C":"Sintática, por causa de um adjunto adverbial.","D":"Nenhuma, pois toda frase tem sentido único.","E":"Verbal, por causa do tempo."}'::jsonb,
   'A', 'Manga: parte da roupa ou fruta (sem contexto).'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Carlos disse a Pedro que ele seria promovido”, a ambiguidade é:',
   '{"A":"Lexical.","B":"Referencial.","C":"Causada por pontuação.","D":"Causada por polissemia.","E":"Inexistente."}'::jsonb,
   'B', '"Ele" pode ser Carlos ou Pedro.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “O diretor afirmou hoje que a reunião seria cancelada”, a posição de “hoje” pode causar dúvida porque:',
   '{"A":"Não há verbo.","B":"Pode indicar o momento da afirmação ou o do cancelamento.","C":"É um pronome relativo.","D":"Altera a concordância verbal.","E":"Indica finalidade."}'::jsonb,
   'B', 'O advérbio pode se associar a duas orações.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'A reescrita “Ontem, o diretor informou que o processo seria encerrado” esclarece que “ontem” indica:',
   '{"A":"O momento da informação.","B":"O momento do encerramento.","C":"Nenhum momento.","D":"A causa do encerramento.","E":"A finalidade da informação."}'::jsonb,
   'A', 'O advérbio deslocado se liga a "informou".'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'A frase “Os candidatos, que estudaram, foram aprovados” indica que:',
   '{"A":"Só alguns candidatos estudaram.","B":"Os candidatos mencionados estudaram e foram aprovados.","C":"Nenhum candidato foi aprovado.","D":"A oração é restritiva.","E":"Nenhum candidato estudou."}'::jsonb,
   'B', 'Oração explicativa.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'A melhor correção de “Ao sair do fórum, o documento foi entregue ao servidor” é:',
   '{"A":"Ao sair do fórum, o servidor recebeu o documento.","B":"Ao sair do fórum, o documento saiu.","C":"Ao sair do fórum, entregue o documento.","D":"Ao sair, o fórum entregou o documento.","E":"Ao sair do fórum, entregou-se o servidor."}'::jsonb,
   'A', 'O sujeito da principal é quem saiu.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   '“João contou a Pedro que o carro de Pedro estava quebrado” elimina a ambiguidade por meio de:',
   '{"A":"Repetição do substantivo no lugar do possessivo.","B":"Mudança de pontuação.","C":"Uso de conjunção.","D":"Mudança de tempo verbal.","E":"Voz passiva."}'::jsonb,
   'A', 'Explicita o possuidor.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Somente o servidor analisou os documentos”, “somente” restringe:',
   '{"A":"O sujeito.","B":"O verbo.","C":"O objeto.","D":"O tempo.","E":"O lugar."}'::jsonb,
   'A', 'Ninguém além do servidor analisou.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “Ele é a cabeça do setor”, a palavra “cabeça” está em:',
   '{"A":"Sentido figurado.","B":"Sentido literal.","C":"Sentido anatômico.","D":"Função de verbo.","E":"Função de conjunção."}'::jsonb,
   'A', 'Indica liderança.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   '“O aluno viu o professor com o telescópio” apresenta ambiguidade:',
   '{"A":"Sintática.","B":"Lexical.","C":"Fonética.","D":"Ortográfica.","E":"Nenhuma."}'::jsonb,
   'A', '"Com o telescópio" pode se ligar ao aluno ou ao professor.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'A reescrita “O funcionário observou o homem que carregava a mochila” elimina a ambiguidade por meio de:',
   '{"A":"Uma oração subordinada adjetiva.","B":"Voz passiva.","C":"Discurso direto.","D":"Elipse.","E":"Uma conjunção coordenativa."}'::jsonb,
   'A', 'A oração "que carregava a mochila" caracteriza o homem.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Sobre “Os servidores que chegaram atrasados foram advertidos” e “Os servidores, que chegaram atrasados, foram advertidos”, é correto afirmar que:',
   '{"A":"São sempre ambíguas.","B":"Têm sentidos distintos, e cada construção é clara isoladamente.","C":"Têm o mesmo sentido.","D":"Ambas são incorretas.","E":"Ambas expressam só finalidade."}'::jsonb,
   'B', 'A pontuação estabelece dois sentidos distintos; não é exatamente ambiguidade.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
