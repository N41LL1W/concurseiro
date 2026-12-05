-- TJSP — Bloco I (Língua Portuguesa) — Módulo 14: sintaxe da oração (sujeito, predicado, predicação verbal, complementos e termos acessórios).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 14 (Módulo 14).
delete from days where track = 'tjsp' and week = 101 and day_number = 14;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 14, 'Sintaxe da oração: sujeito, predicado, predicação verbal, complementos e termos acessórios')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Sintaxe, frase/oração/período e tipos de sujeito', 35, $$POR QUE ESTE MÓDULO IMPORTA
A banca cobra a identificação dos termos da oração e, principalmente, a diferença entre elementos que parecem semelhantes, mas exercem funções diferentes: sujeito e predicado, tipos de sujeito e de predicado, predicação verbal, objeto direto e indireto, complemento nominal, adjunto adnominal, adjunto adverbial, aposto e vocativo. A análise sintática é a base de concordância, regência, pontuação, crase e colocação pronominal.

O QUE É SINTAXE
Estuda a função que as palavras exercem na oração e como se relacionam. "O servidor entregou o documento ao diretor ontem." — o servidor (sujeito); entregou (verbo); o documento (objeto direto); ao diretor (objeto indireto); ontem (adjunto adverbial de tempo). Uma mesma palavra pode ter funções diferentes: "O servidor chegou cedo." (sujeito); "O diretor chamou o servidor." (objeto direto); "O documento do servidor desapareceu." (adjunto adnominal).

FRASE, ORAÇÃO E PERÍODO
Frase: enunciado com sentido completo, com ou sem verbo ("Silêncio!", "Que excelente notícia!", "O servidor chegou."). Oração: enunciado organizado em torno de um verbo ou locução verbal ("O candidato estudou." "A prova foi aplicada." "Os servidores estavam trabalhando."). Período: enunciado formado por uma ou mais orações — simples (uma oração: "O candidato estudou bastante.") ou composto (duas ou mais: "O candidato estudou bastante e conseguiu aprovação."). A quantidade de orações está ligada à quantidade de verbos ou locuções verbais. Uma frase pode não ter verbo e ter sentido completo.

SUJEITO
Termo sobre o qual se declara alguma coisa. "O candidato estudou durante a noite." (quem estudou? o candidato). A pergunta "quem?" é um auxílio, não uma regra absoluta: "A decisão foi publicada pelo juiz." — o sujeito é "a decisão", que sofre a ação (sujeito paciente).

