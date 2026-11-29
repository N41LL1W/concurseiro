-- TJSP — Bloco I (Língua Portuguesa) — Módulo 3: significação contextual, sinônimos, antônimos, sentido próprio e figurado.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 3 (Módulo 3).
delete from days where track = 'tjsp' and week = 101 and day_number = 3;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 3, 'Significação contextual, sinônimos, antônimos, denotação e conotação, figuras de linguagem, parônimos e vocabulário')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Significação contextual e sinônimos', 25, $$POR QUE ESTE MÓDULO IMPORTA
O assunto parece simples, mas é muito explorado: a banca pega uma palavra conhecida e a usa com um sentido diferente do habitual. O segredo é não descobrir o significado da palavra isoladamente — interprete-a dentro da frase e do contexto.

SIGNIFICAÇÃO CONTEXTUAL
É o significado que uma palavra ou expressão assume em determinado texto ou situação. Exemplo: "banco". "O cliente foi ao banco realizar um depósito." (instituição financeira). "O idoso sentou-se no banco da praça." (assento). "O banco de dados foi atualizado." (conjunto organizado de informações). A palavra é a mesma e o significado muda conforme o contexto: esse fenômeno é a polissemia.

COMO DESCOBRIR O SIGNIFICADO CONTEXTUAL
Passo 1: leia a frase completa — não analise só a palavra destacada. Passo 2: leia o parágrafo; o contexto maior pode esclarecer. Passo 3: identifique a função da palavra (ação, sentimento, característica, quantidade, comparação, avaliação, resultado). Passo 4: substitua mentalmente por um sinônimo. Passo 5: verifique se o sentido continua adequado — se a substituição altera a mensagem, o sinônimo não serve naquele contexto.
Exemplo: "O servidor apresentou uma postura rígida diante do descumprimento das normas." "Rígida" significa firme: não indica dureza física, mas firmeza de comportamento.

SINÔNIMOS
Palavras com significados iguais ou semelhantes: alegre — feliz; triste — melancólico; rápido — veloz; iniciar — começar; encerrar — finalizar; auxílio — ajuda; importante — relevante; adversidade — dificuldade; prudente — cauteloso; evidente — claro; amplo — extenso; reduzir — diminuir; ampliar — aumentar; necessário — indispensável.
Observação importante: sinônimos não são necessariamente intercambiáveis em todos os contextos.

SINONÍMIA CONTEXTUAL
Duas palavras podem ser sinônimas em determinado contexto, mas não em todos. "O servidor apresentou uma postura firme." → "postura decidida" (sentido próximo). Mas "A parede é firme." → "A parede é decidida." não faz sentido. O sinônimo deve ser analisado no contexto.
Exemplos de substituição: "A medida foi adequada ao problema apresentado." (apropriada, conveniente, compatível). "O resultado foi expressivo." (significativo, relevante, considerável). "O funcionário foi diligente na execução das tarefas." (cuidadoso, zeloso, atencioso). "A decisão foi controversa." (polêmica; "questionável", dependendo do contexto — nem sempre equivalentes).

SINÔNIMOS E INTENSIDADE
Palavras próximas podem ter intensidades diferentes: incômodo (leve desconforto), problema (dificuldade), grave (importante ou sério), crítico (muito grave ou decisivo), desastroso (extremamente negativo). "O problema foi grave" não significa necessariamente "o problema foi desastroso": a substituição pode aumentar a intensidade e alterar o sentido.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Vocabulário jurídico, antônimos e cuidados na substituição', 25, $$SINÔNIMOS EM TEXTOS JURÍDICOS E ADMINISTRATIVOS
Outrossim: além disso. Todavia: contudo. Destarte: dessa forma. Conquanto: embora. Precedente: decisão ou situação anterior relevante. Pleitear: solicitar, requerer. Indeferir: negar um pedido. Deferir: conceder, aceitar um pedido. Revogar: retirar a validade de um ato, nos termos aplicáveis. Ratificar: confirmar. Retificar: corrigir. Aludir: fazer referência. Dirimir: resolver. Obstar: impedir. Subsidiar: fornecer apoio ou elementos. Mormente: principalmente. Celeridade: rapidez. Inerente: próprio de algo. Prescindir: dispensar. Imprescindível: indispensável. Aferir: verificar, avaliar. Protelar: adiar. Consoante: conforme. Incumbência: responsabilidade, tarefa. Trâmite: procedimento, andamento.
Atenção especial: deferir ≠ diferir (deferir: conceder, aceitar; diferir: adiar ou distinguir, conforme o contexto). Ratificar ≠ retificar (ratificar: confirmar; retificar: corrigir).

