-- TJSP — Bloco I (Língua Portuguesa) — Módulo 40: reescrita de frases e substituição de expressões — preservação do sentido, correção gramatical e equivalência sintática.
-- O texto original não trazia gabarito e as 25 questões vinham com 4 alternativas; foi acrescentada uma 5ª alternativa (E) a cada uma, no padrão dos demais módulos, e 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 40 (Módulo 40).
delete from days where track = 'tjsp' and week = 101 and day_number = 40;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 40, 'Reescrita de frases e substituição de expressões: preservação do sentido, correção gramatical e equivalência sintática')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'O que é reescrita e os três critérios', 20, $$O QUE É REESCRITA DE FRASES
Apresentar uma frase ou trecho de outra maneira, com palavras, expressões ou estruturas diferentes, preservando as informações essenciais. A banca apresenta uma frase e pergunta qual alternativa poderia substituí-la sem prejudicar: o sentido original, a correção gramatical, a relação entre as ideias, a coerência do texto e a intenção comunicativa do autor.
"Embora estivesse cansado, o servidor concluiu o trabalho." → "Apesar do cansaço, o servidor concluiu o trabalho." (preserva a concessão: o cansaço existia, mas não impediu). × "Como estava cansado, o servidor concluiu o trabalho." (não preserva: "como" estabelece causa). Regra fundamental: uma frase pode estar gramaticalmente correta e ser alternativa errada porque modifica o sentido.

OS TRÊS CRITÉRIOS
1) Equivalência semântica: preservar o sentido. "O candidato foi aprovado porque estudou bastante." → "...visto que estudou bastante." (causa) × "...embora tenha estudado bastante." (concessão: a ideia mudou).
2) Equivalência sintática: preservar a relação gramatical entre os elementos, mesmo mudando a estrutura. "A comissão analisou os documentos." → "Os documentos foram analisados pela comissão." (ativa → passiva analítica; o acontecimento e os participantes foram preservados).
3) Correção gramatical: a nova construção deve respeitar a norma-padrão. "O servidor obedeceu ao regulamento." → "O regulamento foi obedecido pelo servidor." (correta) × "O regulamento foi obedecido o servidor." (problema de organização sintática).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Substituição de conjunções e conectivos', 30, $$Não basta conhecer o significado isolado de uma conjunção: verifique a relação que ela estabelece no contexto.

CAUSAIS
Porque → visto que, uma vez que, já que, dado que; como (no início da oração) → uma vez que. "O candidato foi aprovado porque estudou bastante." → "..., visto que estudou bastante." / "..., uma vez que..." / "..., já que...". Pegadinha: "porque" nem sempre é causal; pode introduzir explicação, justificativa ou finalidade em estruturas específicas.

CONCESSIVAS
Embora → ainda que, mesmo que, apesar de que; apesar de → não obstante; mesmo que → conquanto. "Embora estivesse cansado, o servidor continuou trabalhando." → "Ainda que estivesse cansado, ..." ou "Apesar do cansaço, ...". Estrutura: "embora estivesse cansado" (conjunção + oração com verbo) × "apesar do cansaço" (locução prepositiva + expressão nominal); a concessão se preserva.

ADVERSATIVAS
Mas → porém, contudo, entretanto; entretanto → todavia; todavia → não obstante (conforme o contexto). "O candidato estudou bastante, mas não conseguiu a aprovação." → "...; entretanto, não conseguiu a aprovação." Não confunda adversidade com concessão: as duas contrastam ideias, mas a organização sintática é diferente.

CONCLUSIVAS
Portanto → logo, por conseguinte, assim; por isso → desse modo; dessa forma → consequentemente. "O candidato não revisou o conteúdo; portanto, cometeu vários erros." → "...; por isso, cometeu vários erros."

FINAIS
Para que → a fim de que; a fim de que → com o objetivo de que; para → a fim de; com a finalidade de → com o propósito de. "O candidato revisou a matéria para que pudesse melhorar seu desempenho." → "...a fim de que pudesse melhorar seu desempenho."