TIPOS DE SUJEITO
Simples: um núcleo ("Os servidores públicos do tribunal chegaram cedo." — núcleo: servidores; várias palavras, um só núcleo). Composto: dois ou mais núcleos ("O juiz e o promotor compareceram à audiência." — núcleos: juiz e promotor). Oculto, elíptico ou desinencial: não aparece, mas se identifica pelo contexto ou pela terminação verbal ("Estudamos bastante." — nós; "Cheguei cedo." — eu). Sujeito oculto não é sujeito inexistente.
Indeterminado: há alguém praticando a ação, mas não se identifica ou não se quer identificar. Duas formas: verbo na 3ª pessoa do plural, sem sujeito expresso ("Disseram que a prova será difícil." "Publicaram o resultado." "Roubaram os documentos."); verbo na 3ª pessoa do singular com índice de indeterminação (SE) ("Precisa-se de servidores." "Vive-se bem naquela cidade." "Trabalha-se muito neste setor.").
Atenção: índice de indeterminação × partícula apassivadora. "Precisa-se de funcionários." — sujeito indeterminado, verbo no singular, "de funcionários" é objeto indireto. "Contratam-se funcionários." — voz passiva sintética; "funcionários" é sujeito paciente; o verbo concorda com ele.
Oração sem sujeito (sujeito inexistente): fenômenos da natureza em sentido literal ("Choveu ontem." "Nevou durante a madrugada." "Ventou muito."); haver com sentido de existir, ocorrer ou tempo decorrido ("Há muitos candidatos na sala." "Havia problemas no sistema." "Houve várias reclamações." "Há dois anos não estudo essa matéria."); fazer indicando tempo ou clima ("Faz dois anos que estudo." "Faz muito frio nesta região."); ser indicando horas, datas ou distância ("São oito horas." "Hoje são cinco de dezembro." "Daqui até o fórum são dois quilômetros.").
Quadro: simples (um núcleo), composto (dois ou mais), oculto (identificado pelo contexto ou verbo), indeterminado (agente não identificado), inexistente (a oração não possui sujeito).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Predicado e predicação verbal', 30, $$PREDICADO
Aquilo que se declara sobre o sujeito. "O servidor chegou atrasado." (sujeito: o servidor; predicado: chegou atrasado). Três tipos.
Predicado verbal: núcleo é um verbo significativo (ação, acontecimento, processo). "O candidato estudou." "Os servidores entregaram os documentos." "O juiz proferiu a sentença."
Predicado nominal: o núcleo é um nome (adjetivo ou substantivo) que atribui característica, estado ou condição ao sujeito; o verbo apenas liga. "O candidato estava nervoso." (sujeito: o candidato; verbo de ligação: estava; predicativo do sujeito: nervoso). Verbos de ligação: ser, estar, permanecer, continuar, parecer, ficar, tornar-se. O verbo não é de ligação em todos os contextos: "O servidor está cansado." (ligação) × "O servidor está no tribunal." (na análise tradicional, intransitivo com adjunto adverbial de lugar).
Predicado verbo-nominal: dois núcleos — um verbo significativo e um nome que funciona como predicativo. "O candidato chegou cansado." (verbo: chegou; predicativo do sujeito: cansado). "O juiz considerou a decisão adequada." (verbo: considerou; objeto direto: a decisão; predicativo do objeto: adequada).
Comparação: verbal (núcleo verbo significativo: "O servidor trabalhou."); nominal (núcleo nome: "O servidor está cansado."); verbo-nominal (verbo + nome: "O servidor chegou cansado.").

PREDICAÇÃO VERBAL
Relação entre o verbo e os elementos que completam seu sentido. Os verbos são intransitivos, transitivos diretos, transitivos indiretos, transitivos diretos e indiretos e de ligação.
Intransitivo (VI): não exige complemento ("O bebê nasceu." "O servidor chegou." "A criança dormiu."). Pode vir com informações adicionais, que não são objetos: "O servidor chegou ontem ao tribunal." (ontem: adjunto adverbial de tempo; ao tribunal: adjunto adverbial de lugar/destino).
Transitivo direto (VTD): complemento sem preposição obrigatória, o objeto direto ("O candidato resolveu a questão." — resolveu o quê?). Transitivo indireto (VTI): complemento com preposição exigida, o objeto indireto ("O candidato precisa de orientação." "O servidor obedeceu às regras." "O juiz discordou da decisão."). Transitivo direto e indireto (VTDI): dois complementos ("O servidor entregou o documento ao diretor." "O banco concedeu um empréstimo ao cliente."). De ligação (VL): relaciona o sujeito a uma característica, estado ou condição ("A prova está difícil." "O candidato parece tranquilo." "O servidor continua dedicado."), e o termo que caracteriza é o predicativo do sujeito.
Resumo: intransitivo — não exige complemento; VTD — objeto direto; VTI — objeto indireto; VTDI — OD + OI; VL — predicativo.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Complementos verbais, complemento nominal e adjunto adnominal', 30, $$OBJETO DIRETO
Complemento de verbo transitivo direto, normalmente sem preposição obrigatória. "O servidor analisou o processo." "A comissão divulgou o resultado." Pode ser substantivo ("Li o livro."), pronome ("Eu o encontrei.") ou oração ("Desejo que você seja aprovado."). Objeto direto preposicionado: "O candidato respeitou a todos." "Amar a Deus." "Não prejudique a ninguém." A presença da preposição não faz do termo, automaticamente, objeto indireto.

OBJETO INDIRETO
Complemento de verbo transitivo indireto, com a preposição exigida pelo verbo. "Gosto de português." "Necessito de orientação." "Obedeço às normas." "Confio em você." Pronomes: o, a, os, as exercem em geral função de objeto direto ("O diretor chamou-o."); lhe, lhes, de objeto indireto ("O servidor entregou-lhe o documento."). A análise depende da regência do verbo e do contexto.

