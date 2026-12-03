-- TJSP — Bloco I (Língua Portuguesa) — Módulo 7: regência verbal, regência nominal e crase.
-- Integra o texto do módulo + as regras dos 7 resumos de crase/regência enviados em imagem (conferidos um a um; regras reescritas, sem copiar o material original).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 7 (Módulo 7).
delete from days where track = 'tjsp' and week = 101 and day_number = 7;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 7, 'Regência verbal, regência nominal e crase')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Regência verbal I: transitividade e os verbos mais cobrados', 40, $$O QUE É REGÊNCIA
Relação entre uma palavra e seu complemento. A palavra que exige o complemento é o termo regente; o complemento é o termo regido. A relação pode exigir ou não preposição. "O servidor analisou o documento." (analisar não exige preposição: regência direta). "O servidor necessita de autorização." (necessitar exige "de": regência indireta). "O servidor entregou o documento ao magistrado." (entregar tem dois complementos: o documento = objeto direto; ao magistrado = objeto indireto).

TRANSITIVIDADE
VTD (transitivo direto): sem preposição obrigatória — "O funcionário examinou o processo." "O magistrado julgou a ação." VTI (transitivo indireto): exige preposição — "O servidor necessita de autorização." "O candidato obedeceu ao edital." "O magistrado concordou com a decisão." VTDI (direto e indireto): "O servidor entregou o documento ao magistrado." "A instituição informou o resultado aos candidatos." VI (intransitivo): sem complemento verbal — "O servidor chegou." "O candidato compareceu." Podem existir circunstâncias ("compareceu ao tribunal"), e alguns verbos têm regência própria para o destino.

ASSISTIR
Ver, presenciar: exige "a" — "O candidato assistiu à palestra." "O servidor assistiu ao julgamento." "Os estudantes assistiram às aulas." (a + a = à: crase). Prestar assistência, ajudar: transitivo direto — "O médico assistiu o paciente." Caber, pertencer como direito: exige "a" — "Esse direito assiste ao cidadão." "A razão assiste à parte autora." Morar (uso raro): "assistir em". Pegadinha: "O candidato assistiu o julgamento" (sentido de presenciar) é inadequado na norma tradicional; o correto é "assistiu ao julgamento".

ASPIRAR
Respirar, sorver: transitivo direto — "O funcionário aspirou o ar." "O paciente aspirou a fumaça." Desejar, almejar: exige "a" — "O candidato aspira ao cargo." "A servidora aspira à promoção." "Os candidatos aspiram a uma vaga." Pegadinha: "O candidato aspirava o cargo" (sentido de desejar) está inadequado; o correto é "aspirava ao cargo".

VISAR
Mirar, apontar: direto — "O atirador visou o alvo." Dar visto, rubricar: direto — "O magistrado visou o documento." Ter como objetivo: na regência tradicional cobrada em concursos, exige "a" — "A medida visa ao aprimoramento do serviço." "O projeto visa à melhoria do atendimento." "Os candidatos visam a uma vaga." Pegadinha: "O projeto visa a melhoria do atendimento" — a forma tradicional é "visa à melhoria".

IMPLICAR
Acarretar, resultar em: transitivo direto na regência tradicional — "A decisão implicou mudanças." "O atraso implicará prejuízos." "A medida implica responsabilidade." "Implicar em" com esse sentido é frequente no uso contemporâneo, mas a banca tradicionalmente privilegia "implicar algo". Implicar com = antipatizar: "O servidor implicava com o colega." Implicar alguém em algo = envolver: "O funcionário foi implicado no processo."

PREFERIR
Construção tradicional: preferir uma coisa A outra. "Prefiro estudar a sair." "O candidato prefere Português a Matemática." "Prefiro o atendimento presencial ao atendimento remoto." Evite, na construção tradicional: "Prefiro mais Português do que Matemática"; "Prefiro Português do que Matemática"; "Prefiro antes estudar do que sair". O verbo já expressa escolha; não acrescente "mais" ou "antes" nem troque "a" por "do que".

OBEDECER E DESOBEDECER
Exigem "a": "O servidor obedeceu ao regulamento." "O candidato obedeceu às instruções." "O funcionário desobedeceu à ordem." (a + a = à).