CONDICIONAIS
Se → caso; desde que → contanto que; contanto que → desde que; a menos que → salvo se. "Se o candidato estudar, poderá melhorar seu desempenho." → "Caso o candidato estude, poderá melhorar seu desempenho." (a substituição pode exigir alteração no modo verbal). "Desde que" pode expressar condição ou tempo: "Desde que estude, poderá ser aprovado." (condição) × "Desde que chegou, está trabalhando." (tempo).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Orações e expressões nominais; voz ativa e passiva', 30, $$ORAÇÃO → EXPRESSÃO NOMINAL
"Embora estivesse cansado, continuou trabalhando." → "Apesar do cansaço, continuou trabalhando." (o verbo "estivesse" foi substituído pelo substantivo "cansaço"). "Como não houve planejamento, ocorreram problemas." → "Em razão da falta de planejamento, ocorreram problemas." (causa mantida). Exemplos: embora estivesse doente → apesar da doença; porque não havia recursos → devido à falta de recursos; quando terminou a reunião → após o término da reunião; para que fosse aprovado → para sua aprovação; se houver necessidade → em caso de necessidade. Nem toda transformação é automaticamente equivalente: observe tempo, sujeito, condição e relação lógica.

EXPRESSÃO NOMINAL → ORAÇÃO
"Apesar da dificuldade, o candidato concluiu a prova." → "Embora tivesse dificuldades, o candidato concluiu a prova." "Devido à falta de documentos, o processo foi suspenso." → "Como faltavam documentos, o processo foi suspenso." (causa preservada).

VOZ ATIVA E VOZ PASSIVA
Ativa: "A comissão analisou os recursos." (sujeito: a comissão; objeto direto: os recursos). Passiva analítica: "Os recursos foram analisados pela comissão." (sujeito paciente: os recursos; locução: foram analisados; agente da passiva: pela comissão). Cuidados: o objeto direto da ativa vira sujeito paciente; o sujeito da ativa pode virar agente da passiva; o auxiliar mantém o tempo verbal; o particípio concorda com o sujeito paciente; o sentido é preservado. "Os servidores organizaram os arquivos." → "Os arquivos foram organizados pelos servidores." (errado: "Os arquivos foi organizado pelos servidores.").
Passiva sintética: "Vendem-se apartamentos." → "Apartamentos são vendidos." (SE: partícula apassivadora). Concordância: "Vende-se uma casa." / "Vendem-se duas casas." Não confunda com "Precisa-se de funcionários." (VTI; SE: índice de indeterminação; verbo no singular).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Sinônimos, pronomes, ordem dos termos e pontuação', 30, $$SINÔNIMOS
A substituição precisa preservar o significado no contexto. "O servidor foi diligente na execução da tarefa." → "cuidadoso", "zeloso" ou "aplicado" (conforme o contexto). Nem todos os sinônimos são intercambiáveis em qualquer frase: "O candidato foi aprovado." → "classificado" pode alterar a informação (classificado: obteve classificação; aprovado: alcançou o resultado previsto). Pegadinha: palavra aparentemente sinônima que altera intensidade, avaliação ou informação.

PRONOMES E EXPRESSÕES REFERENCIAIS
"O servidor entregou o documento ao diretor." → "O servidor entregou-lhe o documento." ("lhe" retoma o diretor: objeto indireto). "A comissão analisou os documentos e arquivou os documentos." → "A comissão analisou os documentos e os arquivou." ("os" retoma "os documentos"). Atenção à referência: "João conversou com Pedro quando ele chegou." (quem chegou?) → "Quando Pedro chegou, João conversou com ele." A substituição deve manter o referente correto.

ORDEM DOS TERMOS
"Durante a reunião, o diretor apresentou os resultados." → "O diretor apresentou os resultados durante a reunião." (a circunstância é a mesma). Mas a mudança de posição pode alterar o foco ou o alcance: "Apenas o diretor analisou os documentos." (somente o diretor realizou a análise) × "O diretor analisou apenas os documentos." (analisou somente os documentos, e não outros materiais). "Somente o servidor recebeu o documento." × "O servidor recebeu somente o documento." não têm necessariamente a mesma informação.