ANTÔNIMOS
Palavras com significados opostos ou contrastantes: alto — baixo; grande — pequeno; rápido — lento; claro — escuro; amplo — restrito; fácil — difícil; favorável — desfavorável; positivo — negativo; abundante — escasso; provisório — definitivo; público — privado; efetivo — ineficaz; presente — ausente; permitido — proibido; justo — injusto; permanente — temporário; consciente — inconsciente; prudente — imprudente.
Antônimos contextuais: "A decisão foi favorável ao requerente." → desfavorável. "O atendimento foi eficiente." → ineficiente. "A informação era precisa." → imprecisa. "O procedimento foi autorizado." → proibido.

ANTÔNIMOS POR PREFIXAÇÃO
Prefixo in-: correto — incorreto; adequado — inadequado; eficiente — ineficiente; regular — irregular; responsável — irresponsável. Prefixo des-: organizado — desorganizado; favorável — desfavorável; conhecido — desconhecido; leal — desleal. Prefixo im-: possível — impossível; prudente — imprudente; paciente — impaciente. Prefixo i-: legal — ilegal; lógico — ilógico; legítimo — ilegítimo. Prefixo anti-: antidemocrático, antissocial, anti-inflamatório (com hífen, conforme a regra ortográfica).
Atenção: nem toda palavra formada por prefixo é um antônimo perfeito. "Desfazer" não é simplesmente antônimo de "fazer" em todos os contextos — analise pelo sentido.

CUIDADOS NA SUBSTITUIÇÃO DE PALAVRAS
Nem toda palavra semelhante pode substituir outra: a banca pode oferecer uma que parece sinônimo, mas altera intensidade, formalidade, sentido, valor emocional, relação lógica ou precisão. "O servidor estava preocupado." → "desesperado" não preserva (intensidade muito maior). "A medida foi adequada." → "perfeita" é muito mais forte. "O resultado foi significativo." → "extraordinário" pode exagerar o sentido.

NEGAÇÃO E OPOSIÇÃO DE SENTIDO
"O servidor não foi eficiente" significa que não apresentou eficiência — mas não necessariamente que foi "incompetente", que é mais forte e traz outra avaliação. "A decisão não foi favorável" não significa necessariamente "A decisão foi injusta". A negativa de uma característica não implica automaticamente seu antônimo.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Denotação, conotação e figuras de linguagem', 30, $$SENTIDO PRÓPRIO OU DENOTATIVO
Denotação: uso da palavra em seu sentido literal, mais direto. "O servidor abriu a porta." ("porta" é estrutura física). "A água estava fria." (temperatura). "O documento foi colocado sobre a mesa."

SENTIDO FIGURADO OU CONOTATIVO
Conotação: a palavra é usada em sentido figurado, simbólico ou expressivo. "A notícia caiu como uma bomba." (causou grande impacto). "Ele tem um coração de pedra." (é insensível). "O servidor carregava o peso da responsabilidade." (o peso não é físico: metáfora para a responsabilidade).
Denotação: sentido literal, mais objetivo, significado direto — "A porta está aberta". Conotação: sentido figurado, mais expressivo, significado simbólico — "As portas do futuro estão abertas".
Exemplo: "O funcionário cortou o papel." (literal: separou o papel com um instrumento) × "O funcionário cortou gastos." (figurado: reduziu despesas). "Cortar" apresenta significados diferentes.