AGRADAR
Fazer carinho: direto — "A mãe agradou o filho." Satisfazer, ser agradável: exige "a" — "A decisão agradou ao magistrado." "A proposta agradou à comissão." "O resultado agradou aos candidatos." Pegadinha: com o sentido de satisfazer, a regência tradicional é "agradou ao magistrado" (e não "agradou o magistrado").$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Regência verbal II: comunicar, chegar/ir, morar, lembrar/esquecer, pagar, responder, proceder e constar', 30, $$COMUNICAR, INFORMAR, AVISAR E NOTIFICAR
Verbos com objeto direto e indireto. Comunicar algo a alguém: "O servidor comunicou a decisão ao magistrado." / "O servidor comunicou ao magistrado a decisão." Informar algo a alguém ou informar alguém de/sobre algo: "Informaram o resultado aos candidatos." / "Informaram os candidatos do resultado." Avisar alguém de algo ou avisar algo a alguém: "Avisei o servidor do horário." / "Avisei ao servidor o horário." Notificar alguém de/sobre algo: "O candidato foi notificado da decisão." "A parte foi notificada sobre o procedimento." Cuidado com construções misturadas (ex.: "informou à candidata do resultado"): escolha uma das estruturas, não as duas.

CHEGAR E IR
Chegar, indicando destino: tradicionalmente "a" — "O servidor chegou ao tribunal." "A funcionária chegou à repartição." "Os candidatos chegaram à sala." ("Chegar em" é comum na fala, mas a norma formal prefere "chegar a".) Ir: "a" ou "para", conforme o sentido — "O servidor foi ao tribunal." "O candidato foi à sala." "O funcionário foi para Brasília." Pegadinha: "O funcionário chegou na repartição" → "chegou à repartição".

MORAR E RESIDIR
Normalmente "em": "O servidor mora em São Paulo." "O magistrado reside na capital." "A candidata reside em Ribeirão Preto." Não se usa tradicionalmente "reside a Ribeirão Preto".

LEMBRAR E ESQUECER
Sem pronome: transitivos diretos — "Lembrei o compromisso." "Esqueci o documento." Com pronome (lembrar-se, esquecer-se): exigem "de" — "Lembrei-me do compromisso." "Esqueci-me do documento." Errado, na construção tradicional: "Lembrei-me o assunto"; "Esqueci-me o documento."

PAGAR E PERDOAR
Algo a alguém: "O candidato pagou a taxa." "O candidato pagou ao banco." "O candidato pagou a taxa ao banco." "O magistrado perdoou a falta." "O magistrado perdoou ao servidor." "O magistrado perdoou a falta ao servidor."

RESPONDER
Exige "a" quando o complemento indica aquilo a que se responde: "O candidato respondeu à questão." "O servidor respondeu ao ofício." "A testemunha respondeu às perguntas." Para a pessoa, a construção tradicional é "respondeu ao magistrado".

PROCEDER
Ter origem: "de" — "O documento procede do tribunal." Agir: "O servidor procedeu corretamente." Realizar, dar início: "a" — "O servidor procedeu à conferência dos documentos." "O magistrado procedeu ao julgamento."

CONSTAR
Constar de = ser composto — "O processo consta de vários documentos." "O relatório consta de cinco páginas." Constar em = estar registrado — "O nome consta no documento." "A informação consta nos autos."

OUTROS
Agravar, aproveitar e querer (no sentido de desejar) são transitivos diretos: "A decisão agravou a situação." "O candidato aproveitou a oportunidade." "Quero o documento." Querer no sentido de estimar exige "a" (uso mais raro): "querer bem a alguém".

TABELA DE REVISÃO RÁPIDA
Assistir (ver): a. Assistir (ajudar): sem preposição. Aspirar (desejar): a. Aspirar (respirar): sem preposição. Visar (objetivar): a. Visar (rubricar): sem preposição. Implicar (acarretar): sem preposição. Implicar com: antipatizar. Preferir: uma coisa a outra. Obedecer: a. Agradar (satisfazer): a. Chegar: a. Morar e residir: em. Referir-se: a. Necessitar: de. Constar: de/em. Proceder (realizar): a. Lembrar-se e esquecer-se: de. Comunicar e informar: algo a alguém.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Regência nominal: nomes e suas preposições', 20, $$O QUE É REGÊNCIA NOMINAL
Relação entre um nome — substantivo, adjetivo ou advérbio — e seu complemento. Alguns nomes exigem preposições específicas: "Tenho necessidade de apoio." "O servidor está apto ao trabalho." "A decisão foi favorável ao candidato." "O funcionário é responsável pelo setor."

