-- TJSP — Bloco I (Língua Portuguesa) — Módulo 12: semântica, significação das palavras, sinonímia, antonímia,
-- homônimos e parônimos, polissemia, ambiguidade, denotação/conotação e figuras de linguagem (aprofunda o Módulo 3).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 12 (Módulo 12).
delete from days where track = 'tjsp' and week = 101 and day_number = 12;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 12, 'Semântica: significação, sinonímia, antonímia, homônimos, parônimos, polissemia, ambiguidade e figuras de linguagem')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Semântica, sinonímia e antonímia', 25, $$SEMÂNTICA: O ESTUDO DO SIGNIFICADO
Semântica estuda o significado das palavras, expressões, frases e textos. Uma mesma palavra muda de sentido com o contexto. "O banco fica na esquina." (agência). "O banco aprovou o financiamento." (instituição financeira). "O banco da praça está quebrado." (assento). Não analise a palavra isoladamente: observe o contexto.
Como a banca cobra: "O sentido da expressão destacada no contexto é...", "A palavra pode ser substituída, sem prejuízo do sentido, por...", "A expressão apresenta sentido equivalente a...", "No contexto, a palavra foi empregada com o significado de...", "A substituição mantém a correção gramatical e o sentido original?". Uma palavra pode ser sinônima de outra em um contexto e não ser em outro.

SINONÍMIA
Relação de proximidade ou equivalência de significado. Alegre: feliz, contente. Triste: abatido, melancólico. Rápido: veloz, ligeiro. Iniciar: começar. Encerrar: finalizar, concluir. Auxiliar: ajudar. Importante: relevante. Adversidade: dificuldade. Evidente: claro, manifesto. Prudente: cauteloso.
Sinônimos perfeitos: significado praticamente idêntico em determinado uso (raros). Imperfeitos: sentidos próximos, mas com diferenças de intensidade, uso ou contexto. Casa, residência, moradia e lar se referem ao lugar onde alguém mora, mas não são intercambiáveis em qualquer frase: "A casa foi vendida." é neutra; "O lar foi vendido." tem conotação afetiva.
Substituição sem alteração de sentido: "A decisão foi considerada prudente pela administração." — "prudente" pode ser substituída por "cautelosa" (e não por imprudente, precipitada, irresponsável ou inadequada). Não basta que as palavras sejam parecidas: verifique se a substituição funciona naquela frase. Cuidado com a intensidade: preocupado, apreensivo e desesperado são próximas, mas não equivalem em intensidade; em questão de equivalência, isso pode ser decisivo.

ANTONÍMIA
Relação de oposição: claro/escuro, alegre/triste, fácil/difícil, presente/ausente, aceitar/recusar, amplo/restrito, provisório/permanente, prudente/imprudente, progredir/regredir, abundante/escasso. Oposição contextual: "A medida foi considerada adequada." — o antônimo direto é "inadequada"; "injusta" é avaliação negativa, mas não é o antônimo exato de "adequada". Procure a oposição exata do sentido empregado no texto.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Homônimos e parônimos', 25, $$HOMÔNIMOS
Palavras com semelhança de forma e significados diferentes: perfeitos, homófonos e homógrafos.
Homônimos perfeitos (mesma grafia e mesma pronúncia): "são" (verbo ser: "Eles são estudantes."; saudável: "Ele está são."; santo: "São Pedro."); "rio" (curso de água; verbo rir: "Eu rio muito.").
Homônimos homófonos (mesma pronúncia, grafia e significado diferentes): censo (recenseamento) × senso (juízo, percepção); sessão (período de uma atividade) × seção (divisão, departamento) × cessão (ato de ceder); concerto (apresentação musical) × conserto (reparação); acender (colocar em combustão, ligar) × ascender (subir); coser (costurar) × cozer (cozinhar). "A sessão do tribunal começou." "A seção de recursos foi reorganizada." "A cessão do espaço foi autorizada." (as três são muito confundidas).
Homônimos homógrafos (mesma grafia, pronúncia e significado diferentes): sede (sé-de, local de funcionamento: "A sede da empresa fica em São Paulo."; sê-de, vontade de beber: "Estou com sede."); acordo (ô, substantivo: "Assinaram o acordo."; ó, verbo: "Eu acordo cedo."); jogo (ô, substantivo; ó, verbo: "Eu jogo bola.").