FIGURAS DE LINGUAGEM (ÚTEIS PARA SENTIDO PRÓPRIO E FIGURADO)
Metáfora: comparação implícita, sem necessariamente usar "como". "Aquele servidor é uma máquina." (trabalha muito ou com grande eficiência). "A Justiça é uma balança." (equilíbrio, imparcialidade). "A esperança é uma luz." Como identificar: a palavra está fora do significado literal, estabelecendo uma associação.
Comparação: relação explícita de semelhança, com como, tal qual, assim como, semelhante a. "O servidor trabalha como uma máquina." "A decisão foi clara como a luz do dia." Metáfora: "O servidor é uma máquina." Comparação: "O servidor trabalha como uma máquina."
Metonímia: substituição de uma palavra por outra de proximidade. "Li Machado de Assis." (o autor no lugar da obra). "O tribunal decidiu." (o órgão ou seus integrantes). "O brasileiro precisa de oportunidades." (os cidadãos em geral). Tipos comuns: autor pela obra, marca pelo produto, parte pelo todo, instrumento pela pessoa que o utiliza, lugar pela instituição.
Personificação (prosopopeia): atribui características humanas a seres, objetos ou ideias. "O sistema reclamou da falta de memória." "A cidade acordou movimentada." "O relógio corria contra o servidor."
Hipérbole: exagero expressivo. "Esperei uma eternidade." "Estou morrendo de fome." "A fila tinha um milhão de pessoas."
Eufemismo: suaviza uma expressão desagradável, dura ou direta. "Ele partiu desta para melhor." (morreu). "O servidor foi desligado da instituição." (pode suavizar a ideia de demissão).
Ironia: expressão que pode transmitir sentido contrário ao literal, com intenção crítica, humorística ou sarcástica. "Que ótimo! O sistema caiu novamente." (o contexto é negativo).
Antítese: ideias opostas. "O servidor enfrentava dias de trabalho e noites de descanso." "A decisão trouxe esperança e preocupação."
Paradoxo: ideia aparentemente contraditória, mas expressiva. "O silêncio gritava na sala." "Quanto mais sabia, mais percebia sua ignorância." "Era uma presença ausente." Antítese aproxima ideias opostas ("Amor e ódio conviviam"); paradoxo apresenta combinação aparentemente contraditória ("O silêncio gritava").
Sinestesia: combina sensações de sentidos diferentes. "Voz doce" (audição e paladar). "Cor quente" (visão e sensação térmica). "Perfume suave" (olfato e uma característica associada ao tato).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Polissemia, homônimos e parônimos', 30, $$POLISSEMIA
Uma mesma palavra com vários significados relacionados, determinados pelo contexto. Cabeça: do corpo, de uma equipe, de uma página, de uma fila. Pé: do corpo, da mesa, da montanha, de página. Linha: de costura, telefônica, de ônibus, de raciocínio. Ponto: de ônibus, final, de vista, de encontro.
Como a banca cobra: apresenta uma palavra e pergunta se tem o mesmo significado em duas frases. "O servidor perdeu o prazo." × "O atleta perdeu a partida." — "perdeu" não tem exatamente o mesmo sentido nas duas.

HOMÔNIMOS
Palavras com identidade de som e/ou grafia, mas significados diferentes: homônimos perfeitos, homófonos e homógrafos.
Homônimos perfeitos (mesma grafia e mesma pronúncia): banco (instituição financeira; assento); manga (fruta; parte da roupa); rio (curso de água; verbo rir: "eu rio").
Homófonos (mesma pronúncia, grafia diferente): censo (levantamento populacional) × senso (juízo, discernimento); concerto (apresentação musical) × conserto (reparação); acender (produzir luz) × ascender (subir); sessão (reunião ou período) × seção (divisão) × cessão (ato de ceder); cinto (acessório) × sinto (verbo sentir); caçar (perseguir animais) × cassar (anular, retirar direitos ou licença). "O juiz determinou a cassação da licença." "O caçador saiu para caçar."
Homógrafos (mesma grafia; pronúncia ou significado diferente): colher (substantivo: utensílio; verbo: colher frutos); sede (local de funcionamento; sensação de necessidade de beber água); gosto (substantivo: preferência; verbo: gostar). Dependendo do caso, a pronúncia também muda.

PARÔNIMOS
Palavras parecidas na escrita e/ou na pronúncia, mas com significados diferentes — assunto muito importante para concursos.
Absolver (perdoar, inocentar) × absorver (assimilar, incorporar). Acender (colocar fogo, produzir luz) × ascender (subir). Acento (sinal gráfico) × assento (lugar para sentar). Censo (recenseamento) × senso (juízo). Comprimento (extensão) × cumprimento (saudação ou execução). Descrição (ato de descrever) × discrição (reserva, prudência). Eminente (elevado, importante) × iminente (prestes a acontecer). Infligir (aplicar uma pena) × infringir (violar uma regra). Mandado (ordem judicial) × mandato (poder ou período de representação). Ratificar (confirmar) × retificar (corrigir). Tráfego (circulação) × tráfico (comércio ilícito). Vultoso (de grande valor) × vultuoso (termo médico: inchado, congestionado).

PARÔNIMOS QUE MERECEM ATENÇÃO ESPECIAL
Ratificar × retificar: "O servidor ratificou a informação." (confirmou) / "O servidor retificou a informação." (corrigiu). Deferir × diferir: "O juiz deferiu o pedido." (concedeu) / "A reunião foi diferida." (foi adiada). Infligir × infringir: "O juiz infligiu uma pena." (aplicou) / "O cidadão infringiu a norma." (violou). Eminente × iminente: "O eminente jurista." (importante, destacado) / "O perigo iminente." (prestes a acontecer). Descrição × discrição: "A descrição do local foi detalhada." / "O servidor agiu com discrição." (reserva, prudência).$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Expressões idiomáticas e mudança de sentido por contexto', 20, $$EXPRESSÕES IDIOMÁTICAS
O significado não deve ser interpretado literalmente: o conjunto de palavras tem sentido próprio.
Dar uma mão: ajudar. Colocar a mão na massa: trabalhar, agir. Pôr os pés pelas mãos: confundir-se, cometer erros. Ficar de braços cruzados: não agir. Fazer vista grossa: ignorar deliberadamente. Dar o braço a torcer: reconhecer que estava errado. Bater o martelo: decidir definitivamente. Tirar de letra: realizar com facilidade. Estar com a corda no pescoço: estar em situação difícil. Jogar a toalha: desistir. Quebrar o galho: resolver provisoriamente. Dar com a língua nos dentes: revelar segredo. Enfiar o pé na jaca: cometer exagero. Pagar o pato: sofrer consequência de algo. Ficar em cima do muro: não tomar posição. A céu aberto: em local aberto. A passos largos: rapidamente. De mãos atadas: sem possibilidade de agir. Em pé de igualdade: em condições iguais. Na ponta da língua: saber, mas ter dificuldade momentânea de lembrar.
Exemplo de questão: "Diante da situação, o servidor não poderia ficar de braços cruzados." A expressão significa que ele não poderia permanecer sem agir.