PRINCIPAIS NOMES E PREPOSIÇÕES
Acesso a (acesso ao sistema). Aversão a (aversão à injustiça). Capacidade de (capacidade de trabalhar). Compatível com (compatível com a função). Contrário a (contrário à decisão). Dúvida sobre ou acerca de (dúvida sobre o assunto). Favorável a (favorável ao pedido). Fiel a (fiel ao regulamento). Necessidade de (necessidade de apoio). Obediência a (obediência às regras). Preferível a (preferível à outra opção). Próximo de (próximo do tribunal). Respeito a ou por (respeito às normas). Responsável por (responsável pelo setor). Seguro de (seguro de sua decisão). Sensível a (sensível às críticas). Simpatia por (simpatia pelo candidato). Útil a ou para (útil ao serviço). Relativo a (relativo à questão). Acostumado a (acostumado ao trabalho). Alheio a (alheio aos fatos). Ansioso por (ansioso por notícias). Contente com (contente com o resultado). Imune a (imune às críticas). Suspeito de (suspeito de fraude).
Outros nomes de uso frequente: agradável a; incompatível com; apto a ou para; natural de; satisfeito com, de, em ou por; descontente com; afeito a ou com; apaixonado por ou de; medo a ou de; ódio a ou contra. Dica: fixe as preposições em contexto, lendo frases completas, em vez de decorar listas isoladas.

ATENÇÃO À CRASE
A regência nominal pode provocar crase: "Favorável à proposta." "Contrário à decisão." "Acesso à informação." "Obediência às normas." Exemplos em contexto: "A comissão foi favorável à nomeação." "O servidor manifestou-se contrário à alteração." "Há necessidade de revisão." "O funcionário é responsável pela conferência." "A questão é relativa à competência do tribunal."$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Crase I: conceito, método de resolução e casos obrigatórios', 35, $$O QUE É CRASE
Fusão de duas vogais "a": a preposição "a" + o artigo feminino "a(s)" (ou o "a" inicial de pronomes como aquele, aquela, aquilo, ou o pronome "a qual"). É representada pelo acento grave: à, às, àquele, à qual. É um fenômeno fonológico: evita a repetição de sons iguais (disfonia) e promove um som mais agradável (eufonia). A preposição é exigida pelo termo anterior; o artigo é aceito pelo termo posterior. Exemplo: "O servidor encaminhou o documento à repartição." (encaminhar a algum lugar; "repartição" aceita artigo) → a + a = à.

REGRA FUNDAMENTAL
Há crase quando: 1) o termo anterior exige a preposição "a"; 2) o termo seguinte admite o artigo feminino "a" ou "as". Exemplos: "O candidato compareceu à audiência." "O servidor obedeceu às normas." (obedecer a + as normas = às) "A decisão foi favorável à candidata." (favorável a + a candidata = à)

MÉTODO DE 4 PASSOS
1) Identifique o termo regente: qual palavra exige a preposição? 2) Verifique se ele exige "a". 3) Verifique se o termo seguinte aceita artigo feminino. 4) Faça o teste do masculino. Exemplo: "O magistrado referiu-se ___ decisão." Referir-se exige "a"; "decisão" aceita artigo; "referiu-se ao julgamento" → "referiu-se à decisão".

TESTES PRÁTICOS
Teste do masculino: substitua o substantivo feminino por um masculino equivalente. Se aparecer "ao", há crase no feminino. "O servidor compareceu à reunião" → "ao encontro". "O candidato obedeceu à regra" → "ao regulamento". Sem crase: "O servidor começou a trabalhar" (infinitivo não aceita artigo).
Teste do "para a": troque o "a" por "para a". Se a frase continuar fazendo sentido, há crase — "Ele falou à multidão" → "Ele falou para a multidão".
Teste dos lugares: "Vou a... / volto da..." → se voltar "da", há artigo e crase; se voltar "de", sem artigo e sem crase. "Vou à Bahia; volto da Bahia." "Vou a Brasília; volto de Brasília." "Vou à França; volto da França." "Vou a Portugal; volto de Portugal."