PARÔNIMOS
Palavras parecidas na escrita ou na pronúncia, mas com significados diferentes; muito cobrados.
Absolver (perdoar, inocentar) × absorver (assimilar, incorporar). Acender (colocar fogo ou ligar) × ascender (subir). Aferir (medir, verificar) × auferir (obter, conseguir). Comprimento (extensão) × cumprimento (saudação ou execução de obrigação). Descrição (ato de descrever) × discrição (reserva, prudência). Eminente (ilustre, elevado) × iminente (prestes a acontecer). Inflação (aumento generalizado de preços) × infração (violação de uma regra). Mandado (ordem judicial) × mandato (poder ou período de exercício de cargo). Ratificar (confirmar) × retificar (corrigir). Tráfego (circulação, trânsito) × tráfico (comércio ilegal ou atividade de comércio, conforme o contexto). Vultoso (de grande volume ou valor) × vultuoso (relativo a inchaço ou vermelhidão facial).
Exemplos: "O diretor ratificou a decisão." (confirmou) × "O servidor retificou o documento." (corrigiu). "O juiz expediu um mandado." (ordem) × "O político iniciou seu mandato." (exercício do cargo). "O eminente jurista publicou um livro." (ilustre) × "O risco era iminente." (prestes a acontecer). "O comprimento da sala é de dez metros." × "O servidor recebeu um cumprimento cordial." × "O cumprimento da determinação é obrigatório."
Memorização: ratificar = confirmar; retificar = corrigir; mandado = ordem; mandato = exercício de cargo; eminente = ilustre; iminente = prestes a acontecer; descrição = descrever; discrição = reserva.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Polissemia, ambiguidade, denotação e conotação', 25, $$POLISSEMIA
Uma palavra com vários significados relacionados entre si. "Cabeça": do corpo humano, de uma equipe, de uma organização, de uma lista. "Linha": de costura, de ônibus, de raciocínio, telefônica, de texto. "O servidor perdeu a cabeça durante a discussão." — "perdeu a cabeça" significa perdeu o controle emocional (emprego figurado construído a partir do contexto).
Não confunda: polissemia (uma palavra, vários sentidos relacionados) × homonímia (palavras de mesma forma com significados distintos, sem relação semântica relevante). Na prática, a distinção pode exigir análise etimológica e contextual; para a prova, o mais importante é reconhecer a multiplicidade de sentidos.

AMBIGUIDADE
Ocorre quando uma palavra, expressão ou construção permite mais de uma interpretação; pode ser intencional (humor, publicidade, jogos de palavras) ou involuntária (prejudica a clareza).
Por pronome: "João encontrou Pedro quando ele saía do fórum." — quem saía? Reescritas: "Quando João saía do fórum, encontrou Pedro." ou "João encontrou Pedro, que estava saindo do fórum."
Por estrutura da frase: "O servidor observou o processo do juiz com atenção." — quem estava com atenção? Reescrita: "Com atenção, o servidor observou o processo pertencente ao juiz."
Por palavra com mais de um sentido: "O banco estava vazio." (assento desocupado ou agência sem pessoas); o contexto normalmente resolve.
Intencional: "O fotógrafo viu a modelo com uma lente especial." (quem estava com a lente?).
Na prova: quando a questão pedir reescrita que elimine a ambiguidade, escolha a construção com um único sentido.

DENOTAÇÃO E CONOTAÇÃO
Denotação: sentido literal, objetivo e direto. "O servidor abriu a porta da sala." "A criança machucou o braço." Conotação: sentido figurado ou associado. "O servidor abriu as portas para novas oportunidades." (possibilitou o acesso). "Aquele funcionário é o braço direito do diretor." (pessoa de confiança). Denotação × conotação: "O coração é um órgão do corpo." × "Ele tem um coração de pedra." "A criança quebrou o copo." × "O projeto quebrou barreiras." "A porta está aberta." × "A empresa abriu as portas para novos talentos." "O homem tem uma grande cabeça." × "Ele é uma cabeça brilhante." A banca pode perguntar se a expressão está em sentido próprio ou figurado: verifique se deve ser entendida literalmente ou se representa outra ideia.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Figuras de linguagem', 35, $$O QUE SÃO
Recursos expressivos que produzem efeitos de sentido, enfatizam ideias, criam imagens e tornam a comunicação mais expressiva.