UMA MESMA PALAVRA MUDA DE SENTIDO
Frio — físico: "O ambiente estava frio." (temperatura baixa); emocional: "Ele recebeu a notícia com frieza." (falta de emoção, indiferença); figurado: "A investigação esfriou." (perdeu intensidade ou andamento).
Pesado — literal: "A caixa estava pesada." (grande peso físico); figurado: "O clima da reunião estava pesado." (ambiente tenso); "O texto apresenta uma linguagem pesada." (agressiva, difícil ou desagradável, conforme o contexto).
Claro — literal: "O quarto estava claro." (iluminado); figurado: "A explicação ficou clara." (compreensível); "É claro que a medida precisa ser revisada." (evidência ou certeza).
Duro — literal: "O material é duro." (resistente); figurado: "Ele foi duro com o funcionário." (severo); "A situação está dura." (difícil).
Abrir — literal: abrir a porta; figurado: "abrir espaço para novas ideias" (criar oportunidade); "abrir mão de um direito" (renunciar); "abrir o jogo" (revelar informações).$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Vocabulário que a banca explora e vocabulário jurídico para memorizar', 25, $$VOCABULÁRIO IMPORTANTE (A–E)
Alheio: que não pertence a alguém; indiferente. Amainar: diminuir, suavizar. Aprazível: agradável. Árduo: difícil. Assaz: bastante. Banal: comum, sem importância. Conciso: breve, resumido. Contundente: forte, categórico. Corroborar: confirmar. Cético: que duvida. Disperso: espalhado. Destoar: diferenciar, não combinar. Efêmero: passageiro. Elucidar: esclarecer. Empecilho: obstáculo. Eximir: liberar de obrigação. Exortar: incentivar, aconselhar.

VOCABULÁRIO IMPORTANTE (F–Z)
Fomentar: estimular. Frívolo: superficial. Gradual: progressivo. Idôneo: confiável, adequado. Inócuo: sem efeito ou dano. Lúcido: claro, consciente. Minguar: diminuir. Obstinado: persistente. Peculiar: particular, característico. Perene: duradouro. Premente: urgente. Proeminente: destacado. Recíproco: mútuo. Resignado: conformado. Reticente: hesitante, reservado. Sucinto: breve. Tenaz: persistente. Trivial: comum. Verossímil: que parece verdadeiro. Vigoroso: forte. Zeloso: cuidadoso.
Particularmente importantes: corroborar (confirmar), elucidar (esclarecer), inócuo (sem efeito relevante ou que não causa dano, conforme o contexto), premente (urgente), peculiar (próprio, particular), efêmero (passageiro), tenaz (persistente), idôneo (confiável, apto), eximir (liberar de uma obrigação), fomentar (estimular).

VOCABULÁRIO JURÍDICO PARA MEMORIZAR (A–D)
Acatar: aceitar, cumprir. Admoestar: advertir. Aludir: fazer referência. Anuir: concordar. Arrazoar: apresentar argumentos. Coadunar: combinar, estar de acordo. Conjectura: hipótese, suposição. Contenda: disputa. Corroborar: confirmar. Deliberar: decidir após análise. Dirimir: resolver. Dissenso: discordância.

VOCABULÁRIO JURÍDICO PARA MEMORIZAR (E–P)
Empecilho: obstáculo. Exequível: que pode ser executado. Eximir: liberar de obrigação. Impugnar: contestar. Inerente: próprio de algo. Inócuo: sem efeito relevante. Insurgir-se: revoltar-se, opor-se. Mormente: principalmente. Obstar: impedir. Outrossim: além disso. Peculiar: particular. Peremptório: definitivo, categórico. Pleitear: requerer. Preconizar: defender, recomendar. Premente: urgente. Procrastinar: adiar. Prolixo: excessivamente extenso. Protelar: adiar.