PONTUAÇÃO
Sem vírgulas: "Os servidores que concluíram o curso receberão certificado." (restritiva: delimita quais servidores). Com vírgulas: "Os servidores, que concluíram o curso, receberão certificado." (explicativa: a conclusão do curso é informação sobre os servidores mencionados). "Não espere." × "Não, espere." A pontuação modifica as relações sintáticas e semânticas; não é detalhe estético.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Tempo e modo, quantificadores, modalidade, negação e pegadinhas', 30, $$TEMPO E MODO VERBAL
Uma reescrita pode preservar a estrutura geral e mudar a referência temporal ou o grau de certeza. "O candidato estudará para a prova." → "O candidato estudou para a prova." (mudou o tempo). "Se o candidato estudar, poderá ser aprovado." → "Se o candidato estudasse, poderia ser aprovado." (hipótese em outro cenário, não condição equivalente). Correlação: "Se estudar, será aprovado." (condição possível ou aberta); "Se estudasse, seria aprovado." (hipótese); "Se tivesse estudado, teria sido aprovado." (hipótese não realizada no passado).

QUANTIFICADORES E INTENSIDADE
Todos (totalidade); alguns (parte de um conjunto); muitos (grande quantidade não especificada); poucos; nenhum (ausência total); sempre (totalidade das ocasiões); frequentemente (alta frequência, sem totalidade); raramente; apenas (restrição ou exclusividade); principalmente (destaque, sem exclusividade). "Todos os candidatos realizaram a prova." → "Alguns candidatos realizaram a prova." altera a informação. "O servidor sempre cumpre os prazos." → "frequentemente" não garante que cumpra todos.

MODALIDADE
Pode (possibilidade ou permissão); deve (obrigação ou probabilidade); precisa (necessidade); consegue (capacidade ou possibilidade efetiva); pretende (intenção); certamente (certeza); talvez (dúvida). "O servidor pode apresentar o recurso." × "O servidor deve apresentar o recurso." não são equivalentes. "O candidato pretende estudar." → "O candidato estudará." transforma intenção em afirmação de ação futura.

NEGAÇÃO
"Nem todos os candidatos foram aprovados." (pelo menos alguns não foram) × "Todos os candidatos não foram aprovados." (construção ambígua) × "Nenhum candidato foi aprovado." (mais forte: nega a aprovação de todos). "Nem todos" não equivale a "nenhum".

OITO PEGADINHAS
1) Conectivo aparentemente equivalente ("embora" ≠ "porque"). 2) Quantificador ("alguns" ≠ "todos"). 3) Modalidade ("pode" ≠ "deve"). 4) Posição de advérbios ("apenas o servidor" ≠ "o servidor apenas"). 5) Pontuação (restritiva × explicativa). 6) Voz verbal (não alterar tempo nem concordância). 7) Sinônimos (próximos, não equivalentes em todos os contextos). 8) Negação ("nem todos" ≠ "nenhum").

RESUMO
Conectivos: preservar causa, concessão, oposição, condição e conclusão. Voz verbal: transformar sem alterar o sentido. Orações: ↔ expressões nominais. Sinônimos: verificar o contexto. Pronomes: preservar o referente. Pontuação: observar efeitos. Advérbios: posição e alcance. Tempos verbais: referência temporal. Quantificadores: alguns, todos, nenhum, muitos. Modalidade: possibilidade, obrigação, intenção.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Reescrita e equivalência', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Quantificadores, modalidade, negação, correlação verbal e pronomes.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Sinônimo contextual, intenção, equivalência temporal, conclusão e reescrita com voz passiva.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: expressão nominal, voz passiva, pronome, ambiguidade, quantificador, desde que, negação e passiva sintética.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Memorização, ajustes e próximo módulo', 8, $$O QUE MEMORIZAR
1) Reescrita correta exige preservação do sentido e correção gramatical. 2) Conectivos diferentes podem estabelecer relações diferentes. 3) A mudança de voz exige atenção à concordância e ao tempo. 4) A posição de advérbios pode modificar o alcance da informação. 5) A pontuação pode alterar o sentido de uma oração. 6) Quantificadores e palavras de intensidade são pegadinhas frequentes. 7) Uma palavra aparentemente sinônima pode não ser equivalente no contexto. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
As 25 questões vinham com 4 alternativas: foi acrescentada uma quinta alternativa (E) a cada uma, no padrão dos outros módulos (o gabarito não mudou). Na questão 20, a alternativa B afirmava que "os" retoma "os servidores"; o pronome retoma "os documentos", o que a torna errada, e a resposta é a A.

