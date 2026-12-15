-- TJSP — Bloco I (Língua Portuguesa) — Módulo 27: predicação verbal — verbos transitivos, intransitivos e de ligação; predicação em contexto.
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 27 (Módulo 27).
delete from days where track = 'tjsp' and week = 101 and day_number = 27;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 27, 'Predicação verbal: verbos transitivos, intransitivos e de ligação; predicação em contexto')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Fundamentos: verbo intransitivo, transitivo direto, indireto e direto e indireto', 35, $$POR QUE ESTE MÓDULO IMPORTA
A banca explora verbos que mudam de classificação conforme o contexto, a diferença entre verbo transitivo e intransitivo, os verbos de ligação e a identificação dos complementos verbais. Não basta decorar a classificação de um verbo: é preciso analisar o sentido que ele tem na oração.

PREDICAÇÃO VERBAL
Relação entre o verbo e os termos que completam ou acompanham seu sentido. Conforme a necessidade de complementos: verbo intransitivo (VI), transitivo direto (VTD), transitivo indireto (VTI), transitivo direto e indireto (VTDI) e verbo de ligação (VL).

VERBO INTRANSITIVO (VI)
Tem sentido completo no contexto, sem objeto direto ou indireto. "O candidato morreu." "O servidor nasceu." "A testemunha compareceu." "O funcionário sorriu." "O processo prescreveu." Pode vir com adjuntos adverbiais (pegadinha importante): "O candidato chegou ontem ao tribunal." (chegou: VI; ontem: adjunto adverbial de tempo; ao tribunal: adjunto adverbial de lugar, destino). "O servidor dormiu tranquilamente no alojamento." (dormiu: VI; tranquilamente: modo; no alojamento: lugar). Existir uma expressão depois do verbo não significa que seja objeto. Regra: o intransitivo não exige objeto, mas pode vir com adjuntos adverbiais.

VERBO TRANSITIVO DIRETO (VTD)
Exige complemento sem preposição obrigatória: o objeto direto. "O juiz analisou o processo." (analisou o quê? o processo). "O servidor entregou o documento." "A comissão publicou o resultado." "O candidato resolveu a questão." Exemplos: arquivou o documento; convocou os candidatos; proferiu a sentença; recebeu a correspondência; confirmou os fatos. A preposição não transforma automaticamente o OD em OI: "O funcionário respeitou a todos." (respeitou: VTD; a todos: objeto direto preposicionado).

VERBO TRANSITIVO INDIRETO (VTI)
Exige complemento com preposição: o objeto indireto. "O candidato precisa de orientação." (precisa de quê?). "O servidor obedeceu às determinações." "A testemunha discordou da decisão." "O funcionário acredita no resultado." Verbos frequentes: gostar de; precisar de; necessitar de; obedecer a; desobedecer a; discordar de; concordar com; referir-se a; depender de; simpatizar com; acreditar em; aspirar a (desejar). A classificação depende do sentido; alguns verbos têm mais de uma regência.

VERBO TRANSITIVO DIRETO E INDIRETO (VTDI)
Exige objeto direto e objeto indireto. "O servidor entregou o documento ao diretor." (entregou o quê? o documento; a quem? ao diretor). "O juiz concedeu o benefício ao requerente." "A comissão enviou o resultado aos candidatos." "O servidor informou a decisão ao diretor." "O funcionário ofereceu ajuda ao colega." "O tribunal comunicou a convocação aos aprovados." Substituição pronominal: "O servidor entregou-lhe o documento." (lhe: OI; o documento: OD) × "O servidor entregou-o ao diretor." (o: OD; ao diretor: OI).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Verbos de ligação, predicativo e tipos de predicado', 30, $$VERBOS DE LIGAÇÃO
Ligam o sujeito a uma característica, estado ou condição (predicativo do sujeito); nessa função, não expressam ação. "O servidor está cansado." (está: verbo de ligação; cansado: predicativo do sujeito). Principais: ser ("O candidato é dedicado."), estar ("O servidor está preocupado."), permanecer ("O funcionário permaneceu tranquilo."), continuar ("O processo continua pendente."), parecer ("A decisão parece correta."), ficar ("O candidato ficou satisfeito."), tornar-se ("O servidor tornou-se responsável."), andar ("O funcionário anda preocupado."), viver ("O candidato vive ansioso."). Nem sempre são de ligação: depende do contexto.