VOCABULÁRIO JURÍDICO PARA MEMORIZAR (R–V)
Rechaçar: rejeitar. Rescindir: encerrar contrato. Respaldo: apoio. Salutar: benéfico. Sucinto: breve. Subjacente: que está por baixo, implícito. Suprimir: eliminar. Tácito: não expresso, implícito. Tenaz: persistente. Trivial: comum. Vedar: proibir. Vultoso: de grande valor.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Significação contextual e sinonímia', 10,
    $$Cada questão traz a frase no enunciado. Substitua mentalmente e confira se o sentido se mantém.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Denotação, conotação e figuras de linguagem', 10,
    $$Identifique o sentido (literal ou figurado) e a figura de linguagem predominante.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Polissemia, homônimos e parônimos', 10,
    $$Atenção aos pares de parônimos: ratificar/retificar, deferir/diferir, eminente/iminente, infligir/infringir, descrição/discrição, censo/senso.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Simulado do módulo — Questões 31 a 40', 12,
    $$Dez questões no estilo de prova, misturando vocabulário, reescrita e sentido figurado.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'revisao', 'Resumo, revisão inteligente e checklist do Módulo 3', 8, $$RESUMO DE MEMORIZAÇÃO
Sinonímia: significados iguais ou semelhantes. Antonímia: significados opostos. Denotação: sentido literal. Conotação: sentido figurado. Polissemia: uma palavra com vários sentidos relacionados. Homônimos: palavras iguais na grafia ou pronúncia, com significados diferentes. Parônimos: palavras parecidas, com significados diferentes. Metáfora: associação figurada sem comparação explícita. Comparação: aproximação explícita, geralmente com "como". Metonímia: substituição por relação de proximidade. Hipérbole: exagero. Ironia: sentido crítico ou contrário ao literal. Personificação: característica humana atribuída a seres ou coisas. Eufemismo: suavização de uma expressão. Antítese: oposição de ideias. Paradoxo: contradição aparente. Sinestesia: mistura de sensações.

REVISÃO INTELIGENTE
24 horas: releia sinônimos, antônimos, denotação e conotação, metáfora, polissemia e parônimos; responda sem olhar: diferença entre ratificar e retificar, deferir e diferir, iminente e eminente, infligir e infringir, sentido literal e figurado. 3 dias: refaça as questões que errou. 7 dias: 15 questões de vocabulário e interpretação contextual. 15 dias: revise parônimos e figuras de linguagem. 30 dias: simulado misturando os Módulos 1, 2 e 3. Os erros entram automaticamente no caderno do app.

CHECKLIST DE DOMÍNIO
Descubro o significado de uma palavra pelo contexto. Sei que sinônimos nem sempre são intercambiáveis. Identifico antônimos contextuais. Diferencio denotação e conotação. Identifico metáfora, comparação, metonímia, hipérbole, ironia, personificação, eufemismo, antítese, paradoxo e sinestesia. Compreendo polissemia e diferencio homônimos e parônimos. Diferencio ratificar/retificar, deferir/diferir, iminente/eminente e infligir/infringir. Compreendo expressões idiomáticas. Substituo palavras sem alterar o sentido e percebo alterações de intensidade e significado.
Objetivo: identificar o significado contextual de palavras desconhecidas, resolver substituições, perceber quando o sentido foi alterado, diferenciar literal e figurado, reconhecer figuras básicas e não confundir parônimos comuns.