PRÓXIMO MÓDULO
Módulo 41 — paralelismo sintático e semântico: estruturas equivalentes, correção de construções e clareza textual.
Marque este bloco como concluído para fechar o Módulo 40.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que preserva o sentido de: “Embora estivesse cansado, o servidor concluiu o trabalho.”',
   '{"A":"Como estava cansado, o servidor concluiu o trabalho.","B":"Apesar do cansaço, o servidor concluiu o trabalho.","C":"Porque estava cansado, o servidor concluiu o trabalho.","D":"Desde que estivesse cansado, o servidor concluiu o trabalho.","E":"Mesmo que estivesse cansado, o servidor não concluiu o trabalho."}'::jsonb,
   'B', 'Preserva a concessão. A e C transformam o cansaço em causa.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A expressão “visto que”, em “O processo foi suspenso, visto que faltavam documentos”, pode ser substituída, sem alteração essencial de sentido, por:',
   '{"A":"Embora.","B":"Portanto.","C":"Uma vez que.","D":"Ainda que.","E":"Contudo."}'::jsonb,
   'C', '"Uma vez que" também é causal.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa que mantém a relação adversativa de: “O candidato estudou muito, mas não foi aprovado.”',
   '{"A":"O candidato estudou muito; contudo, não foi aprovado.","B":"O candidato estudou muito; portanto, não foi aprovado.","C":"O candidato estudou muito, porque não foi aprovado.","D":"O candidato estudou muito, embora tenha sido aprovado.","E":"O candidato estudou muito; logo, não foi aprovado."}'::jsonb,
   'A', '"Contudo" é adversativo, como "mas".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A frase “O servidor revisou o documento para que não houvesse erros” pode ser reescrita corretamente como:',
   '{"A":"O servidor revisou o documento, embora não houvesse erros.","B":"O servidor revisou o documento a fim de evitar erros.","C":"O servidor revisou o documento, visto que não havia erros.","D":"O servidor revisou o documento, portanto não havia erros.","E":"O servidor revisou o documento, pois não havia erros."}'::jsonb,
   'B', 'Preserva a finalidade.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa que mantém o sentido de: “Se houver necessidade, o prazo será prorrogado.”',
   '{"A":"Embora haja necessidade, o prazo será prorrogado.","B":"Caso haja necessidade, o prazo será prorrogado.","C":"Porque há necessidade, o prazo será prorrogado.","D":"Quando houver necessidade, o prazo será prorrogado.","E":"Embora houvesse necessidade, o prazo não será prorrogado."}'::jsonb,
   'B', '"Caso" é condicional, como "se".'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a transformação correta da voz ativa para a passiva: “A comissão publicou o resultado.”',
   '{"A":"O resultado publicou a comissão.","B":"O resultado foi publicado pela comissão.","C":"A comissão foi publicada pelo resultado.","D":"O resultado será publicado pela comissão.","E":"O resultado era publicado pela comissão."}'::jsonb,
   'B', 'Preserva o pretérito perfeito e o sentido.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'A frase “Vendem-se apartamentos” apresenta equivalência correta em:',
   '{"A":"Apartamentos vendem os proprietários.","B":"Apartamentos são vendidos.","C":"Vende apartamentos pelos proprietários.","D":"Apartamentos foi vendido.","E":"Apartamentos vendeu-se."}'::jsonb,
   'B', 'Passiva sintética = passiva analítica.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa gramaticalmente correta.',
   '{"A":"Precisa-se de funcionários qualificados.","B":"Precisam-se de funcionários qualificados.","C":"Precisam-se funcionários qualificados.","D":"Precisam de-se funcionários qualificados.","E":"Precisa-se funcionários qualificados."}'::jsonb,
   'A', 'Índice de indeterminação: verbo no singular e preposição "de".'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Em “Apenas o diretor analisou os documentos”, a palavra “apenas” restringe:',
   '{"A":"Os documentos analisados.","B":"A pessoa que realizou a análise.","C":"O tempo da análise.","D":"A finalidade da análise.","E":"A quantidade de documentos."}'::jsonb,
   'B', 'Restringe o sujeito.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A reescrita “O diretor analisou apenas os documentos” indica que:',
   '{"A":"Somente o diretor realizou a análise.","B":"O diretor analisou os documentos e nada mais, no sentido da restrição indicada.","C":"Ninguém além do diretor teve acesso aos documentos.","D":"Os documentos foram analisados por todos.","E":"Ninguém, exceto o diretor, analisou documentos."}'::jsonb,
   'B', 'A restrição passa ao objeto: ele analisou somente os documentos.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'A substituição de “todos os servidores” por “alguns servidores” provoca:',
   '{"A":"Manutenção integral do sentido.","B":"Alteração do alcance da afirmação.","C":"Apenas alteração estilística.","D":"Erro obrigatório de concordância.","E":"Eliminação da referência aos servidores."}'::jsonb,
   'B', 'De totalidade passa a parte do conjunto.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a frase que preserva o sentido de: “Nem todos os candidatos foram aprovados.”',
   '{"A":"Nenhum candidato foi aprovado.","B":"Todos os candidatos foram aprovados.","C":"Alguns candidatos não foram aprovados.","D":"Todos os candidatos foram reprovados.","E":"Nenhum candidato foi reprovado."}'::jsonb,
   'C', '"Nem todos" = pelo menos alguns não foram.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A substituição de “pode apresentar o recurso” por “deve apresentar o recurso” pode:',
   '{"A":"Preservar sempre o sentido.","B":"Alterar a modalidade, de possibilidade ou permissão para obrigação ou probabilidade.","C":"Eliminar a necessidade de sujeito.","D":"Transformar a frase em voz passiva.","E":"Manter o sentido, porque “pode” e “deve” são sinônimos."}'::jsonb,
   'B', 'Mudam as modalidades.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a pontuação altera a classificação da oração adjetiva.',
   '{"A":"Os candidatos que estudaram foram aprovados.","B":"Os candidatos, que estudaram, foram aprovados.","C":"Os candidatos estudaram e foram aprovados.","D":"Os candidatos que estudaram e revisaram foram aprovados.","E":"Os candidatos estudaram; foram aprovados."}'::jsonb,
   'B', 'Com vírgulas, a oração restritiva da A passa a ser explicativa.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'A frase “Os servidores que concluíram o curso receberão certificado” afirma que:',
   '{"A":"Todos os servidores concluíram o curso.","B":"Somente os servidores que concluíram o curso receberão certificado.","C":"Nenhum servidor receberá certificado.","D":"Os servidores não concluíram o curso.","E":"Os servidores concluíram o curso por obrigação."}'::jsonb,
   'B', 'Oração restritiva: delimita os destinatários.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa que preserva a correlação temporal: “Se estudasse mais, teria melhores resultados.”',
   '{"A":"Se estudar mais, teria melhores resultados.","B":"Caso estudasse mais, teria melhores resultados.","C":"Embora estudasse mais, teria melhores resultados.","D":"Como estudasse mais, terá melhores resultados.","E":"Se estudasse mais, tem melhores resultados."}'::jsonb,
   'B', '"Caso" + imperfeito do subjuntivo mantém a hipótese.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'A reescrita “Apesar da falta de documentos, o processo prosseguiu” corresponde a:',
   '{"A":"Embora faltassem documentos, o processo prosseguiu.","B":"Porque faltavam documentos, o processo prosseguiu.","C":"Quando faltaram documentos, o processo prosseguiu.","D":"Se faltassem documentos, o processo prosseguiria.","E":"Desde que faltassem documentos, o processo prosseguiu."}'::jsonb,
   'A', 'Preserva a concessão em forma de oração.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa que mantém a relação causal: “Como não havia recursos, o projeto foi suspenso.”',
   '{"A":"Embora não houvesse recursos, o projeto foi suspenso.","B":"Por não haver recursos, o projeto foi suspenso.","C":"Se não houvesse recursos, o projeto seria suspenso.","D":"Para que não houvesse recursos, o projeto foi suspenso.","E":"Embora houvesse recursos, o projeto foi suspenso."}'::jsonb,
   'B', '"Por + infinitivo" expressa causa.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'A substituição de “frequentemente” por “sempre” em uma frase:',
   '{"A":"Preserva necessariamente o sentido.","B":"Pode tornar absoluta uma afirmação que antes indicava frequência não total.","C":"É apenas uma alteração de pontuação.","D":"Transforma o advérbio em conjunção.","E":"Elimina a necessidade de verbo."}'::jsonb,
   'B', '"Sempre" indica totalidade.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta transformação correta: “O diretor entregou os documentos aos servidores.”',
   '{"A":"O diretor entregou-lhes os documentos.","B":"O diretor entregou-os aos servidores, sendo que “os” retoma os servidores.","C":"O diretor entregou-lhes aos documentos.","D":"O diretor entregou os aos servidores.","E":"O diretor lhe entregou aos servidores os documentos."}'::jsonb,
   'A', '"Lhes" retoma "aos servidores". Em B, "os" retomaria os documentos, e não os servidores. (Alternativa E acrescentada.)'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'A frase “O servidor foi diligente na análise” pode admitir, conforme o contexto, a substituição de “diligente” por:',
   '{"A":"Descuidado.","B":"Zeloso.","C":"Indiferente.","D":"Distraído.","E":"Relapso."}'::jsonb,
   'B', '"Zeloso" é sinônimo contextual.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa que mantém o sentido de: “O candidato pretende estudar mais.”',
   '{"A":"O candidato já estudou mais.","B":"O candidato tem a intenção de estudar mais.","C":"O candidato certamente estudará mais.","D":"O candidato foi obrigado a estudar mais.","E":"O candidato não pretende estudar mais."}'::jsonb,
   'B', '"Pretender" indica intenção, não certeza nem obrigação.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'A frase “Quando terminou a reunião, o diretor saiu” pode ser reescrita, sem alteração temporal essencial, como:',
   '{"A":"Após o término da reunião, o diretor saiu.","B":"Apesar do término da reunião, o diretor saiu.","C":"Porque terminou a reunião, o diretor saiu.","D":"Se terminasse a reunião, o diretor sairia.","E":"Mesmo que terminasse a reunião, o diretor saiu."}'::jsonb,
   'A', 'Preserva a relação temporal.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa que preserva a ideia de conclusão: “O prazo terminou; portanto, o sistema foi encerrado.”',
   '{"A":"O prazo terminou; contudo, o sistema foi encerrado.","B":"O prazo terminou; por conseguinte, o sistema foi encerrado.","C":"O prazo terminou; embora o sistema tenha sido encerrado.","D":"O prazo terminou; caso o sistema fosse encerrado.","E":"O prazo terminou; todavia, o sistema foi encerrado."}'::jsonb,
   'B', '"Por conseguinte" é conclusivo.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta reescrita correta e preserva o sentido: “A comissão analisou os recursos e publicou o resultado posteriormente.”',
   '{"A":"Os recursos foram analisados pela comissão, que publicou o resultado posteriormente.","B":"Os recursos analisaram a comissão, que publicou o resultado posteriormente.","C":"A comissão foi analisada pelos recursos e publicou o resultado posteriormente.","D":"Os recursos foram publicados pela comissão, que os analisou posteriormente.","E":"A comissão publicou o resultado e analisou os recursos posteriormente."}'::jsonb,
   'A', 'Passiva na primeira oração e relativa explicativa: a sequência de fatos se mantém.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   '“Porque não havia recursos” pode ser reescrita, preservando a causa, como:',
   '{"A":"Apesar da falta de recursos","B":"Devido à falta de recursos","C":"Para a falta de recursos","D":"Se houvesse falta de recursos","E":"Após os recursos"}'::jsonb,
   'B', '"Devido a" é locução causal.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   '“Em caso de necessidade” equivale a:',
   '{"A":"Embora haja necessidade.","B":"Se houver necessidade.","C":"Porque há necessidade.","D":"Para que haja necessidade.","E":"Assim que houve necessidade."}'::jsonb,
   'B', 'Expressão nominal com valor condicional.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   '“Quando terminou a reunião” equivale, preservando o tempo, a:',
   '{"A":"Apesar da reunião","B":"Após o término da reunião","C":"Por causa da reunião","D":"Para a reunião","E":"Caso terminasse a reunião"}'::jsonb,
   'B', 'Ambas expressam tempo.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Para que fosse aprovado” pode ser reescrita como:',
   '{"A":"Porque foi aprovado","B":"Embora fosse aprovado","C":"Para sua aprovação","D":"Se fosse aprovado","E":"Quando fosse aprovado"}'::jsonb,
   'C', 'Preserva a finalidade em forma nominal.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'A voz passiva correta de “Os servidores organizaram os arquivos” é:',
   '{"A":"Os arquivos foi organizado pelos servidores.","B":"Os arquivos foram organizados pelos servidores.","C":"Os arquivos organizaram os servidores.","D":"Os servidores foram organizados pelos arquivos.","E":"Os arquivos serão organizados pelos servidores."}'::jsonb,
   'B', 'Auxiliar e particípio concordam com o sujeito paciente plural.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “A comissão analisou os documentos e os arquivou”, o pronome “os” (em “os arquivou”) retoma:',
   '{"A":"A comissão.","B":"Os documentos.","C":"Os servidores.","D":"O arquivo.","E":"Nenhum termo."}'::jsonb,
   'B', 'Substitui "os documentos".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'A melhor reescrita para evitar a ambiguidade de “João conversou com Pedro quando ele chegou” é:',
   '{"A":"Quando Pedro chegou, João conversou com ele.","B":"João conversou com Pedro quando ele chegou ele.","C":"Ele conversou com ele quando chegou.","D":"Quando ele chegou, conversou com ele.","E":"João e Pedro, ele, conversaram."}'::jsonb,
   'A', 'Explicita quem chegou.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “O servidor sempre cumpre os prazos”, a troca de “sempre” por “frequentemente”:',
   '{"A":"Mantém o sentido.","B":"Altera a abrangência: deixa de afirmar o cumprimento em todas as ocasiões.","C":"Transforma o verbo em substantivo.","D":"Elimina o sujeito.","E":"Torna a frase interrogativa."}'::jsonb,
   'B', '"Frequentemente" não indica totalidade.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “Desde que chegou, está trabalhando”, “desde que” expressa:',
   '{"A":"Condição.","B":"Tempo.","C":"Concessão.","D":"Causa.","E":"Finalidade."}'::jsonb,
   'B', 'Indica o ponto de partida no tempo.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   '“Nem todos os candidatos foram aprovados” NÃO equivale a:',
   '{"A":"Alguns candidatos não foram aprovados.","B":"Pelo menos um candidato não foi aprovado.","C":"Nenhum candidato foi aprovado.","D":"A aprovação não foi universal.","E":"Nem todos passaram."}'::jsonb,
   'C', '"Nenhum" é mais forte que "nem todos".'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Substituir “aprovado” por “classificado” em “O candidato foi aprovado” pode:',
   '{"A":"Preservar sempre o sentido.","B":"Alterar a informação, pois os termos não são equivalentes em todos os contextos.","C":"Transformar a frase em voz passiva sintética.","D":"Corrigir um erro gramatical.","E":"Eliminar o sujeito."}'::jsonb,
   'B', 'Palavras próximas não são necessariamente equivalentes.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'A equivalência correta de “Alugam-se salas” é:',
   '{"A":"Salas são alugadas.","B":"Salas aluga-se.","C":"Alugam-se pelas salas.","D":"Alugou-se salas.","E":"Salas foi alugada."}'::jsonb,
   'A', 'Passiva sintética = passiva analítica, com concordância.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