LIGAÇÃO × SIGNIFICATIVO
"O servidor está cansado." (ligação; predicativo) × "O servidor está no tribunal." (significativo, localização; "no tribunal": adjunto adverbial de lugar). "O funcionário permanece tranquilo." (ligação: estado) × "O funcionário permanece no setor." (significativo: permanência em lugar). Ficar: "Ficou preocupado." (ligação) × "Ficou em casa." (significativo). Andar: "Anda triste." × "Anda pelo corredor." Viver: "Vive ansioso." × "Vive em Ribeirão Preto." Continuar: "Continua doente." × "Continua o trabalho." (VTD). Parecer: "Parece cansado." × "Parece com o pai." (sentido de semelhança; a expressão completa o verbo; sem predicativo do sujeito na análise tradicional).

PREDICATIVO DO SUJEITO
Pode vir com verbo de ligação ou com verbo significativo. "O candidato estava nervoso." (ligação) × "O candidato chegou nervoso." (significativo). A função de "nervoso" é a mesma; muda o tipo de verbo.

PREDICADO VERBAL, NOMINAL E VERBO-NOMINAL
Verbal: núcleo é verbo significativo ("O servidor analisou o processo."). Nominal: núcleo é o predicativo do sujeito, ligado por verbo de ligação ("O servidor estava preocupado."). Verbo-nominal: dois núcleos, verbo significativo e predicativo ("O candidato chegou cansado." "A comissão considerou o pedido improcedente." — verbo significativo + objeto direto + predicativo do objeto). Quadro: verbal — "O juiz decidiu."; nominal — "O juiz estava tranquilo."; verbo-nominal — "O juiz saiu satisfeito."$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Verbos que mudam de predicação conforme o sentido', 30, $$O MESMO VERBO, CLASSIFICAÇÕES DIFERENTES
A banca gosta de apresentar o mesmo verbo em frases diferentes e perguntar se mantém a classificação. A resposta pode ser não.
Assistir: ver, presenciar — VTI ("O candidato assistiu ao julgamento."); prestar assistência — VTD ("O médico assistiu o paciente."); caber, pertencer — VTI ("Esse direito assiste ao servidor."); morar (tradicional) — VI ("O servidor assiste em São Paulo.", com lugar).
Aspirar: respirar, sorver — VTD ("O funcionário aspirou o ar puro."); desejar, pretender — VTI ("O candidato aspira ao cargo público.").
Visar: mirar — VTD ("O atleta visou o alvo."); ter como objetivo — tradicionalmente VTI ("O projeto visa ao aperfeiçoamento do serviço público."; na língua atual também se registra "visar o aperfeiçoamento", mas em regência tradicional a banca pode cobrar a preposição); dar visto — VTD ("O diretor visou o documento.").
Querer: desejar — VTD ("O candidato quer uma vaga."); estimar, gostar — VTI ("A família quer muito ao servidor.").
Agradar: satisfazer — VTI ("A decisão agradou aos candidatos."); fazer carinho — VTD ("A mãe agradou o filho.").
Proceder: ter fundamento — VI ("A reclamação não procede."); originar-se — VI com adjunto adverbial de origem ("O servidor procede de outra comarca."); realizar, dar início — VTI ("A comissão procedeu à análise dos documentos.").
Informar: "O servidor informou o resultado ao candidato." (OD: o resultado; OI: ao candidato) × "O servidor informou o candidato sobre o resultado." (OD: o candidato; "sobre o resultado": tradicionalmente objeto indireto). Observe a regência efetivamente apresentada.
Pagar: "O candidato pagou a taxa." (VTD) / "O candidato pagou ao funcionário." (VTI) / "O candidato pagou a taxa ao funcionário." (VTDI). Perdoar: "O servidor perdoou a ofensa." (OD) / "O servidor perdoou ao colega." (OI) / "O servidor perdoou a ofensa ao colega." (OD + OI).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Verbos impessoais, roteiro de análise, pegadinhas e tabelas', 20, $$VERBOS IMPESSOAIS E PREDICAÇÃO
Verbo impessoal não tem sujeito, mas isso não significa que seja sempre intransitivo. Haver (existir): "Havia muitos candidatos na sala." (havia: impessoal e transitivo direto; muitos candidatos: objeto direto; na sala: adjunto adverbial de lugar); fica no singular. Fazer (tempo decorrido): "Faz três anos que o servidor trabalha no tribunal." (impessoal; "três anos" é analisado tradicionalmente como objeto direto; não há sujeito). Fenômenos meteorológicos: "Choveu durante a madrugada." (impessoal e intransitivo; durante a madrugada: adjunto adverbial de tempo); em sentido figurado há sujeito: "Choveram reclamações contra o atendimento." Haver: "Há candidatos na sala." / "Há dois anos não estudo." (impessoal, VTD) × "Os candidatos existem." (existir: VI) × "Os candidatos chegaram." (chegar: VI).