PRÓXIMO MÓDULO
Módulo 4 — classes de palavras, parte 1: substantivos, adjetivos, artigos, numerais e pronomes (classificações, flexões, emprego e efeitos de sentido), com atenção especial aos pronomes, muito cobrados em interpretação, coesão, reescrita e gramática.
Marque este bloco como concluído para fechar o Módulo 3.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Leia: “A medida adotada mostrou-se adequada para solucionar o problema.” A palavra “adequada” pode ser substituída, sem alteração essencial do sentido, por:',
   '{"A":"Inadequada.","B":"Apropriada.","C":"Insuficiente.","D":"Incompatível.","E":"Desnecessária."}'::jsonb,
   'B', 'Adequada = apropriada.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Leia: “O servidor apresentou uma postura diligente na realização de suas atividades.” A palavra “diligente” significa:',
   '{"A":"Descuidado.","B":"Indiferente.","C":"Cuidadoso e dedicado.","D":"Desorganizado.","E":"Lento e desatento."}'::jsonb,
   'C', 'Diligente = cuidadoso, dedicado, zeloso.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Leia: “A decisão foi controversa e gerou debates entre os especialistas.” A palavra “controversa” significa:',
   '{"A":"Unânime.","B":"Incontestável.","C":"Polêmica.","D":"Desconhecida.","E":"Irrelevante."}'::jsonb,
   'C', 'Controversa = polêmica, que gera debate.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Leia: “A administração decidiu ampliar o atendimento ao público.” A palavra “ampliar” pode ser substituída por:',
   '{"A":"Reduzir.","B":"Diminuir.","C":"Restringir.","D":"Expandir.","E":"Encerrar."}'::jsonb,
   'D', 'Ampliar = expandir.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Leia: “O servidor agiu com prudência diante da situação.” A palavra “prudência” significa:',
   '{"A":"Impulsividade.","B":"Cautela.","C":"Desatenção.","D":"Indiferença.","E":"Arrogância."}'::jsonb,
   'B', 'Prudência = cautela.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Leia: “A informação apresentada era precisa.” O antônimo de “precisa”, nesse contexto, é:',
   '{"A":"Correta.","B":"Exata.","C":"Clara.","D":"Imprecisa.","E":"Detalhada."}'::jsonb,
   'D', 'Precisa = exata; seu antônimo contextual é imprecisa.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Leia: “O resultado foi expressivo.” A palavra “expressivo” pode ser substituída, nesse contexto, por:',
   '{"A":"Insignificante.","B":"Irrelevante.","C":"Significativo.","D":"Inexistente.","E":"Desprezível."}'::jsonb,
   'C', 'Expressivo = significativo, relevante.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Leia: “O servidor foi reticente ao responder às perguntas.” A palavra “reticente” significa:',
   '{"A":"Entusiasmado.","B":"Reservado ou hesitante.","C":"Agressivo.","D":"Objetivo.","E":"Convicto."}'::jsonb,
   'B', 'Reticente = reservado, hesitante, pouco disposto a se manifestar.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Leia: “A mudança foi gradual.” A palavra “gradual” significa:',
   '{"A":"Repentina.","B":"Instantânea.","C":"Progressiva.","D":"Definitiva.","E":"Irregular."}'::jsonb,
   'C', 'Gradual = progressivo.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Leia: “O prazo para apresentação dos documentos era premente.” A palavra “premente” significa:',
   '{"A":"Desnecessário.","B":"Urgente.","C":"Distante.","D":"Opcional.","E":"Provisório."}'::jsonb,
   'B', 'Premente = urgente.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra está empregada em sentido figurado.',
   '{"A":"O funcionário abriu a janela.","B":"A mesa estava danificada.","C":"O servidor carregava o peso da responsabilidade.","D":"O documento estava sobre a mesa.","E":"A porta foi fechada."}'::jsonb,
   'C', '"Peso da responsabilidade" está em sentido figurado (metáfora); nas demais, as palavras têm sentido literal.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'A expressão “O sistema está engatinhando” significa:',
   '{"A":"Que o sistema possui pernas.","B":"Que o sistema está caminhando fisicamente.","C":"Que o sistema está em fase inicial de desenvolvimento ou funcionamento.","D":"Que o sistema foi encerrado.","E":"Que o sistema está completamente desenvolvido."}'::jsonb,
   'C', '"Engatinhando" indica fase inicial de desenvolvimento.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Leia: “A notícia caiu como uma bomba entre os servidores.” A expressão destacada apresenta:',
   '{"A":"Sentido literal.","B":"Metáfora ou comparação figurada, indicando grande impacto.","C":"Descrição objetiva de um acidente.","D":"Eufemismo.","E":"Antônimo."}'::jsonb,
   'B', 'A notícia causou grande impacto: sentido figurado, por meio de uma comparação.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta metáfora.',
   '{"A":"O servidor trabalha como uma máquina.","B":"O servidor é uma máquina.","C":"O servidor trabalha rapidamente.","D":"O servidor utiliza uma máquina.","E":"O servidor comprou uma máquina."}'::jsonb,
   'B', '"O servidor é uma máquina" é metáfora (sem "como"). A é comparação explícita.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta hipérbole.',
   '{"A":"O funcionário chegou cedo.","B":"A reunião começou às 9h.","C":"Esperei uma eternidade pelo atendimento.","D":"O documento foi entregue.","E":"O servidor consultou o sistema."}'::jsonb,
   'C', '"Uma eternidade" é exagero expressivo: hipérbole.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Leia: “A cidade acordou agitada.” A figura de linguagem predominante é:',
   '{"A":"Metonímia.","B":"Antítese.","C":"Personificação.","D":"Eufemismo.","E":"Comparação."}'::jsonb,
   'C', 'Atribui à cidade a ação humana de acordar: personificação.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Leia: “O silêncio gritava naquele ambiente.” A figura de linguagem é:',
   '{"A":"Comparação.","B":"Paradoxo.","C":"Metonímia.","D":"Eufemismo.","E":"Hipérbole."}'::jsonb,
   'B', '"Silêncio gritava" apresenta contradição aparente: paradoxo.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Leia: “O magistrado leu Machado de Assis durante o intervalo.” A expressão “Machado de Assis” representa:',
   '{"A":"O autor no lugar da obra.","B":"A obra no lugar do autor.","C":"Uma comparação.","D":"Um exagero.","E":"Uma personificação."}'::jsonb,
   'A', 'Metonímia: o autor foi usado no lugar da obra.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Leia: “A voz doce da criança encantou os presentes.” A figura de linguagem predominante é:',
   '{"A":"Hipérbole.","B":"Antítese.","C":"Sinestesia.","D":"Metonímia.","E":"Paradoxo."}'::jsonb,
   'C', 'Combina audição ("voz") com paladar ("doce"): sinestesia.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Leia: “O servidor finalmente deu o braço a torcer.” A expressão significa:',
   '{"A":"Sofreu uma lesão.","B":"Reconheceu que estava errado ou cedeu.","C":"Desistiu de trabalhar.","D":"Agrediu outra pessoa.","E":"Perdeu um documento."}'::jsonb,
   'B', '"Dar o braço a torcer" = reconhecer que estava errado, ceder.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “banco” apresenta sentido diferente das demais.',
   '{"A":"O cliente realizou um depósito no banco.","B":"O banco concedeu um empréstimo.","C":"O funcionário trabalha em um banco.","D":"O idoso sentou-se no banco da praça.","E":"O banco disponibilizou um aplicativo."}'::jsonb,
   'D', 'Em D, "banco" é assento; nas demais, é a instituição financeira.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que “senso” está empregado corretamente.',
   '{"A":"O recenseamento foi realizado pelo senso nacional.","B":"O servidor demonstrou bom senso ao tomar a decisão.","C":"O censo de responsabilidade foi importante.","D":"O cidadão perdeu o senso populacional.","E":"O senso foi utilizado para contar os habitantes."}'::jsonb,
   'B', 'Senso = juízo, discernimento ("bom senso"). Recenseamento e contagem de habitantes pedem "censo".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que “ratificar” foi empregado corretamente.',
   '{"A":"O funcionário ratificou o erro do documento, corrigindo-o.","B":"O servidor ratificou a decisão anteriormente tomada, confirmando-a.","C":"O tribunal ratificou o documento, alterando todos os seus dados.","D":"O funcionário ratificou a informação, apagando-a.","E":"O servidor ratificou o procedimento, cancelando-o."}'::jsonb,
   'B', 'Ratificar = confirmar.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que “retificar” foi empregado corretamente.',
   '{"A":"O juiz retificou a decisão, confirmando que estava correta sem nenhuma alteração.","B":"O servidor retificou os dados incorretos do cadastro.","C":"O funcionário retificou o pedido, concedendo-o.","D":"O tribunal retificou o prazo, mantendo a informação incorreta.","E":"O servidor retificou a decisão, tornando-a definitiva sem correção."}'::jsonb,
   'B', 'Retificar = corrigir.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que “iminente” está empregado corretamente.',
   '{"A":"O jurista eminente estava prestes a iniciar a palestra.","B":"O perigo era eminente, pois estava prestes a acontecer.","C":"O perigo era iminente, pois estava prestes a acontecer.","D":"A ameaça era eminente, porque não existia.","E":"A situação iminente era importante, mas já havia terminado."}'::jsonb,
   'C', 'Iminente = prestes a acontecer. Em B, o correto para "prestes a acontecer" seria "iminente"; "eminente" significa elevado, importante.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que “infligir” está empregado corretamente.',
   '{"A":"O cidadão infligiu a norma ao descumpri-la.","B":"O servidor infligiu uma penalidade ao infrator.","C":"O funcionário infligiu o regulamento, desobedecendo-o.","D":"O cidadão infligiu a lei, violando-a.","E":"O servidor infligiu o documento, corrigindo-o."}'::jsonb,
   'B', 'Infligir = aplicar uma penalidade. Violar uma norma é "infringir".'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que “deferir” está empregado corretamente.',
   '{"A":"O juiz deferiu o pedido, concedendo a solicitação.","B":"O juiz deferiu o prazo, adiando a audiência.","C":"O servidor deferiu o documento, corrigindo seus erros.","D":"O tribunal deferiu a decisão, anulando-a.","E":"O funcionário deferiu o processo, encerrando-o por erro."}'::jsonb,
   'A', 'Deferir = conceder ou aceitar um pedido. Adiar é "diferir".'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa em que “discrição” está empregado corretamente.',
   '{"A":"O servidor apresentou uma descrição cuidadosa de sua conduta reservada.","B":"O servidor agiu com discrição, evitando chamar atenção.","C":"A discrição do local foi apresentada em detalhes.","D":"O funcionário fez uma discrição completa do procedimento.","E":"A discrição descreveu o ambiente."}'::jsonb,
   'B', 'Discrição = reserva, prudência. Descrever características é "descrição".'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Leia: “O candidato deverá cumprir o prazo estabelecido.” A palavra “cumprir” pode ser substituída, nesse contexto, por:',
   '{"A":"Descumprir.","B":"Ignorar.","C":"Observar.","D":"Abandonar.","E":"Protelar."}'::jsonb,
   'C', 'Cumprir = observar, respeitar, executar.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Leia: “A medida foi inócua, pois não produziu os efeitos esperados.” A palavra “inócua” significa:',
   '{"A":"Eficaz.","B":"Perigosa.","C":"Ineficiente ou sem efeito relevante.","D":"Obrigatória.","E":"Permanente."}'::jsonb,
   'C', 'Inócuo = sem efeito relevante, ineficaz ou que não causa dano, conforme o contexto.'),

  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Leia: “A implantação da nova ferramenta foi um divisor de águas na rotina da instituição.” A expressão “divisor de águas” significa:',
   '{"A":"Uma ferramenta utilizada para separar líquidos.","B":"Um acontecimento que marcou uma mudança significativa.","C":"Um problema sem solução.","D":"Uma atividade rotineira sem importância.","E":"Um procedimento que foi cancelado."}'::jsonb,
   'B', '"Divisor de águas" é um acontecimento que marca uma mudança importante.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Leia: “A administração adotou medidas para mitigar os impactos da mudança.” A palavra “mitigar” significa:',
   '{"A":"Ampliar.","B":"Intensificar.","C":"Agravar.","D":"Amenizar.","E":"Eliminar completamente."}'::jsonb,
   'D', 'Mitigar = amenizar, reduzir os efeitos — não necessariamente eliminar por completo.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Leia: “O servidor foi incisivo ao apresentar suas considerações.” A palavra “incisivo” significa:',
   '{"A":"Indeciso.","B":"Direto e enfático.","C":"Distraído.","D":"Desinteressado.","E":"Hesitante."}'::jsonb,
   'B', 'Incisivo = direto, firme, enfático.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição mantém o sentido de “A medida foi eficaz na redução dos problemas.”',
   '{"A":"A medida foi ineficiente na redução dos problemas.","B":"A medida foi inútil na redução dos problemas.","C":"A medida foi efetiva na redução dos problemas.","D":"A medida foi prejudicial na redução dos problemas.","E":"A medida foi insuficiente na redução dos problemas."}'::jsonb,
   'C', '"Eficaz" e "efetiva" são equivalentes nesse contexto: produziu o efeito desejado.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Leia: “O servidor permaneceu indiferente diante das reclamações.” A palavra “indiferente” significa:',
   '{"A":"Preocupado.","B":"Sensibilizado.","C":"Sem demonstrar interesse ou reação.","D":"Irritado.","E":"Entusiasmado."}'::jsonb,
   'C', 'Indiferente = sem demonstrar interesse, preocupação ou reação.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Leia: “A decisão foi um verdadeiro marco na história da instituição.” A palavra “marco” significa:',
   '{"A":"Obstáculo físico.","B":"Ponto importante ou acontecimento significativo.","C":"Documento sem validade.","D":"Erro administrativo.","E":"Atraso."}'::jsonb,
   'B', 'Marco = acontecimento significativo, ponto importante.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Leia: “O projeto foi abandonado antes de produzir resultados.” A palavra “abandonado” pode ser substituída, sem alteração essencial do sentido, por:',
   '{"A":"Concluído.","B":"Retomado.","C":"Descontinuado.","D":"Aprimorado.","E":"Expandido."}'::jsonb,
   'C', 'Descontinuado = interrompido, deixado de continuar.'),
  ((select id from b_x4), 38, 'Língua Portuguesa',
   'Leia: “O texto apresenta uma abordagem superficial do tema.” A palavra “superficial” significa:',
   '{"A":"Profunda.","B":"Minuciosa.","C":"Detalhada.","D":"Pouco aprofundada.","E":"Complexa."}'::jsonb,
   'D', 'Superficial = pouco aprofundado.'),
  ((select id from b_x4), 39, 'Língua Portuguesa',
   'Leia: “A proposta foi acolhida pela administração.” A expressão “foi acolhida”, nesse contexto, significa:',
   '{"A":"Foi recebida e aceita.","B":"Foi rejeitada.","C":"Foi esquecida.","D":"Foi anulada.","E":"Foi adiada."}'::jsonb,
   'A', '"Foi acolhida" = recebida e aceita.'),
  ((select id from b_x4), 40, 'Língua Portuguesa',
   'Leia: “O funcionário apresentou argumentos sólidos para defender sua posição.” A palavra “sólidos” significa:',
   '{"A":"Físicos.","B":"Frágeis.","C":"Consistentes.","D":"Superficiais.","E":"Irrelevantes."}'::jsonb,
   'C', 'Argumentos sólidos = consistentes, bem fundamentados.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