METÁFORA E COMPARAÇÃO
Metáfora: comparação implícita, sem conectivo comparativo — "Aquele servidor é uma máquina de trabalhar." (trabalha muito, com grande produtividade). Outras: "A vida é uma estrada." "A educação é a chave do futuro." "Aquele homem é uma rocha." Comparação: aproximação explícita, com como, tal qual, assim como, semelhante a — "O servidor trabalha como uma máquina." Metáfora: "Ele é uma máquina." × comparação: "Ele trabalha como uma máquina."

METONÍMIA
Substituição de uma palavra por outra com relação de proximidade ou associação. Autor pela obra: "Estou lendo Machado de Assis." Marca pelo produto: "Comprei uma gilete." Parte pelo todo: "Havia muitas cabeças no auditório." Continente pelo conteúdo: "Bebi dois copos de água." Instituição pelos seus representantes: "O tribunal decidiu pela manutenção da medida." Dica: na metáfora, relação de semelhança; na metonímia, de proximidade ou associação.

PERSONIFICAÇÃO (PROSOPOPEIA)
Características, sentimentos ou ações humanas a seres inanimados, animais ou abstrações: "O vento sussurrava durante a noite." "A cidade acordou lentamente." "A justiça tarda, mas não falha."

HIPÉRBOLE, EUFEMISMO E IRONIA
Hipérbole: exagero intencional — "Estou morrendo de fome." "Esperei uma eternidade." "Já expliquei isso mil vezes." Eufemismo: expressão mais suave para algo desagradável — "Ele faleceu." (morreu), "A empresa realizou um desligamento." (demitiu). Ironia: sentido pretendido diferente, em geral contrário, do literal — "Que pontualidade! Você chegou apenas duas horas atrasado." "Que atendimento maravilhoso! Esperei três horas." Depende do contexto e da intenção.

ANTÍTESE, PARADOXO E GRADAÇÃO
Antítese: aproxima ideias opostas — amor e ódio, vida e morte, luz e escuridão: "Naquela decisão, havia esperança e medo." Paradoxo: contradição aparentemente impossível, mas expressiva — "O silêncio gritava." "Quanto mais aprendia, mais percebia que nada sabia." "Era um triste contentamento." Antítese apenas coloca ideias contrárias em relação ("Amor e ódio conviviam."); paradoxo cria combinação contraditória ("O silêncio era ensurdecedor."). Gradação: sequência crescente ou decrescente de intensidade — "incomodado, irritado, furioso e completamente indignado" (crescente); "Gritou, reclamou, resmungou e finalmente silenciou." (decrescente).

PLEONASMO
Repetição de uma ideia. Expressivo: "Vi com meus próprios olhos." Vicioso: subir para cima, descer para baixo, entrar para dentro, sair para fora, elo de ligação. Na linguagem formal, evite o vicioso.

ANÁFORA (FIGURA), ELIPSE E ZEUGMA
Anáfora como figura: repetição de palavra ou expressão no início de frases ou versos sucessivos — "É preciso estudar. É preciso persistir. É preciso acreditar." (na coesão, "anáfora" também designa a retomada de um elemento anterior; observe a que a banca se refere). Elipse: omissão de termo identificável pelo contexto — "Na sala, apenas silêncio." Zeugma: elipse de termo já mencionado — "João prefere Português; Maria, Matemática."

HIPÉRBATO
Inversão da ordem direta dos termos da oração, para destacar elementos: "Das minhas lembranças guardo a saudade." (ordem direta aproximada: "Guardo a saudade das minhas lembranças."). A inversão não deve mudar quem pratica e quem sofre a ação.

ONOMATOPEIA, ALITERAÇÃO E ASSONÂNCIA
Onomatopeia: representação de sons por palavras (tic-tac, boom, miau, toc-toc, cof-cof). Aliteração: repetição de sons consonantais — "O rato roeu a roupa do rei de Roma." Assonância: repetição de sons vocálicos — "A tarde clara e calma."