COMPLEMENTO NOMINAL
Completa o sentido de um nome (substantivo abstrato, adjetivo ou advérbio); vem sempre com preposição. "A necessidade de ajuda era evidente." (nome: necessidade; CN: de ajuda). "O servidor estava favorável à proposta." (adjetivo: favorável). "O candidato agiu contrariamente às regras." (advérbio: contrariamente). Completa nome, e não verbo.

ADJUNTO ADNOMINAL
Acompanha um substantivo, caracterizando-o, determinando-o ou especificando-o; pode ser artigo, adjetivo, pronome, numeral ou locução adjetiva. "Os dois novos servidores chegaram." (os, dois, novos: adjuntos adnominais; servidores: núcleo). "O documento do diretor desapareceu." (o: adjunto adnominal; do diretor: adjunto adnominal, posse ou pertencimento).

COMPLEMENTO NOMINAL × ADJUNTO ADNOMINAL
"A crítica ao servidor foi injusta." — "ao servidor" completa o substantivo abstrato "crítica" e indica quem recebeu a crítica: complemento nominal. "A crítica do servidor foi injusta." — "do servidor" indica quem fez a crítica: adjunto adnominal.
Regra prática (substantivos abstratos): o termo preposicionado que representa o alvo ou destinatário da ação expressa pelo substantivo é, em geral, complemento nominal; o que representa agente, autor, possuidor ou responsável é, em geral, adjunto adnominal. "A construção da ponte" (a ponte foi construída: alvo → CN) × "A construção do engenheiro" (o engenheiro construiu: agente → adjunto adnominal).
Comparativos: amor à família (CN) × amor de mãe (adj. adnominal); proteção aos idosos (CN) × proteção do Estado (adj. adnominal, se indicar agente); medo de altura (CN) × casa de madeira (adj. adnominal); respeito às leis (CN) × livro do aluno (adj. adnominal). Cuidado: não basta ver se há preposição; ambos podem ser preposicionados. Analise o sentido.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Adjunto adverbial, predicativos, aposto, vocativo, análise completa e pegadinhas', 30, $$ADJUNTO ADVERBIAL
Modifica verbo, adjetivo ou outro advérbio, acrescentando circunstância: tempo, lugar, modo, causa, finalidade, intensidade, companhia, instrumento, meio, negação, afirmação, dúvida, concessão, condição. "O candidato estudou ontem." (tempo). "O servidor trabalha no tribunal." (lugar). "A candidata respondeu corretamente." (modo). "O servidor faltou por doença." (causa). "O candidato estudou para a aprovação." (finalidade). Outros: "Hoje estudarei." (tempo); "Trabalho aqui." (lugar); "Estudou muito." (intensidade); "Saiu com os amigos." (companhia); "Cortou com a tesoura." (instrumento); "Não compareceu." (negação); "Certamente passará." (afirmação); "Talvez consiga." (dúvida). Pode modificar adjetivo ou advérbio: "muito cansado" (muito modifica o adjetivo); "bastante longe" (bastante modifica o advérbio).

PREDICATIVO DO SUJEITO E DO OBJETO
Predicativo do sujeito: atribui característica, estado ou condição ao sujeito. "O candidato está preparado." "A servidora chegou cansada." "Os alunos permaneceram atentos." Predicativo do objeto: atribui característica ao objeto. "Considero a prova difícil." (objeto direto: a prova; predicativo do objeto: difícil.) "O juiz julgou o réu culpado." "A comissão declarou o candidato habilitado." Comparação: "O candidato está nervoso." × "Considero o candidato nervoso."; "A prova parece fácil." × "Achei a prova fácil."; "O servidor chegou cansado." × "Encontrei o servidor cansado."

APOSTO
Termo que explica, especifica, resume ou desenvolve outro. Explicativo: "Machado de Assis, grande escritor brasileiro, nasceu no Rio de Janeiro." Enumerativo: "Comprei três materiais: livro, caderno e caneta." Resumitivo: "Livros, provas e apostilas, tudo estava organizado." Especificativo: "A cidade de São Paulo é populosa." "Só desejo uma coisa: aprovação." (aposto do termo "uma coisa").