CRASE OBRIGATÓRIA
Antes de substantivo feminino determinado, com regência que exige "a": "Dirigiu-se à secretaria." "Entregou o documento à servidora." "Referiu-se à decisão."
Locuções adverbiais, prepositivas e conjuntivas femininas: de tempo — à noite, à tarde, às vezes, à primeira vista, à última hora; de lugar — à direita, à esquerda, à distância (determinada), à frente; de modo — à vontade, à procura de, à espera de, à medida que, à proporção que, à toa, às pressas.
Horas: "A audiência começará às 14 horas." "O atendimento será às 9h." "O servidor chegou à 1 hora." Com "das... às": "O servidor trabalha das 8 às 17 horas." (o "das" já é de + as). Sem crase em "a partir das 14 horas" nem em "daqui a duas horas".
Antes de aquele, aquela, aqueles, aquelas, aquilo, se o termo anterior exige "a": "O servidor referiu-se àquele documento." "O candidato obedeceu àquela regra." "A decisão foi semelhante àquela apresentada." "O magistrado fez referência àquilo." Também com o "a" demonstrativo: "A blusa é igual à que você tem." (a + a que).
Antes de "a qual" e "as quais": "A decisão à qual me referi foi publicada." "As normas às quais obedecemos são claras." Teste: "ao qual me referi" confirma a crase no feminino.
Expressões "à moda de" e "à maneira de" (às vezes subentendidas, mesmo com nomes masculinos): "Fez um gol à Pelé." "Escreveu à Machado de Assis." "Pedi um bife à Oswaldo Aranha."
Pronomes de tratamento femininos senhora, senhorita e dona: "Entregou o documento à senhora." "Dirigiu-se à senhorita." Em geral, os demais pronomes de tratamento não recebem crase: "Dirigiu-se a Vossa Excelência."$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Crase II: casos proibidos, facultativos, lugares, casa/terra e expressões', 35, $$CRASE PROIBIDA
Antes de palavras masculinas, em regra: "compareceu a julgamento", "a pé", "a prazo", "a cavalo", "a bordo". Antes de verbos no infinitivo: "Começou a estudar." "Voltou a revisar." "Está disposto a colaborar." (errado: "começou à analisar"). Antes de pronomes pessoais: "Entregou o documento a ela." "Informou a mim." "Pediu ajuda a nós." Antes de pronomes indefinidos: "Referiu-se a alguém." "Não informou a ninguém." Antes de pronomes demonstrativos esta, essa, isto, isso: "Referiu-se a esta decisão." "Não me referi a isso." (aquele, aquela e aquilo são diferentes: podem receber crase). Antes de pronomes de tratamento em geral: "Dirigiu-se a Vossa Excelência." "Entregou a Vossa Senhoria." Entre palavras repetidas: "cara a cara", "frente a frente", "gota a gota", "dia a dia". Antes de artigo indefinido: "Dirigiu-se a uma servidora." "Encaminhou o documento a um setor." Antes de numerais cardinais, salvo horas ("de 15 a 20 horas"; "das 8 às 17"). Entre algarismos: "de 15 a 20". Antes de palavra feminina no plural, quando o "a" está no singular (sem artigo): "Refiro-me a pessoas honestas." × "Refiro-me às pessoas honestas." (com artigo, crase).

CRASE FACULTATIVA
Antes de nomes próprios femininos: "Entreguei o documento a Maria." / "à Maria." Antes de pronomes possessivos femininos: "Entregou a documentação a minha chefe." / "à minha chefe." Depois da preposição "até": "Caminhou até a secretaria." / "até à secretaria." Em provas, verifique se a questão pede apenas uma possibilidade correta ou se há alternativas com erro de regência. Observação: alguns resumos simplificam dizendo que não há crase antes de possessivos; a norma admite a crase como facultativa diante de possessivo feminino singular.

NOMES DE LUGARES
Use o teste "vou a... / volto da...". "Vou à Bahia / volto da Bahia" (crase). "Vou a Brasília / volto de Brasília" (sem crase). "Vou à França / volto da França". "Vou a Portugal / volto de Portugal". Quando o nome de lugar sem artigo vem especificado, passa a admitir artigo: "Vou à Brasília moderna." "Irei à Salvador de Jorge Amado."

CASA E TERRA
Casa, no sentido de lar próprio e sem determinação, não tem artigo: "O servidor voltou a casa." "O candidato chegou a casa." Determinada, tem crase: "Voltou à casa dos pais." "Dirigiu-se à casa de sua irmã." Terra, no sentido de chão firme (oposto a mar ou ar), não tem artigo: "O marinheiro voltou a terra." "O avião desceu a terra." Determinada ou com sentido de lugar específico, tem crase: "Retornaram à terra natal." "Voltou à terra de seus antepassados."