ROTEIRO DE ANÁLISE
1) Localize o verbo (e veja se há locução). 2) Analise o sentido no contexto: ação, acontecimento, estado ou ligação? 3) Verifique se exige complemento (se não, VI ou VL). 4) Observe a regência: sem preposição obrigatória, VTD; com preposição, VTI. 5) Procure dois complementos (VTDI). 6) Procure predicativo: verbo de ligação ou, com verbo significativo, predicado verbo-nominal.
Quadro: VI (não exige objeto: "O candidato chegou."); VTD (objeto direto: "Analisou o processo."); VTI (objeto indireto: "Precisa de ajuda."); VTDI (dois objetos: "Entregou o documento ao diretor."); VL (liga sujeito a predicativo: "O servidor está cansado.").

DEZ ERROS A EVITAR
1) Classificar o verbo isoladamente. 2) Achar que toda expressão depois do verbo é objeto. 3) Esquecer que o VI pode ter adjuntos adverbiais. 4) Achar que verbo de ligação indica só estado permanente (pode indicar estado transitório, mudança ou continuidade). 5) Esquecer que o mesmo verbo pode ser VTD ou VTI conforme o sentido. 6) Achar que a preposição faz o termo virar OI. 7) Esquecer que verbo significativo pode vir com predicativo. 8) Achar que verbo impessoal é sempre intransitivo. 9) Esquecer que haver (existir) é impessoal e transitivo direto. 10) Confundir predicado nominal com verbo-nominal: conte os núcleos.