VOCATIVO
Termo usado para chamar ou interpelar alguém: "Candidato, leia o enunciado." "Senhor diretor, precisamos conversar." "Venha aqui, João." Não é sujeito nem complemento verbal. Aposto × vocativo: "João, meu irmão, chegou cedo." ("meu irmão" explica quem é João: aposto) × "João, venha aqui!" ("João" é a pessoa chamada: vocativo). O vocativo é isolado por vírgula.

ANÁLISE COMPLETA, PASSO A PASSO
Frase: "Os servidores do tribunal entregaram os documentos ao diretor ontem." 1) Verbo: entregaram. 2) Sujeito: os servidores do tribunal (simples; núcleo: servidores). 3) Predicação: quem entrega, entrega algo a alguém — transitivo direto e indireto. 4) Complementos: entregaram o quê? os documentos (objeto direto); a quem? ao diretor (objeto indireto). 5) Termos acessórios: ontem (adjunto adverbial de tempo); "do tribunal" (adjunto adnominal).
Resultado: Os (adjunto adnominal) servidores (núcleo do sujeito) do tribunal (adjunto adnominal) entregaram (VTDI) os documentos (OD) ao diretor (OI) ontem (adjunto adverbial de tempo).

PEGADINHAS CLÁSSICAS
1) Sujeito nem sempre pratica a ação ("A decisão foi publicada."). 2) Sujeito oculto não é inexistente ("Estudamos muito."). 3) Haver (existir) fica no singular ("Havia muitos candidatos."). 4) Fazer (tempo) fica no singular ("Faz três anos que estudo."). 5) A preposição não transforma automaticamente o termo em objeto indireto ("Respeito a todos." — OD preposicionado). 6) Nem todo verbo com informação de lugar é transitivo ("O servidor chegou ao tribunal." — intransitivo; "ao tribunal" indica destino). 7) Complemento nominal completa nome; objeto completa verbo. 8) Adjunto adnominal caracteriza ou determina o substantivo ("O novo servidor chegou."). 9) Predicativo não é adjunto adnominal ("O candidato nervoso chegou." — adjunto adnominal; "O candidato chegou nervoso." — predicativo do sujeito). 10) Vocativo não é sujeito ("Candidato, leia a questão.").$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Sujeito e predicado', 8,
    $$Nas questões em que há termo a classificar, ele aparece entre colchetes.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Predicação verbal e complementos', 8, $$Identifique a transitividade e o tipo de complemento.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Complemento nominal e adjuntos', 8, $$Complemento nominal × adjunto adnominal; adjunto adverbial; predicativo.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Análise sintática geral', 8, $$Vocativo, aposto, índice de indeterminação e análise completa.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: sujeito oculto e paciente, objeto direto preposicionado, estar intransitivo, CN × adjunto adnominal, aposto enumerativo, período, frase sem verbo, adjunto adverbial de intensidade, predicativo e partícula apassivadora.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Resumo, plano de revisão e próximo módulo', 8, $$O QUE VOCÊ PRECISA DOMINAR
Sujeito simples (um núcleo), composto (dois ou mais), oculto (pelo contexto ou verbo), indeterminado (agente não identificado), oração sem sujeito (verbos impessoais). Predicado verbal (núcleo verbo), nominal (núcleo nome), verbo-nominal (verbo + nome). Objeto direto completa verbo sem preposição obrigatória; objeto indireto, com preposição exigida. Complemento nominal completa nome; adjunto adnominal determina ou caracteriza substantivo; adjunto adverbial indica circunstância; predicativo atribui característica ao sujeito ou ao objeto; aposto explica, enumera ou resume; vocativo chama ou interpela.