EXPRESSÕES IMPORTANTES
À medida que (proporção): "À medida que estudava, melhorava seu desempenho." Na medida em que (causa ou proporção): "O procedimento foi alterado na medida em que surgiram novas necessidades." Errado: "A medida que estudava...". A fim de (finalidade): "Estudou a fim de ser aprovado." × afim (afinidade): "As matérias são afins." À vista × a prazo: "pagamento à vista" (crase); "pagamento a prazo" (masculino, sem crase). À disposição: "A documentação ficará à disposição dos candidatos." À custa de: "Viveu à custa dos pais." À procura de: "O candidato estava à procura de informações." À espera de: "Os candidatos estavam à espera de resultados." À distância (determinada, com crase) × a distância (sem crase): "Ficou à distância de dez metros." / "Observou a distância."

REGÊNCIA E CRASE: COMO RESOLVER
Termo regente → preposição exigida → termo seguinte aceita artigo feminino → teste do masculino. Exemplo: "O candidato aspirava ___ cargo": aspirar a + cargo (masculino) = ao cargo. "Referiu-se ___ normas": referir-se a + as normas = às normas. "Compareceu ___ audiência": comparecer a + a audiência = à audiência.$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Estratégia de estudo e prioridades do módulo', 10, $$ESTRATÉGIA PARA ESTE MÓDULO
Regência e crase se misturam muito; estude nesta ordem: 1) regência verbal (40 min); 2) memorizar os verbos mais cobrados (25 min); 3) regência nominal (25 min); 4) regras de crase (40 min); 5) resolver as questões (30 min); 6) corrigir e registrar os erros (20 min). Total: cerca de 2h40.

SE O TEMPO FOR CURTO, MEMORIZE PRIMEIRO
Assistir a; aspirar a; visar a; implicar algo (acarretar); preferir uma coisa a outra; obedecer a; chegar a; regência de lembrar-se e esquecer-se; crase diante de horas; crase antes de aquele/aquela; crase em locuções femininas; crase proibida antes de verbos.

O QUE A BANCA FAZ COM ESTE ASSUNTO
Substitui uma palavra e muda a regência (e, com isso, a crase); apresenta frases para identificar erro; usa alternativas com afirmações absolutas ("a única construção possível"), que costumam estar erradas, porque a língua admite mais de uma construção em vários casos.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Regência básica', 8, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Regência verbal aplicada', 8, $$Atenção aos sentidos de assistir, aspirar, visar e implicar.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Regência nominal e crase', 8, $$Use o método de 4 passos e o teste do masculino.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Crase e regência: desafio VUNESP', 10, $$Lugares, casa e terra, expressões e regência com crase.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares (a partir dos seus resumos em imagem)', 15, $$Doze questões extras sobre o que os resumos de crase e regência trazem e o texto base treinava pouco: facultatividade, algarismos, "à moda de", "as quais", "para a", pronomes de tratamento, horas, lembrar/esquecer, regência nominal, proceder e agradar.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 12, 'Língua Portuguesa', 'revisao', 'Correções feitas no material, checklist e próximo módulo', 8, $$CORREÇÕES FEITAS NO MATERIAL ORIGINAL
Questão 6: a alternativa B foi reescrita como "O funcionário assistiu o paciente, no sentido de prestar assistência", para ficar inequivocamente correta. Questão 19: mantida; a alternativa B é errada porque mistura duas construções de "informar" (e afirma "única construção correta"); só a A está correta. Os erros entram automaticamente no caderno de erros do app.

CHECKLIST DO MÓDULO 7
Identifico VTD e VTI; sei a regência de assistir, aspirar e visar; sei que implicar (acarretar) não leva preposição na regência tradicional; sei que preferir pede "uma coisa a outra"; sei que obedecer pede "a"; domino chegar, ir, morar e residir; domino lembrar e esquecer com e sem pronome; conheço as principais regências nominais; aplico o método de 4 passos da crase e o teste do masculino; conheço crase obrigatória, proibida e facultativa; uso crase com horas, com aquele/aquela/aquilo, com "a qual/as quais" e em locuções; aplico o teste "vou a... volto da..." nos nomes de lugares; diferencio "à medida que" de "a fim de" e "à vista" de "a prazo".