VERBOS PARA MEMORIZAR
Assistir (ver): VTI; assistir (prestar assistência): VTD. Aspirar (desejar): VTI; aspirar (respirar): VTD. Visar (mirar): VTD; visar (ter por objetivo): tradicionalmente VTI. Querer (desejar): VTD; querer (estimar): VTI. Agradar (satisfazer): VTI; agradar (fazer carinho): VTD. Proceder (ter fundamento): VI; proceder (dar início a): VTI.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Predicação verbal', 10, $$Nas questões em que há verbo a classificar, ele aparece entre colchetes ou entre aspas.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Ligação × significativo, tipos de predicado, haver e verbos que mudam de sentido.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: intransitivo, VTDI, adjuntos adverbiais, haver, andar, parecer, verbo-nominal, pagar, perdoar, proceder e choveu.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Diferencio verbo transitivo e intransitivo; identifico VTD, VTI e VTDI; reconheço verbos de ligação; diferencio verbo de ligação e verbo significativo; identifico predicativo do sujeito e do objeto; diferencio predicado verbal, nominal e verbo-nominal; reconheço verbos que mudam de transitividade conforme o sentido; identifico verbos impessoais e sua predicação; diferencio objetos de adjuntos adverbiais. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 28 — período simples e período composto: identificação, estrutura, orações e relações sintáticas; quantas orações há em uma frase e como se relacionam, como base para coordenadas e subordinadas.
Marque este bloco como concluído para fechar o Módulo 27.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na oração “O servidor arquivou o processo”, o verbo “arquivou” é:',
   '{"A":"Intransitivo","B":"Transitivo indireto","C":"De ligação","D":"Transitivo direto","E":"Transitivo direto e indireto"}'::jsonb,
   'D', 'Arquivou o quê? O processo: objeto direto.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “O candidato precisa de orientação”, o verbo “precisa” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'B', '"Precisar" exige "de": objeto indireto.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na frase “O funcionário chegou ontem ao tribunal”, o verbo “chegou” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"Transitivo direto e indireto","E":"De ligação"}'::jsonb,
   'C', '"Ontem" e "ao tribunal" são adjuntos adverbiais: o verbo é intransitivo.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Em “O servidor entregou o documento ao diretor”, o verbo é:',
   '{"A":"Intransitivo","B":"Transitivo direto","C":"Transitivo indireto","D":"Transitivo direto e indireto","E":"De ligação"}'::jsonb,
   'D', 'Entregou o documento (OD) a alguém (OI).'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo entre colchetes funciona como verbo de ligação.',
   '{"A":"O servidor [permaneceu] no tribunal.","B":"O funcionário [anda] pelo corredor.","C":"O candidato [ficou] preocupado.","D":"O juiz [continuou] o julgamento.","E":"O servidor [vive] em Ribeirão Preto."}'::jsonb,
   'C', '"Ficou" liga o sujeito ao predicativo "preocupado". Nas demais, indica permanência, deslocamento, continuação de uma ação ou moradia.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Na oração “O candidato assistiu ao julgamento”, o verbo “assistir” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'B', 'No sentido de presenciar, exige "a": transitivo indireto.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Em “O médico assistiu o paciente”, o verbo “assistir” é:',
   '{"A":"Transitivo indireto","B":"Intransitivo","C":"De ligação","D":"Transitivo direto","E":"Transitivo direto e indireto"}'::jsonb,
   'D', 'No sentido de prestar assistência, é transitivo direto.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “aspirar” é transitivo indireto.',
   '{"A":"O funcionário aspirou o ar.","B":"O candidato aspirou ao cargo público.","C":"O atleta aspirou o perfume.","D":"O servidor aspirou a poeira.","E":"A criança aspirou o vapor."}'::jsonb,
   'B', 'No sentido de desejar, "aspirar a". Nas demais, significa respirar (VTD).'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Na frase “O projeto visa ao aperfeiçoamento do atendimento”, a classificação tradicional do verbo “visar” é:',
   '{"A":"Transitivo direto","B":"Intransitivo","C":"Transitivo indireto","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'C', 'No sentido de ter como objetivo, a regência tradicional exige "a".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “A reclamação não procede”, o verbo “proceder” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Transitivo direto e indireto","D":"Intransitivo","E":"De ligação"}'::jsonb,
   'D', 'No sentido de ter fundamento, não exige complemento.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na oração “O servidor permanece tranquilo”, o verbo “permanece” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'D', 'Liga o sujeito ao predicativo "tranquilo".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “O servidor permanece no setor”, a expressão “no setor” funciona como:',
   '{"A":"Predicativo do sujeito","B":"Objeto indireto","C":"Adjunto adverbial de lugar","D":"Objeto direto","E":"Complemento nominal"}'::jsonb,
   'C', '"Permanecer" indica aqui permanência em lugar; "no setor" é adjunto adverbial de lugar.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Na frase “A comissão considerou o recurso improcedente”, o predicado é:',
   '{"A":"Verbal","B":"Nominal","C":"Verbo-nominal","D":"Inexistente","E":"Sem sujeito"}'::jsonb,
   'C', 'Verbo significativo (considerou) + predicativo do objeto (improcedente).'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Em “O servidor estava preocupado”, o predicado é:',
   '{"A":"Verbal","B":"Nominal","C":"Verbo-nominal","D":"Sem sujeito","E":"Inexistente"}'::jsonb,
   'B', 'Verbo de ligação + predicativo do sujeito: o núcleo é "preocupado".'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Na oração “Havia muitos candidatos na sala”, o verbo “havia” é:',
   '{"A":"Intransitivo e pessoal","B":"Transitivo indireto e pessoal","C":"Transitivo direto e impessoal","D":"De ligação e pessoal","E":"Transitivo direto e pessoal"}'::jsonb,
   'C', 'Haver (existir) é impessoal e transitivo direto: "muitos candidatos" é objeto direto.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O candidato chegou cansado”, o verbo “chegou” é:',
   '{"A":"De ligação","B":"Transitivo direto","C":"Transitivo indireto","D":"Intransitivo","E":"Transitivo direto e indireto"}'::jsonb,
   'D', 'Verbo significativo sem complemento; "cansado" é predicativo do sujeito.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo é transitivo direto e indireto.',
   '{"A":"O funcionário sorriu.","B":"O candidato gosta de Português.","C":"O servidor enviou o documento ao diretor.","D":"O juiz estava tranquilo.","E":"O processo prescreveu."}'::jsonb,
   'C', 'Enviou o documento (OD) ao diretor (OI).'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Na oração “A decisão agradou aos candidatos”, o verbo “agradar” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'B', 'No sentido de satisfazer, "agradar a": transitivo indireto.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “querer” é transitivo indireto.',
   '{"A":"O candidato quer uma vaga.","B":"A comissão quer o relatório.","C":"A família quer muito ao servidor.","D":"O servidor quer estudar.","E":"O juiz quer uma resposta."}'::jsonb,
   'C', 'No sentido de estimar, "querer a alguém": VTI.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa cuja análise está correta.',
   '{"A":"Em “O servidor dormiu tranquilamente”, tranquilamente é objeto direto.","B":"Em “O juiz proferiu a sentença”, proferiu é VTI.","C":"Em “O candidato está preparado”, está é verbo de ligação.","D":"Em “O funcionário precisa de apoio”, de apoio é adjunto adverbial.","E":"Em “Havia documentos na mesa”, havia é verbo pessoal."}'::jsonb,
   'C', 'A: adjunto adverbial de modo; B: VTD; D: objeto indireto; E: verbo impessoal.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “O processo prescreveu”, o verbo “prescreveu” é:',
   '{"A":"Transitivo direto","B":"Transitivo indireto","C":"Intransitivo","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'C', 'Tem sentido completo, sem objeto.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “O tribunal comunicou a convocação aos aprovados”, o verbo é:',
   '{"A":"Intransitivo","B":"Transitivo direto","C":"Transitivo indireto","D":"Transitivo direto e indireto","E":"De ligação"}'::jsonb,
   'D', 'OD: a convocação; OI: aos aprovados.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O servidor dormiu tranquilamente no alojamento”, as expressões “tranquilamente” e “no alojamento” são:',
   '{"A":"Objetos diretos","B":"Adjuntos adverbiais","C":"Predicativos","D":"Complementos nominais","E":"Objetos indiretos"}'::jsonb,
   'B', 'O verbo é intransitivo e vem com adjuntos adverbiais de modo e de lugar.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Em “Há dois anos não estudo”, o verbo “Há” é:',
   '{"A":"Verbo auxiliar","B":"Verbo impessoal indicando tempo decorrido","C":"Verbo de ligação","D":"Verbo pessoal com sujeito “dois anos”","E":"Verbo intransitivo pessoal"}'::jsonb,
   'B', '"Haver" indicando tempo decorrido é impessoal.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O candidato anda preocupado”, o verbo “anda” é:',
   '{"A":"Transitivo direto","B":"Intransitivo","C":"De ligação","D":"Transitivo indireto","E":"Transitivo direto e indireto"}'::jsonb,
   'C', 'Liga o sujeito ao predicativo "preocupado".'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Em “O funcionário anda pelo corredor”, o verbo “anda” é:',
   '{"A":"De ligação","B":"Intransitivo","C":"Transitivo direto","D":"Transitivo direto e indireto","E":"Transitivo indireto"}'::jsonb,
   'B', 'Indica deslocamento; "pelo corredor" é adjunto adverbial de lugar.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Em “O servidor parece cansado”, o verbo “parece” é:',
   '{"A":"Transitivo direto","B":"De ligação","C":"Intransitivo","D":"Transitivo direto e indireto","E":"Transitivo indireto"}'::jsonb,
   'B', 'Liga o sujeito ao predicativo "cansado".'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O juiz saiu satisfeito”, o predicado é:',
   '{"A":"Verbal","B":"Nominal","C":"Verbo-nominal","D":"Sem sujeito","E":"Inexistente"}'::jsonb,
   'C', 'Verbo significativo (saiu) + predicativo do sujeito (satisfeito).'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Em “O candidato pagou a taxa ao funcionário”, o verbo “pagou” é:',
   '{"A":"Intransitivo","B":"Transitivo direto","C":"Transitivo indireto","D":"Transitivo direto e indireto","E":"De ligação"}'::jsonb,
   'D', 'OD: a taxa; OI: ao funcionário.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “O juiz perdoou ao réu”, a expressão “ao réu” é:',
   '{"A":"Objeto direto","B":"Objeto indireto","C":"Adjunto adverbial","D":"Agente da passiva","E":"Predicativo"}'::jsonb,
   'B', 'Com pessoa, "perdoar" rege "a": objeto indireto.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “A comissão procedeu à análise dos documentos”, o verbo “procedeu” é:',
   '{"A":"Intransitivo","B":"Transitivo direto","C":"Transitivo indireto","D":"De ligação","E":"Transitivo direto e indireto"}'::jsonb,
   'C', 'No sentido de realizar, "proceder a": transitivo indireto.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Em “Choveu durante a madrugada”, o verbo “choveu” é:',
   '{"A":"Pessoal e transitivo direto","B":"Impessoal e intransitivo","C":"De ligação","D":"Transitivo indireto","E":"Transitivo direto e indireto"}'::jsonb,
   'B', 'Fenômeno da natureza em sentido próprio: impessoal e intransitivo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