PLANO DE REVISÃO
1ª revisão: releia os conceitos e refaça as tabelas de sujeito, predicado e predicação. 2ª revisão: concentre-se em complemento nominal × adjunto adnominal, objeto direto × indireto, predicativo × adjunto adnominal. 3ª revisão: refaça as 20 questões sem consultar. Meta: pelo menos 16 acertos em 20. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 15 — sintaxe do período composto: coordenação e subordinação. Orações coordenadas (sindéticas e assindéticas), subordinadas substantivas, adjetivas e adverbiais, orações reduzidas, conjunções e valores semânticos, e pontuação no período composto, com questões de interpretação sintática.
Marque este bloco como concluído para fechar o Módulo 14.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito é composto.',
   '{"A":"O servidor chegou cedo.","B":"João e Maria participaram da reunião.","C":"Estudamos durante a manhã.","D":"Havia muitos candidatos na sala.","E":"Precisa-se de funcionários."}'::jsonb,
   'B', '"João e Maria" tem dois núcleos: sujeito composto. A: simples; C: oculto (nós); D: oração sem sujeito; E: indeterminado.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Na oração “Disseram que o resultado será divulgado amanhã”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'D', '"Disseram" está na 3ª pessoa do plural, sem sujeito expresso nem identificável: sujeito indeterminado.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre oração sem sujeito.',
   '{"A":"Os candidatos chegaram cedo.","B":"Precisa-se de servidores.","C":"Há muitos processos pendentes.","D":"Os servidores trabalham bastante.","E":"Publicaram o edital."}'::jsonb,
   'C', '"Haver" (existir) é impessoal. B e E têm sujeito indeterminado.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “Os candidatos permaneceram tranquilos durante a prova”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Inexistente.","E":"Composto."}'::jsonb,
   'B', '"Permaneceram" é verbo de ligação e "tranquilos" caracteriza o sujeito: predicado nominal.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta predicado verbo-nominal.',
   '{"A":"O servidor trabalha diariamente.","B":"A prova estava difícil.","C":"O candidato chegou cansado.","D":"O diretor permaneceu tranquilo.","E":"O processo foi arquivado."}'::jsonb,
   'C', '"Chegou" (verbo significativo) + "cansado" (predicativo do sujeito): dois núcleos.'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Na oração “O candidato necessita de orientação”, o termo “de orientação” exerce a função de:',
   '{"A":"Objeto direto.","B":"Complemento nominal.","C":"Objeto indireto.","D":"Adjunto adverbial.","E":"Predicativo do sujeito."}'::jsonb,
   'C', '"Necessitar" é transitivo indireto e exige "de": objeto indireto.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Em “O servidor entregou o relatório ao diretor”, o verbo é:',
   '{"A":"Intransitivo.","B":"Transitivo direto.","C":"Transitivo indireto.","D":"Transitivo direto e indireto.","E":"De ligação."}'::jsonb,
   'D', 'Quem entrega, entrega algo (o relatório: OD) a alguém (ao diretor: OI).'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes exerce função de objeto direto.',
   '{"A":"O candidato precisa [de ajuda].","B":"O servidor obedeceu [às normas].","C":"O diretor entregou o documento [ao funcionário].","D":"O candidato resolveu [a questão].","E":"A servidora gosta [de português]."}'::jsonb,
   'D', '"Resolveu a questão": VTD e objeto direto. Nas demais, os termos são objetos indiretos.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Na oração “O juiz considerou a decisão adequada”, o termo “adequada” é:',
   '{"A":"Adjunto adnominal.","B":"Objeto indireto.","C":"Predicativo do objeto.","D":"Predicativo do sujeito.","E":"Complemento nominal."}'::jsonb,
   'C', '"Adequada" atribui característica ao objeto direto "a decisão": predicativo do objeto.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo é intransitivo.',
   '{"A":"O candidato comprou um livro.","B":"O servidor necessita de ajuda.","C":"O bebê nasceu.","D":"O diretor entregou o documento ao funcionário.","E":"A comissão analisou o processo."}'::jsonb,
   'C', '"Nasceu" não exige complemento.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Em “A necessidade de recursos era evidente”, o termo “de recursos” é:',
   '{"A":"Objeto indireto.","B":"Adjunto adnominal.","C":"Complemento nominal.","D":"Adjunto adverbial.","E":"Predicativo."}'::jsonb,
   'C', 'Completa o sentido do substantivo abstrato "necessidade": complemento nominal.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Na oração “O documento do diretor desapareceu”, o termo “do diretor” exerce função de:',
   '{"A":"Complemento nominal.","B":"Adjunto adnominal.","C":"Objeto indireto.","D":"Objeto direto.","E":"Predicativo do sujeito."}'::jsonb,
   'B', 'Acompanha o substantivo "documento" e indica posse: adjunto adnominal.'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é adjunto adverbial de tempo.',
   '{"A":"O candidato estudou [na biblioteca].","B":"O servidor respondeu [calmamente].","C":"A prova será realizada [amanhã].","D":"O diretor estava [muito] satisfeito.","E":"O candidato faltou [por doença]."}'::jsonb,
   'C', '"Amanhã" indica quando: tempo. A: lugar; B: modo; D: intensidade; E: causa.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Em “A crítica ao servidor foi injusta”, o termo “ao servidor” é:',
   '{"A":"Adjunto adnominal.","B":"Complemento nominal.","C":"Objeto indireto.","D":"Objeto direto.","E":"Aposto."}'::jsonb,
   'B', 'Completa o substantivo abstrato "crítica" e indica quem a recebe: complemento nominal.'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes exerce função de predicativo do sujeito.',
   '{"A":"O servidor chegou [cedo].","B":"O servidor chegou [cansado].","C":"O [novo] servidor chegou.","D":"O servidor entregou [o documento].","E":"O servidor trabalha [diariamente]."}'::jsonb,
   'B', '"Cansado" caracteriza o sujeito e se liga ao verbo significativo: predicativo do sujeito. A e E: adjuntos adverbiais; C: adjunto adnominal; D: objeto direto.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Em “Candidato, leia atentamente o enunciado”, o termo “Candidato” é:',
   '{"A":"Sujeito simples.","B":"Objeto direto.","C":"Vocativo.","D":"Aposto.","E":"Adjunto adnominal."}'::jsonb,
   'C', 'Chama ou interpela o interlocutor: vocativo.'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um aposto explicativo.',
   '{"A":"João, venha aqui!","B":"O candidato estudou muito.","C":"Machado de Assis, grande escritor brasileiro, escreveu importantes obras.","D":"O servidor entregou o documento.","E":"A prova estava difícil."}'::jsonb,
   'C', '"Grande escritor brasileiro" explica quem é Machado de Assis. Em A, "João" é vocativo.'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Na oração “Precisa-se de funcionários”, o “se” funciona como:',
   '{"A":"Partícula apassivadora.","B":"Pronome reflexivo.","C":"Índice de indeterminação do sujeito.","D":"Conjunção integrante.","E":"Pronome relativo."}'::jsonb,
   'C', '"Precisar de" exige preposição; o sujeito é indeterminado e o verbo fica no singular.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a classificação sintática está correta.',
   '{"A":"Em “Havia muitos candidatos”, “muitos candidatos” é sujeito.","B":"Em “Faz dois anos que estudo”, “dois anos” é sujeito.","C":"Em “O servidor está cansado”, “cansado” é predicativo do sujeito.","D":"Em “O candidato precisa de ajuda”, “de ajuda” é complemento nominal.","E":"Em “O diretor chamou o servidor”, “o servidor” é objeto indireto."}'::jsonb,
   'C', '"Estar" é verbo de ligação e "cansado" é predicativo do sujeito. A e B: verbos impessoais; D: "de ajuda" é objeto indireto; E: "o servidor" é objeto direto.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Analise: “Os novos servidores entregaram os documentos ao diretor ontem.” Assinale a análise correta.',
   '{"A":"“Os novos servidores” é objeto direto.","B":"“Os documentos” é objeto indireto.","C":"“Ao diretor” é objeto direto.","D":"“Ontem” é adjunto adverbial de tempo.","E":"“Novos” é predicativo do sujeito."}'::jsonb,
   'D', '"Ontem" indica tempo. "Os novos servidores": sujeito; "novos": adjunto adnominal; "os documentos": OD; "ao diretor": OI.'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Em “Estudamos bastante”, o sujeito é:',
   '{"A":"Simples.","B":"Oculto (nós).","C":"Indeterminado.","D":"Inexistente.","E":"Composto."}'::jsonb,
   'B', 'A terminação verbal identifica o sujeito "nós": oculto.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Em “A decisão foi publicada pelo juiz”, o sujeito é:',
   '{"A":"O juiz.","B":"A decisão (sujeito paciente).","C":"Pelo juiz.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'B', 'A decisão sofre a ação; "pelo juiz" é agente da passiva.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Em “O candidato respeitou a todos”, o termo “a todos” é:',
   '{"A":"Objeto indireto.","B":"Objeto direto preposicionado.","C":"Complemento nominal.","D":"Adjunto adverbial.","E":"Predicativo."}'::jsonb,
   'B', '"Respeitar" é transitivo direto; a preposição não altera isso: objeto direto preposicionado.'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Em “O servidor está no tribunal”, na análise tradicional:',
   '{"A":"“Está” é de ligação e “no tribunal” é predicativo.","B":"“Está” é intransitivo e “no tribunal” é adjunto adverbial de lugar.","C":"“Está” é transitivo direto.","D":"“Está” é transitivo indireto.","E":"“Está” é impessoal."}'::jsonb,
   'B', 'Com sentido de localização, "estar" é intransitivo; "no tribunal" indica lugar.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo entre colchetes é complemento nominal.',
   '{"A":"O livro [do aluno] ficou na mesa.","B":"O respeito [às leis] é fundamental.","C":"A casa [de madeira] é antiga.","D":"O amor [de mãe] é incondicional.","E":"O cachorro [do vizinho] latiu."}'::jsonb,
   'B', '"Às leis" completa o substantivo abstrato "respeito" e é o alvo do respeito. Os demais são adjuntos adnominais.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Em “Amor de mãe é incondicional”, o termo “de mãe” é:',
   '{"A":"Complemento nominal.","B":"Adjunto adnominal.","C":"Objeto indireto.","D":"Adjunto adverbial.","E":"Aposto."}'::jsonb,
   'B', '"De mãe" indica quem sente o amor (agente): adjunto adnominal.'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Em “Trouxe tudo: livros, canetas e cadernos”, o termo “livros, canetas e cadernos” é:',
   '{"A":"Objeto direto.","B":"Aposto enumerativo.","C":"Vocativo.","D":"Predicativo.","E":"Adjunto adverbial."}'::jsonb,
   'B', 'Enumera e especifica o termo "tudo": aposto enumerativo.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta período composto.',
   '{"A":"O candidato estudou bastante.","B":"O candidato estudou bastante e conseguiu aprovação.","C":"Os servidores estavam trabalhando.","D":"Silêncio!","E":"A prova foi aplicada."}'::jsonb,
   'B', 'Dois verbos (estudou e conseguiu) = duas orações. "Estavam trabalhando" é uma só locução verbal.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   '“Que excelente notícia!” é:',
   '{"A":"Uma oração.","B":"Um período composto.","C":"Uma frase sem verbo, com sentido completo.","D":"Um período simples com verbo oculto obrigatório.","E":"Uma locução verbal."}'::jsonb,
   'C', 'Frase pode não ter verbo e ter sentido completo.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Em “O diretor estava muito cansado”, a palavra “muito” é adjunto adverbial de intensidade e modifica:',
   '{"A":"O verbo.","B":"O substantivo.","C":"O adjetivo.","D":"A preposição.","E":"O artigo."}'::jsonb,
   'C', '"Muito" intensifica o adjetivo "cansado".'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Em “O candidato nervoso chegou” o termo “nervoso” é adjunto adnominal. Em “O candidato chegou nervoso”, é:',
   '{"A":"Adjunto adverbial.","B":"Predicativo do sujeito.","C":"Objeto direto.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'B', 'Depois do verbo, atribui estado ao sujeito no momento da ação: predicativo do sujeito.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'Assinale a alternativa em que o “se” é partícula apassivadora.',
   '{"A":"Precisa-se de funcionários.","B":"Vive-se bem naquela cidade.","C":"Contratam-se funcionários.","D":"Trata-se de assuntos importantes.","E":"Confia-se nos resultados."}'::jsonb,
   'C', '"Contratam-se funcionários" = "Funcionários são contratados": o verbo concorda com o sujeito paciente. As demais têm sujeito indeterminado.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