QUADRO-RESUMO
Metáfora: comparação implícita. Comparação: explícita. Metonímia: substituição por associação. Personificação: traço humano a não humano. Hipérbole: exagero. Eufemismo: suavização. Ironia: sentido contrário ao aparente. Antítese: opostos aproximados. Paradoxo: contradição expressiva. Gradação: intensidade progressiva. Pleonasmo: repetição de ideia. Anáfora (figura): repetição no início. Hipérbato: inversão da ordem. Onomatopeia: imitação de sons. Aliteração: repetição consonantal. Assonância: repetição vocálica.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Sentido no contexto e substituição de expressões', 15, $$O SENTIDO MUDA COM O CONTEXTO
"Grave": "O paciente apresenta um quadro grave." (sério); "A música apresenta uma nota grave." (baixa frequência); "O juiz fez uma advertência grave." (severa, importante).
Outras palavras: agudo (intenso, penetrante ou de alta frequência); corrente (comum, fluxo de água ou cadeia); direito (justo, correto ou área jurídica); leve (de pouco peso ou suave); frio (baixa temperatura ou ausência de emoção); forte (resistente, intenso ou influente); claro (iluminado, evidente ou compreensível); pesado (de grande peso ou difícil de suportar); rígido (pouco flexível, severo ou rigoroso); rico (com muitos recursos ou abundante em determinado elemento).
"O juiz apresentou uma fundamentação sólida." — "sólida" não significa feita de pedra: significa consistente, bem fundamentada.

COMO RESOLVER QUESTÕES DE SUBSTITUIÇÃO
Exemplo: "O servidor apresentou uma postura intransigente durante a negociação." — "intransigente" = irredutível (não flexível, tolerante, indiferente ou cordial). Passos: 1) leia a frase completa; 2) identifique o sentido da palavra no contexto; 3) substitua mentalmente; 4) verifique se o sentido foi preservado; 5) confira se a construção continua gramaticalmente adequada. Atenção à intensidade: preocupado, apreensivo e desesperado são próximas, mas não equivalentes.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Sinonímia, antonímia e parônimos', 8, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Polissemia, ambiguidade e sentidos', 8, $$Atenção ao contexto e ao sentido figurado.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Figuras de linguagem', 8, $$Identifique a figura predominante.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Figuras e sentido contextual', 8, $$Gradação, pleonasmo, substituição e comparação.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: homófonos, parônimos, zeugma, anáfora (figura), aliteração, onomatopeia, gradação, intensidade, polissemia, conotação e eufemismo.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'revisao', 'Memorização, plano de revisão, desempenho e próximo módulo', 8, $$O QUE MEMORIZAR
Sinonímia: sentidos semelhantes. Antonímia: sentidos opostos. Homonímia: mesma forma ou som, significados distintos. Paronímia: forma semelhante, significado diferente. Polissemia: uma palavra, vários sentidos relacionados. Ambiguidade: mais de uma interpretação. Denotação: literal. Conotação: figurado. Figuras: metáfora, comparação, metonímia, personificação, hipérbole, eufemismo, ironia, antítese, paradoxo, gradação, pleonasmo, anáfora, hipérbato, onomatopeia, aliteração, assonância.

REVISÃO EM CINCO DIAS
Dia 1: sinonímia, antonímia e substituição. Dia 2: homônimos e parônimos. Dia 3: polissemia, ambiguidade, denotação e conotação. Dia 4: figuras de linguagem. Dia 5: refazer as 20 questões e revisar os erros. Os erros entram automaticamente no caderno de erros do app.

DESEMPENHO (20 QUESTÕES)
18 a 20: excelente domínio inicial. 15 a 17: bom desempenho. 12 a 14: reforçar alguns conceitos. 8 a 11: revisar a teoria. 0 a 7: retomar os fundamentos.

OBSERVAÇÃO
Este módulo aprofunda o Módulo 3 (sentido próprio e figurado, sinônimos, parônimos). Se estiver sem tempo, concentre-se nas figuras de linguagem e nos parônimos novos (aferir/auferir, inflação/infração, coser/cozer).