PRÓXIMO MÓDULO
Módulo 8 — colocação pronominal: próclise, mesóclise, ênclise, palavras atrativas, locuções verbais, orações subordinadas, casos facultativos e pegadinhas da banca, com 20 questões comentadas.
Marque este bloco como concluído para fechar o Módulo 7.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência verbal está de acordo com a norma-padrão.',
   '{"A":"O candidato assistiu o julgamento.","B":"O servidor aspirava o cargo de escrevente.","C":"O magistrado obedeceu o regulamento.","D":"O candidato assistiu à palestra.","E":"A decisão agradou o magistrado, no sentido de satisfazê-lo."}'::jsonb,
   'D', '"Assistir", no sentido de presenciar, exige "a": assistiu à palestra. "Aspirar" (desejar) pede "a"; "obedecer" pede "a"; "agradar" (satisfazer) pede "a".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Complete: “O servidor necessita ________ autorização para acessar os documentos.”',
   '{"A":"a","B":"de","C":"em","D":"por","E":"com"}'::jsonb,
   'B', '"Necessitar" exige a preposição "de".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"O candidato prefere mais estudar do que trabalhar.","B":"O servidor prefere o atendimento presencial do que o remoto.","C":"O candidato prefere estudar a trabalhar.","D":"O funcionário prefere antes revisar do que entregar.","E":"O magistrado preferiu mais a primeira decisão."}'::jsonb,
   'C', 'Construção tradicional: preferir uma coisa A outra, sem "mais", "antes" ou "do que".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência do verbo “chegar”.',
   '{"A":"O candidato chegou na sala de prova.","B":"O servidor chegou ao tribunal.","C":"O magistrado chegou no gabinete, segundo a norma tradicional.","D":"A funcionária chegou em à repartição.","E":"Os candidatos chegaram no fórum, sendo a única construção possível."}'::jsonb,
   'B', 'Na norma tradicional, "chegar" indicando destino pede "a": chegou ao tribunal.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"O servidor reside à Ribeirão Preto.","B":"O magistrado mora à São Paulo.","C":"O candidato reside em Brasília.","D":"O funcionário mora ao tribunal.","E":"A servidora reside a cidade."}'::jsonb,
   'C', '"Morar" e "residir" pedem "em": reside em Brasília.'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “assistir” foi empregado corretamente.',
   '{"A":"O candidato assistiu o julgamento, no sentido de presenciar.","B":"O funcionário assistiu o paciente, no sentido de prestar assistência.","C":"O magistrado assistiu à vítima, no sentido de prestar assistência, sendo a única regência possível.","D":"O servidor assistiu o espetáculo, no sentido de presenciar.","E":"A candidata assistiu na palestra, no sentido de presenciar."}'::jsonb,
   'B', '"Assistir" no sentido de prestar assistência é transitivo direto. Presenciar exige "a" (A, D e E erram); C afirma "única regência possível", o que é falso. (Alternativa B reescrita em relação ao material original.)'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"O candidato aspirava o cargo.","B":"O servidor aspirava à promoção.","C":"O funcionário aspirou ao ar.","D":"A candidata aspirava a vaga, sem artigo e sem possibilidade de crase.","E":"O magistrado aspirou à fumaça."}'::jsonb,
   'B', '"Aspirar" (desejar) pede "a": aspirava à promoção. "Aspirar" (respirar) é direto: "aspirou o ar", "aspirou a fumaça".'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego do verbo “visar”.',
   '{"A":"O projeto visa a melhoria do atendimento.","B":"O servidor visou ao documento, no sentido de rubricá-lo.","C":"A medida visa à melhoria do atendimento.","D":"O candidato visa o cargo, no sentido de almejar.","E":"A equipe visou à meta, no sentido de mirar."}'::jsonb,
   'C', 'Visar com sentido de objetivar pede "a": visa à melhoria. Visar com sentido de rubricar ou de mirar é transitivo direto.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"A decisão implicou em mudanças.","B":"O servidor implicou com o colega, no sentido de acarretar.","C":"A medida implicará prejuízos.","D":"O atraso implicou em problemas, sendo a única regência possível.","E":"A decisão implicou ao servidor."}'::jsonb,
   'C', '"Implicar" (acarretar) é transitivo direto na regência tradicional. "Implicar com" significa antipatizar.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência.',
   '{"A":"O candidato obedeceu o edital.","B":"O servidor desobedeceu a ordem.","C":"O magistrado obedeceu às normas.","D":"A funcionária obedeceu as determinações.","E":"Os candidatos obedeceram o regulamento."}'::jsonb,
   'C', '"Obedecer" exige "a"; com "normas" (feminino plural): a + as = às.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência nominal está correta.',
   '{"A":"O servidor estava apto com a função.","B":"A decisão foi favorável ao candidato.","C":"O funcionário era responsável de setor.","D":"A medida era compatível a regulamento.","E":"O magistrado estava contrário com a decisão."}'::jsonb,
   'B', '"Favorável a". Os outros: apto a/para; responsável por; compatível com; contrário a.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase está correto.',
   '{"A":"O candidato começou à estudar.","B":"O servidor entregou o documento à ela.","C":"O magistrado referiu-se à decisão.","D":"O funcionário dirigiu-se à um setor.","E":"O candidato foi à pé."}'::jsonb,
   'C', '"Referir-se a" + "a decisão" = à decisão. A: antes de verbo; B: antes de pronome pessoal; D: antes de artigo indefinido; E: "a pé".'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Complete: “O servidor compareceu ________ audiência e obedeceu ________ determinações do magistrado.”',
   '{"A":"a – as","B":"à – as","C":"à – às","D":"a – às","E":"às – à"}'::jsonb,
   'C', 'Comparecer a + a audiência = à; obedecer a + as determinações = às.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase está correto.',
   '{"A":"O candidato dirigiu-se àquela sala.","B":"O servidor referiu-se a aquele documento.","C":"O magistrado fez referência à isto.","D":"A funcionária entregou o documento à você.","E":"O servidor começou à revisar."}'::jsonb,
   'A', 'Dirigir-se a + aquela = àquela. Antes de "isto", "você" e verbo, não há crase.'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase é facultativa.',
   '{"A":"O candidato foi à audiência.","B":"O servidor dirigiu-se à secretaria.","C":"O funcionário entregou o documento à sua chefe.","D":"O magistrado obedeceu às normas.","E":"A candidata compareceu à reunião."}'::jsonb,
   'C', 'Diante de possessivo feminino singular, a crase é facultativa ("a sua chefe" / "à sua chefe"). Nas demais, é obrigatória.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego da crase.',
   '{"A":"O servidor chegou à Brasília.","B":"O candidato foi à Portugal.","C":"O magistrado retornou à Bahia.","D":"A funcionária dirigiu-se à São Paulo.","E":"O servidor viajou à Ribeirão Preto."}'::jsonb,
   'C', 'Teste: "vou à Bahia / volto da Bahia" (há artigo). Brasília, Portugal, São Paulo e Ribeirão Preto: "volto de", sem artigo.'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase está correto.',
   '{"A":"O candidato voltou à casa após a prova, sem qualquer determinação.","B":"O servidor dirigiu-se à casa dos pais.","C":"O magistrado retornou à terra, no sentido de chão firme, sem determinação.","D":"O funcionário começou à trabalhar.","E":"O candidato caminhou à pé."}'::jsonb,
   'B', '"Casa" determinada ("dos pais") admite artigo. Sem determinação, "voltou a casa"; "terra firme" sem determinação, "voltou a terra".'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as expressões estão corretamente empregadas.',
   '{"A":"À medida que estudava, melhorava; pagamento à vista.","B":"A medida que estudava, melhorava; pagamento à prazo.","C":"À medida que estudava, melhorava; pagamento a vista.","D":"A fim de estudar, saiu; matérias à fins.","E":"À procura de documentos; começou à revisar."}'::jsonb,
   'A', '"À medida que" (proporção) e "à vista" (locução feminina) estão corretas. "A prazo" não tem crase; "afins" não tem preposição; antes de verbo não há crase.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência e o emprego da crase estão corretos.',
   '{"A":"O servidor comunicou a decisão à magistrada.","B":"O funcionário informou à candidata do resultado, sendo a única construção correta.","C":"O servidor avisou o magistrado à decisão.","D":"O funcionário notificou o candidato a decisão.","E":"A equipe comunicou ao magistrado da decisão, sendo a única construção correta."}'::jsonb,
   'A', '"Comunicou a decisão (OD) à magistrada (OI)". B mistura as duas estruturas de "informar" e afirma "única construção correta"; C, D e E erram a regência.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Complete: “O candidato aspirava ________ cargo, referiu-se ________ normas do edital e compareceu ________ audiência no horário determinado.”',
   '{"A":"o – as – a","B":"ao – às – à","C":"à – às – a","D":"ao – as – à","E":"a – à – às"}'::jsonb,
   'B', 'Aspirar a + o cargo = ao; referir-se a + as normas = às; comparecer a + a audiência = à.'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase é facultativo.',
   '{"A":"Fui à festa ontem.","B":"Entreguei o convite à Roberta.","C":"A reunião começou às 8 horas.","D":"Voltei à Bahia.","E":"Refiro-me àquela decisão."}'::jsonb,
   'B', 'Diante de nome próprio feminino, a crase é facultativa ("a Roberta" / "à Roberta"). As demais são obrigatórias.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Em “Fui até ___ praia”, qual preenchimento é admitido pela norma-padrão?',
   '{"A":"Apenas “à”.","B":"Apenas “a”.","C":"“a” ou “à”, pois a crase depois de “até” é facultativa.","D":"Nenhum, pois “até” não aceita artigo.","E":"“às”."}'::jsonb,
   'C', 'Depois da preposição "até", o artigo é facultativo; logo, a crase também.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao uso da crase.',
   '{"A":"O curso terá de 15 à 20 horas de duração.","B":"O curso terá de 15 a 20 horas de duração.","C":"Refiro-me à pessoas honestas.","D":"Dirigiu-se à uma servidora.","E":"Começou à estudar."}'::jsonb,
   'B', 'Entre algarismos não há crase ("de 15 a 20"). Nas demais: "a pessoas" (sem artigo) ou "às pessoas"; antes de "uma" e de verbo, não há crase.'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Complete: “Pedi um bife ___ Oswaldo Aranha.”',
   '{"A":"a","B":"à","C":"as","D":"às","E":"há"}'::jsonb,
   'B', 'Crase na expressão subentendida "à moda de" (mesmo com nome masculino): "bife à Oswaldo Aranha".'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Complete: “As normas ___ quais todos devem obedecer foram publicadas.”',
   '{"A":"as","B":"às","C":"a","D":"à","E":"há"}'::jsonb,
   'B', '"Obedecer a" + "as quais" = às quais. Teste: "o regulamento ao qual todos devem obedecer".'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Complete: “Ele falou ___ multidão.”',
   '{"A":"a","B":"à","C":"as","D":"às","E":"há"}'::jsonb,
   'B', 'Teste do "para a": "falou para a multidão" faz sentido; logo, "falou à multidão".'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à crase diante de pronomes de tratamento.',
   '{"A":"Dirigiu-se à Vossa Excelência.","B":"Entregou o documento à senhora.","C":"Falou à você sobre o prazo.","D":"Escreveu à Sua Excelência.","E":"Informou à Vossa Senhoria."}'::jsonb,
   'B', '"Senhora", "senhorita" e "dona" admitem artigo; os demais pronomes de tratamento (Vossa Excelência, você etc.) não recebem crase.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego da crase com horas.',
   '{"A":"A audiência começa à 14 horas.","B":"A audiência começa às 14 horas.","C":"A audiência começa as 14 horas.","D":"O expediente é das 8 as 17 horas.","E":"A reunião começa a partir às 14 horas."}'::jsonb,
   'B', 'Hora determinada: "às 14 horas". "Das 8 às 17" leva crase em "às"; "a partir de" não tem crase.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'Assinale a alternativa INCORRETA quanto à regência de “lembrar” e “esquecer”.',
   '{"A":"Lembrei o compromisso.","B":"Lembrei-me do compromisso.","C":"Esqueci o documento.","D":"Esqueci-me do documento.","E":"Lembrei-me o compromisso."}'::jsonb,
   'E', 'Sem pronome, os verbos são diretos; com pronome (lembrar-se, esquecer-se), exigem "de". "Lembrei-me o compromisso" mistura as duas.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência nominal está correta.',
   '{"A":"O servidor está apto ao trabalho.","B":"A decisão é contrária com o pedido.","C":"O servidor é responsável de setor.","D":"Há aversão com a injustiça.","E":"A norma é compatível à lei."}'::jsonb,
   'A', '"Apto a/para"; "contrário a"; "responsável por"; "aversão a"; "compatível com".'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência do verbo “proceder” no sentido de realizar.',
   '{"A":"O magistrado procedeu ao julgamento.","B":"O magistrado procedeu o julgamento.","C":"O magistrado procedeu de julgamento.","D":"O magistrado procedeu com julgamento.","E":"O magistrado procedeu em julgamento."}'::jsonb,
   'A', '"Proceder a" = realizar, dar início: procedeu ao julgamento. "Proceder de" significa ter origem.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência do verbo “agradar” no sentido de satisfazer.',
   '{"A":"A proposta agradou a comissão.","B":"A proposta agradou à comissão.","C":"A proposta agradou da comissão.","D":"A proposta agradou com a comissão.","E":"A proposta agradou pela comissão."}'::jsonb,
   'B', '"Agradar" (satisfazer) é transitivo indireto, com "a": agradou à comissão.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