PRÓXIMO MÓDULO
Módulo 13 — morfologia: classes de palavras. Os Módulos 4 e 5 já cobriram substantivo, adjetivo, artigo, numeral, pronome, verbo e advérbio; o que ainda falta é a preposição, a conjunção e a interjeição, além de uma revisão geral das dez classes com identificação no contexto.
Marque este bloco como concluído para fechar o Módulo 12.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “A administração adotou uma postura prudente diante da situação”, a palavra “prudente” pode ser substituída, sem alteração relevante de sentido, por:',
   '{"A":"Precipitada.","B":"Cautelosa.","C":"Irresponsável.","D":"Inadequada.","E":"Impulsiva."}'::jsonb,
   'B', '"Prudente" significa cauteloso, sensato. As demais têm sentido oposto ou diferente.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra está corretamente empregada.',
   '{"A":"O juiz expediu um mandato de prisão.","B":"O servidor precisou retificar o documento, pois havia um erro.","C":"O risco era eminente, pois poderia acontecer a qualquer momento.","D":"O político iniciou seu mandado parlamentar.","E":"A empresa realizou a discrição dos funcionários."}'::jsonb,
   'B', '"Retificar" = corrigir. Em A, o correto é "mandado"; em C, "iminente"; em D, "mandato"; em E, a ideia seria de desligamento, e não "discrição".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que as palavras são antônimas.',
   '{"A":"Prudente e cauteloso.","B":"Alegre e contente.","C":"Provisório e permanente.","D":"Rápido e veloz.","E":"Iniciar e começar."}'::jsonb,
   'C', '"Provisório" (temporário) opõe-se a "permanente". As demais são pares de sinônimos.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Na frase “O diretor ratificou a decisão anteriormente publicada”, o verbo “ratificou” significa:',
   '{"A":"Corrigiu.","B":"Cancelou.","C":"Confirmou.","D":"Questionou.","E":"Substituiu."}'::jsonb,
   'C', '"Ratificar" = confirmar; "retificar" = corrigir.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de homônimos está correto.',
   '{"A":"A seção de cinema começará às 20 horas.","B":"A sessão de documentos foi reorganizada.","C":"A cessão do imóvel foi autorizada pelo proprietário.","D":"O censo crítico é fundamental para a análise.","E":"O conserto musical foi realizado no teatro."}'::jsonb,
   'C', 'Cessão = ato de ceder. Em A, o correto é "sessão"; em B, "seção"; em D, "senso"; em E, "concerto".'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Na frase “O servidor é o braço direito do diretor”, a expressão “braço direito” significa que o servidor:',
   '{"A":"Possui uma lesão no braço.","B":"Trabalha exclusivamente com atividades físicas.","C":"É uma pessoa de confiança e importante para o diretor.","D":"Está subordinado a um médico.","E":"Não possui autonomia profissional."}'::jsonb,
   'C', 'Expressão figurada: pessoa de confiança e importante auxiliar.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta ambiguidade.',
   '{"A":"O servidor entregou o relatório ao diretor ontem.","B":"A equipe concluiu o trabalho dentro do prazo.","C":"João encontrou Pedro quando ele saía do prédio.","D":"O documento foi assinado pela autoridade competente.","E":"A reunião começou às nove horas."}'::jsonb,
   'C', 'O pronome "ele" pode se referir a João ou a Pedro.'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Na frase “Aquela notícia caiu como uma bomba”, a expressão “caiu como uma bomba” está empregada em sentido:',
   '{"A":"Denotativo.","B":"Conotativo.","C":"Técnico.","D":"Científico.","E":"Literal."}'::jsonb,
   'B', 'Sentido figurado: a notícia causou grande impacto ou surpresa.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'A palavra “banco” apresenta significados diferentes em “banco financeiro” e “banco da praça”. Esse fenômeno exemplifica:',
   '{"A":"Antonímia.","B":"Sinonímia.","C":"A multiplicidade de significados de uma mesma forma (polissemia ou homonímia, conforme a análise lexical).","D":"Eufemismo.","E":"Hipérbole."}'::jsonb,
   'C', 'A mesma forma assume sentidos diferentes conforme o contexto. Pela análise lexical, pode ser tratada como homonímia.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Assinale a alternativa que elimina a ambiguidade de “Mariana avisou Paula que sua inscrição havia sido cancelada”, considerando que a inscrição cancelada era a de Paula.',
   '{"A":"Mariana avisou Paula que a inscrição dela havia sido cancelada.","B":"Mariana avisou Paula que sua inscrição havia sido cancelada.","C":"Mariana avisou Paula sobre a inscrição cancelada.","D":"Mariana avisou Paula que a inscrição de Paula havia sido cancelada.","E":"Mariana avisou Paula sobre sua inscrição."}'::jsonb,
   'D', '"A inscrição de Paula" deixa claro de quem é a inscrição. "Dela" e "sua" mantêm a ambiguidade; C e E não resolvem a dúvida.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Na frase “A cidade acordou agitada naquela manhã”, ocorre:',
   '{"A":"Hipérbole.","B":"Personificação.","C":"Eufemismo.","D":"Metonímia.","E":"Paradoxo."}'::jsonb,
   'B', 'A cidade recebe uma ação humana (acordar): personificação.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Em “Esperei uma eternidade pelo atendimento”, ocorre:',
   '{"A":"Antítese.","B":"Comparação.","C":"Hipérbole.","D":"Metonímia.","E":"Eufemismo."}'::jsonb,
   'C', '"Uma eternidade" é exagero intencional: hipérbole.'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Na frase “O silêncio ensurdecedor tomou conta da sala”, ocorre:',
   '{"A":"Paradoxo.","B":"Onomatopeia.","C":"Pleonasmo.","D":"Comparação.","E":"Gradação."}'::jsonb,
   'A', 'Silêncio e ensurdecer são ideias aparentemente incompatíveis: paradoxo.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Na frase “Li Machado de Assis durante as férias”, ocorre:',
   '{"A":"Metáfora.","B":"Metonímia.","C":"Hipérbole.","D":"Antítese.","E":"Personificação."}'::jsonb,
   'B', 'O nome do autor designa sua obra: metonímia.'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta ironia.',
   '{"A":"O vento soprava suavemente.","B":"A vida é uma estrada.","C":"Que excelente organização! Ninguém consegue encontrar os documentos.","D":"O servidor trabalha como uma máquina.","E":"O prédio possui três andares."}'::jsonb,
   'C', 'O elogio aparente a uma situação negativa revela a crítica: ironia.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'A frase “Entre o amor e o ódio, escolheu o silêncio” apresenta como recurso expressivo predominante:',
   '{"A":"Antítese.","B":"Eufemismo.","C":"Onomatopeia.","D":"Hipérbole.","E":"Gradação."}'::jsonb,
   'A', '"Amor" e "ódio" são ideias opostas colocadas em relação: antítese.'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Em “Ele ficou preocupado, depois apreensivo, em seguida desesperado”, ocorre:',
   '{"A":"Metonímia.","B":"Gradação.","C":"Paradoxo.","D":"Pleonasmo.","E":"Comparação."}'::jsonb,
   'B', 'Sequência de intensidade crescente: gradação.'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre pleonasmo vicioso.',
   '{"A":"Vi com meus próprios olhos o acontecimento.","B":"O silêncio gritava naquela sala.","C":"O servidor precisou subir para cima para alcançar o objeto.","D":"A vida é uma longa caminhada.","E":"A cidade despertou lentamente."}'::jsonb,
   'C', '"Subir para cima" repete desnecessariamente a ideia: pleonasmo vicioso. A é pleonasmo expressivo.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Na frase “O funcionário apresentou uma justificativa consistente”, a palavra “consistente” pode ser substituída, sem alteração relevante de sentido, por:',
   '{"A":"Frágil.","B":"Incoerente.","C":"Sólida.","D":"Duvidosa.","E":"Superficial."}'::jsonb,
   'C', 'Justificativa consistente = bem fundamentada, sólida.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que há comparação explícita.',
   '{"A":"Aquele homem é uma fera.","B":"A educação é a chave do futuro.","C":"O servidor trabalha como uma máquina.","D":"O silêncio era ensurdecedor.","E":"A cidade acordou cedo."}'::jsonb,
   'C', '"Como uma máquina" estabelece comparação explícita. A e B são metáforas; D é paradoxo; E, personificação.'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de “coser” e “cozer” está correto.',
   '{"A":"A costureira precisa cozer o vestido.","B":"A costureira precisa coser o vestido.","C":"O cozinheiro vai coser o feijão.","D":"Vou cozer a barra da calça.","E":"Precisa-se de alguém para coser a sopa."}'::jsonb,
   'B', 'Coser = costurar; cozer = cozinhar.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Complete: “A empresa conseguiu ________ lucros expressivos no semestre.”',
   '{"A":"aferir","B":"auferir","C":"afirmar","D":"afixar","E":"aferrar"}'::jsonb,
   'B', 'Auferir = obter, conseguir. Aferir = medir, verificar.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Complete: “O motorista cometeu uma ________ de trânsito.”',
   '{"A":"inflação","B":"infração","C":"infiltração","D":"inflexão","E":"infusão"}'::jsonb,
   'B', 'Infração = violação de uma regra; inflação = aumento generalizado de preços.'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Em “João prefere Português; Maria, Matemática”, a omissão do verbo “prefere” na segunda oração caracteriza:',
   '{"A":"Zeugma (elipse de termo já mencionado).","B":"Pleonasmo.","C":"Antítese.","D":"Hipérbole.","E":"Onomatopeia."}'::jsonb,
   'A', 'O verbo já havia aparecido e é omitido: zeugma, um tipo de elipse.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Em “É preciso estudar. É preciso persistir. É preciso acreditar.”, a figura de linguagem predominante é:',
   '{"A":"Anáfora (repetição no início de frases sucessivas).","B":"Eufemismo.","C":"Paradoxo.","D":"Metonímia.","E":"Ironia."}'::jsonb,
   'A', 'A repetição de "É preciso" no início de cada frase caracteriza anáfora como figura.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Em “O rato roeu a roupa do rei de Roma”, ocorre predominantemente:',
   '{"A":"Aliteração.","B":"Assonância.","C":"Gradação.","D":"Antítese.","E":"Eufemismo."}'::jsonb,
   'A', 'Repetição do som consonantal /r/: aliteração.'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Nas histórias em quadrinhos, “Toc-toc” (batida na porta) é um exemplo de:',
   '{"A":"Onomatopeia.","B":"Metáfora.","C":"Pleonasmo.","D":"Eufemismo.","E":"Hipérbato."}'::jsonb,
   'A', 'Representa um som por meio de palavras: onomatopeia.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Em “Gritou, reclamou, resmungou e finalmente silenciou”, ocorre:',
   '{"A":"Gradação descendente.","B":"Gradação ascendente.","C":"Antítese.","D":"Paradoxo.","E":"Hipérbole."}'::jsonb,
   'A', 'A intensidade diminui ao longo da sequência: gradação descendente.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'Substituir “preocupado” por “desesperado” em “O servidor estava preocupado com o prazo”:',
   '{"A":"Mantém exatamente o sentido.","B":"Altera a intensidade e, portanto, o sentido.","C":"Troca o sentido pelo oposto.","D":"Elimina a ideia de prazo.","E":"Só é possível com ponto de exclamação."}'::jsonb,
   'B', 'As palavras são próximas, mas "desesperado" é muito mais intenso: a substituição altera o sentido.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Em “O juiz fez uma advertência grave”, a palavra “grave” significa:',
   '{"A":"De baixa frequência.","B":"Severa, importante.","C":"Leve.","D":"Engraçada.","E":"Casual."}'::jsonb,
   'B', '"Grave" tem sentidos diferentes conforme o contexto; ligada a "advertência", significa severa, importante.'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Em qual alternativa a palavra “porta” está em sentido conotativo?',
   '{"A":"O servidor abriu a porta da sala.","B":"A porta do arquivo estava emperrada.","C":"O curso abriu as portas do mercado de trabalho.","D":"Fechou a porta com cuidado.","E":"A porta do prédio é de vidro."}'::jsonb,
   'C', '"Abrir as portas do mercado de trabalho" é emprego figurado. Nas demais, "porta" é o objeto físico.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'Em “A empresa realizou um desligamento de funcionários”, a expressão destacada pode ser classificada como:',
   '{"A":"Eufemismo.","B":"Hipérbole.","C":"Antítese.","D":"Metáfora.","E":"Personificação."}'::jsonb,
   'A', '"Desligamento" suaviza a ideia de demissão: eufemismo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
