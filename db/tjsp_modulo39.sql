-- TJSP — Bloco I (Língua Portuguesa) — Módulo 39: coerência textual — relações lógicas, contradições, progressão temática, unidade e organização das ideias.
-- O texto original não trazia gabarito; as respostas das 25 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 39 (Módulo 39).
delete from days where track = 'tjsp' and week = 101 and day_number = 39;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 39, 'Coerência textual: relações lógicas, contradições, progressão temática, unidade e organização das ideias')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Coerência: conceito e princípios', 30, $$POR QUE ESTE MÓDULO IMPORTA
No Módulo 38 vimos a coesão (mecanismos linguísticos que conectam as partes do texto). Agora, a coerência: construção de sentido, lógica e consistência das informações. A banca explora o tema em questões de interpretação, reescrita, identificação de contradições, inferências e relações entre períodos.

O QUE É COERÊNCIA
Propriedade que permite ao texto ter sentido lógico, organizado e compreensível; as ideias precisam ser compatíveis. Coerente: "O candidato estudou durante vários meses, resolveu centenas de questões e revisou os assuntos mais importantes. Por isso, chegou à prova mais preparado." Incoerente: "O candidato não estudou nenhuma matéria durante o ano. Por isso, dominava perfeitamente todos os assuntos da prova." (contradição, considerando a relação do conectivo).
Coesão: ligação linguística entre as partes (pronomes, conectivos, substituições); observa como as partes são conectadas ("João chegou. Ele sentou."). Coerência: construção lógica do sentido; depende da compatibilidade das ideias; observa se o conjunto faz sentido ("João chegou molhado porque estava chovendo."). Um texto pode ter coesão gramatical sem coerência: "O candidato estudou muito. Entretanto, por isso, não abriu o material."

PRINCÍPIO DA NÃO CONTRADIÇÃO
O texto não deve trazer informações que se contradigam sem explicação contextual. "O servidor afirmou que nunca havia trabalhado naquele setor. Em seguida, declarou que trabalhava ali havia dez anos." Contradição: "O estabelecimento estava completamente vazio, pois havia centenas de pessoas em seu interior." Coerência: "O estabelecimento estava completamente vazio de funcionários, embora houvesse centenas de clientes." (a especificação dos grupos desfaz a contradição). Nem toda oposição é incoerência: "O candidato estava cansado, mas continuou estudando." (relação adversativa ou concessiva).

PRINCÍPIO DA NÃO TAUTOLOGIA E DA PROGRESSÃO
O texto precisa desenvolver as informações; repetir a mesma ideia sem acrescentar conteúdo prejudica a progressão. "A prova foi difícil. Foi uma prova que apresentou dificuldade. Era difícil porque não era fácil." Melhor: "A prova apresentou questões complexas, especialmente em Direito e Língua Portuguesa, exigindo interpretação cuidadosa dos enunciados." Tautologia: repetição desnecessária de uma ideia (subir para cima, descer para baixo, entrar para dentro, sair para fora, planejar antecipadamente). Algumas expressões aparentemente redundantes têm finalidade expressiva: considere o contexto.

PRINCÍPIO DA RELEVÂNCIA
As informações devem contribuir para o assunto. "O tribunal publicou uma nova resolução sobre o funcionamento das unidades judiciais. A medida estabelece procedimentos administrativos atualizados." (a segunda desenvolve a primeira) × "...Meu vizinho comprou um automóvel ontem." (sem relação aparente: prejudica a unidade temática).

CONTINUIDADE TEMÁTICA
O texto mantém uma linha de desenvolvimento: as novas informações precisam estar relacionadas ao tema central. Tema: importância da leitura — "A leitura amplia o vocabulário. Também desenvolve a capacidade de interpretação. Além disso, contribui para a formação crítica. Por essa razão, deve ser incentivada desde a infância." Falar de repente em manutenção de veículos, sem relação, quebra o tema.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Progressão temática', 25, $$O QUE É PROGRESSÃO TEMÁTICA
Desenvolvimento organizado das informações ao longo do texto: não só apresenta um assunto, mas acrescenta informações novas de maneira articulada. "A tecnologia transformou os serviços públicos. A digitalização permitiu que diversos procedimentos fossem realizados pela internet. Com isso, os cidadãos passaram a ter acesso mais rápido a determinados serviços, sem precisar comparecer presencialmente às unidades administrativas." (introdução do tema, desenvolvimento, consequência).
Tema e rema: tema é a informação ponto de partida; rema é a informação nova. "A administração pública / deve buscar maior eficiência." "A nova legislação / estabeleceu procedimentos mais rigorosos."

TIPOS DE PROGRESSÃO
Linear: uma informação nova da frase passa a ser ponto de partida da seguinte. "A prefeitura implantou um novo sistema. O sistema permite o acompanhamento de processos. O acompanhamento facilita o controle dos prazos."
Com tema constante: mantém o mesmo tema e acrescenta informações diferentes sobre ele. "O concurso exige preparação. Ele também exige disciplina. Além disso, demanda regularidade nos estudos."
Com divisão do tema: o tema geral é dividido em aspectos. "A preparação para concursos envolve três etapas: teoria, exercícios e revisão. A teoria exige compreensão dos conteúdos. Os exercícios permitem testar o conhecimento. A revisão ajuda a consolidar a aprendizagem."
A banca pode perguntar como as informações são desenvolvidas: manutenção do tema, encadeamento linear ou divisão do assunto em partes.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Contradição, paradoxo e ironia', 25, $$CONTRADIÇÃO TEXTUAL
Duas informações incompatíveis no mesmo contexto. "O servidor nunca faltou ao trabalho. Na semana passada, faltou três vezes." (mesmo período: incompatível). "O servidor nunca faltou ao trabalho antes de assumir o novo cargo. Na semana passada, faltou três vezes." (períodos diferentes: sem contradição).
Para analisar: 1) quem é o sujeito? 2) qual o período de referência? 3) qual a situação apresentada? 4) há condição que explique a diferença? 5) a contradição é real ou apenas aparente?

PARADOXO
Aproxima ideias aparentemente contraditórias, com efeito expressivo ou reflexivo. "Quanto mais sei, mais percebo que pouco sei." "O silêncio gritava naquela sala." "Era uma liberdade que aprisionava." Contradição: incompatibilidade lógica que pode comprometer a coerência ("estava fechado e completamente aberto, no mesmo sentido e momento"); paradoxo: recurso intencional, com sentido literário ("o silêncio era ensurdecedor").

IRONIA
Comunica ideia diferente ou oposta à expressa literalmente, dependendo do contexto. Alguém chega duas horas atrasado e se comenta: "Que pontualidade impressionante!" (literalmente elogio; contextualmente, crítica). Observe a situação, o conhecimento compartilhado, a incompatibilidade entre o elogio literal e a realidade e a intenção comunicativa. Não interprete frases isoladamente quando o contexto muda o sentido.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Pressupostos, subentendidos e inferência', 35, $$PRESSUPOSTO
Informação implícita apresentada como já conhecida ou assumida como verdadeira, geralmente acionada por palavras ou construções. "João parou de estudar." (pressuposto: João estudava antes). "Maria voltou a trabalhar." (trabalhava antes e havia interrompido). "O candidato conseguiu finalmente a aprovação." (a aprovação era esperada ou buscada). "Até o diretor compareceu à reunião." (a presença do diretor era inesperada ou especialmente relevante). "Pedro continua estudando." (já estudava e mantém a atividade).
Expressões que geram pressupostos: parou de, deixou de (a atividade acontecia antes); voltou a, novamente (o fato já havia ocorrido); continua (a situação já existia); ainda (permanência ou expectativa); finalmente (expectativa ou demora); também (outro elemento tem a mesma característica); até (algo inesperado ou extremo).
Teste da negação: o pressuposto costuma resistir à negação. "João parou de estudar." / "João não parou de estudar." — nas duas, permanece a ideia de que João estudava antes.

SUBENTENDIDO
Informação implícita que depende mais fortemente do contexto, da situação e da intenção do interlocutor. Alguém abre a janela e outra pessoa diz: "Está bastante frio aqui." Pode estar subentendido o desejo de que a janela seja fechada; não é obrigatório (talvez só comente a temperatura).
Pressuposto: acionado por elementos linguísticos da frase; tende a permanecer com a negação ("João voltou a estudar." pressupõe que estudava antes). Subentendido: depende do contexto comunicativo; pode desaparecer ou mudar conforme a situação ("Está frio aqui." pode sugerir que alguém feche a janela). A banca pode perguntar se a informação implícita decorre da estrutura linguística (pressuposto) ou da interpretação contextual (subentendido).

INFERÊNCIA
Chegar a uma conclusão a partir das informações do texto e de conhecimentos que podem ser legitimamente usados. "O candidato entrou na sala com o documento de identificação, guardou o celular e começou a responder às questões." Pode-se inferir que realizava uma prova ou avaliação; não se pode afirmar, sem outras informações, que era a prova do TJSP.
Inferência × extrapolação: "A administração suspendeu temporariamente o atendimento para realizar manutenção no sistema." Inferência possível: o atendimento deverá ser retomado após a manutenção. Extrapolação: "a manutenção durará exatamente duas horas" (não está no texto nem se deduz).
Três níveis: informação explícita (diretamente escrita), implícita (inferida ou pressuposta) e extrapolação (além do que o texto permite). "Após três tentativas, o candidato finalmente conseguiu concluir a inscrição." — explícito: houve três tentativas; pressuposto: a conclusão era desejada e ocorreu após alguma dificuldade; extrapolação: o sistema apresentou defeito nas duas primeiras tentativas.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Unidade, organização das ideias, conectivos, reescrita, pegadinhas e quadro', 35, $$UNIDADE TEMÁTICA
Manutenção de um assunto central ao longo do texto. "A leitura é fundamental para a formação dos cidadãos. Por meio dela, desenvolvem-se a capacidade crítica, o vocabulário e a interpretação. Além disso, o contato com diferentes textos amplia o conhecimento de mundo." (tudo contribui para o mesmo tema). Quebra: "...Os automóveis modernos apresentam motores mais eficientes." (sem relação).

ORGANIZAÇÃO DAS IDEIAS
Cronológica: "Primeiro, o candidato realizou a inscrição. Depois, estudou o conteúdo. Finalmente, compareceu à prova." Causa e consequência: "A equipe identificou falhas no sistema. Por isso, suspendeu temporariamente o atendimento." Problema e solução: "O atendimento apresentava longas filas. Para reduzir a espera, a administração implantou um sistema de agendamento." Comparação: "O atendimento presencial exige deslocamento, enquanto o digital pode ser realizado remotamente." Enumeração: "A preparação exige três atividades: estudar a teoria, resolver questões e revisar os erros." Exemplificação: "A tecnologia facilita diversos serviços públicos. Um exemplo é a possibilidade de consultar processos pela internet."

COERÊNCIA E CONECTIVOS
O conectivo precisa combinar com a relação de sentido. "Estudou muito; portanto, melhorou seu desempenho." (adequada). "Estudou muito; entretanto, melhorou seu desempenho." (pode haver contraste implícito, mas o contexto precisa justificar). "Não estudou; por isso, teve dificuldades." (adequada). "Embora estivesse cansado, continuou estudando." (concessiva adequada) × "Porque estivesse cansado, continuou estudando." (não preserva a relação). "Ele estudou muito e foi aprovado." (e é formalmente aditivo, mas a sequência pode sugerir consequência). Não confunda o valor gramatical da conjunção com a relação lógica inferida pelo contexto.

REESCRITA E PRESERVAÇÃO DO SENTIDO
Preserve: informação principal, relação entre as ideias, intenção comunicativa, intensidade, condições, sequência temporal, posição do autor. "Embora estivesse cansado, o servidor concluiu o trabalho." → "Apesar do cansaço, o servidor concluiu o trabalho." (preserva a concessão) × "Como estava cansado, o servidor concluiu o trabalho." (altera: o cansaço vira causa, e não obstáculo).
Intensidade e generalização: "Alguns servidores participaram da capacitação." → "Todos os servidores participaram..." altera o sentido. Alguns: quantidade indeterminada, não totalidade; muitos: grande quantidade, sem indicar todos; todos: totalidade; nenhum: ausência total; sempre: constância; nunca: negação total; geralmente: frequência habitual, não absoluta; apenas: restrição; principalmente: destaque, sem exclusividade. Trocar "geralmente" por "sempre" modifica a abrangência.

DEZ ARMADILHAS
1) Coesão não é coerência. 2) Contradição aparente: informações opostas podem ser compatíveis em situações ou períodos diferentes. 3) Paradoxo não é necessariamente erro. 4) Ironia depende do contexto. 5) Pressuposto não é opinião do leitor: deve ser autorizado por elemento linguístico. 6) Subentendido depende da situação. 7) Inferência não é invenção. 8) Generalização altera o sentido ("alguns" ≠ "todos"). 9) Progressão exige desenvolvimento: repetição sem acréscimo prejudica. 10) Conectivos precisam corresponder à relação lógica.

QUADRO
Coerência: construção lógica do sentido. Não contradição: compatibilidade das informações. Unidade temática: manutenção do assunto central. Progressão temática: desenvolvimento das informações. Tautologia: repetição desnecessária. Paradoxo: aproximação expressiva de ideias opostas. Ironia: oposição entre literalidade e intenção. Pressuposto: implícito acionado pela estrutura linguística. Subentendido: sugerido pelo contexto. Inferência: conclusão autorizada. Extrapolação: conclusão que ultrapassa o texto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Coerência, pressuposto e inferência', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Ironia, progressão linear, reescrita, generalização e pressupostos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 7, $$Contradição aparente, subentendido, tema constante, adição com reforço e abrangência.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: tautologia, teste da negação, subentendido, contradição aparente, ironia, divisão do tema, extrapolação e relevância.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist e próximo módulo', 8, $$CHECKLIST
Diferencio coesão e coerência; identifico contradições reais e aparentes; reconheço paradoxos e ironias; identifico pressupostos; diferencio pressuposto de subentendido; faço inferências sem extrapolar; identifico a progressão temática; reconheço quebra de unidade temática; identifico relações de causa, consequência e oposição; avalio se uma reescrita preserva o sentido; reconheço alterações de intensidade e generalização. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 40 — reescrita de frases e substituição de expressões: preservação do sentido, correção gramatical e equivalência sintática.
Marque este bloco como concluído para fechar o Módulo 39.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma afirmação incompatível com as demais informações do período.',
   '{"A":"O candidato estudou durante meses e realizou revisões periódicas.","B":"O servidor chegou cedo, organizou os documentos e iniciou o atendimento.","C":"A sala estava completamente vazia, embora houvesse cinquenta pessoas sentadas nela.","D":"A equipe identificou um problema e iniciou os procedimentos para resolvê-lo.","E":"O tribunal publicou a resolução e informou a data de sua entrada em vigor."}'::jsonb,
   'C', '"Completamente vazia" contradiz "cinquenta pessoas sentadas nela".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “João voltou a estudar”, pode-se pressupor que:',
   '{"A":"João nunca estudou.","B":"João estudava anteriormente e interrompeu a atividade.","C":"João estudará pela primeira vez.","D":"João foi aprovado.","E":"João deixou definitivamente os estudos."}'::jsonb,
   'B', '"Voltar a" pressupõe que a atividade já havia ocorrido e foi interrompida.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que a segunda frase apresenta uma conclusão coerente.',
   '{"A":"O servidor não compareceu, portanto estava presente.","B":"O candidato revisou o conteúdo, por isso identificou melhor seus erros.","C":"A prova foi cancelada, entretanto não aconteceu.","D":"O documento estava incompleto, logo estava perfeitamente completo.","E":"O sistema estava desligado, porque funcionava normalmente."}'::jsonb,
   'B', 'Revisar leva a identificar melhor os erros. As demais se contradizem.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Leia: “A administração identificou falhas no sistema. Por essa razão, suspendeu temporariamente o atendimento.” A expressão “Por essa razão” estabelece relação de:',
   '{"A":"Comparação.","B":"Consequência ou conclusão.","C":"Alternância.","D":"Concessão.","E":"Finalidade."}'::jsonb,
   'B', 'A suspensão decorre das falhas.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma tautologia.',
   '{"A":"O candidato estudou durante a manhã.","B":"O servidor analisou o processo cuidadosamente.","C":"É necessário planejar antecipadamente as atividades.","D":"A equipe revisou os documentos e corrigiu os erros.","E":"A prova exigiu atenção dos candidatos."}'::jsonb,
   'C', '"Planejar" já implica antecipação: repetição desnecessária da ideia.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Em “Maria continua trabalhando no tribunal”, pressupõe-se que:',
   '{"A":"Maria nunca trabalhou no tribunal.","B":"Maria trabalhava no tribunal anteriormente e mantém essa atividade.","C":"Maria foi demitida.","D":"Maria começará a trabalhar futuramente.","E":"Maria trabalha exclusivamente em casa."}'::jsonb,
   'B', '"Continuar" pressupõe situação anterior mantida.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma inferência autorizada pelo texto: “O candidato guardou o material, apresentou seu documento de identificação e ocupou o lugar indicado pelo fiscal.”',
   '{"A":"O candidato estava realizando uma atividade submetida a orientações de fiscalização.","B":"O candidato foi aprovado.","C":"O candidato estudou durante dois anos.","D":"O candidato estava fazendo a prova do TJSP.","E":"O candidato conhecia todas as respostas."}'::jsonb,
   'A', 'Fiscal, identificação e lugar indicado autorizam inferir uma situação fiscalizada, não detalhes específicos.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “Até o diretor participou da reunião”, o emprego de “até” pode sugerir que:',
   '{"A":"A participação do diretor era especialmente inesperada ou relevante.","B":"O diretor foi impedido de participar.","C":"Ninguém participou da reunião.","D":"A reunião terminou antes da chegada do diretor.","E":"O diretor organizou sozinho a reunião."}'::jsonb,
   'A', '"Até" apresenta a presença do diretor como inesperada ou extrema.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta quebra de unidade temática.',
   '{"A":"A leitura amplia o vocabulário e favorece a interpretação.","B":"A prática de exercícios permite avaliar o aprendizado.","C":"A revisão ajuda a consolidar o conteúdo estudado.","D":"A leitura desenvolve a capacidade crítica dos indivíduos.","E":"Os motores modernos apresentam diferentes sistemas de combustão."}'::jsonb,
   'E', 'Introduz assunto sem relação com leitura, estudo e aprendizado.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A frase “O silêncio era ensurdecedor” constitui exemplo de:',
   '{"A":"Contradição necessariamente acidental.","B":"Paradoxo com finalidade expressiva.","C":"Tautologia gramatical.","D":"Conclusão lógica.","E":"Generalização indevida."}'::jsonb,
   'B', 'Aproxima "silêncio" e "ensurdecedor" para criar efeito expressivo.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Em “Que pontualidade exemplar!”, dito a uma pessoa que chegou duas horas atrasada, identifica-se:',
   '{"A":"Linguagem exclusivamente literal.","B":"Ironia contextual.","C":"Pressuposto de pontualidade.","D":"Conclusão matemática.","E":"Comparação explícita."}'::jsonb,
   'B', 'O elogio literal contraria a realidade: ironia.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta progressão temática linear.',
   '{"A":"A escola oferece cursos. A instituição possui biblioteca. A biblioteca disponibiliza materiais aos alunos.","B":"A escola oferece cursos. Ela é importante. Ela é necessária.","C":"A escola oferece cursos, esportes e cultura.","D":"A escola é importante. Os automóveis são modernos.","E":"A escola oferece cursos. A escola oferece cursos. A escola oferece cursos."}'::jsonb,
   'A', 'A informação nova ("biblioteca") vira ponto de partida da frase seguinte.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “O servidor parou de reclamar”, o pressuposto mais adequado é:',
   '{"A":"O servidor nunca reclamou.","B":"O servidor reclamava anteriormente.","C":"O servidor continuará reclamando obrigatoriamente.","D":"O servidor foi promovido.","E":"O servidor deixou de trabalhar."}'::jsonb,
   'B', '"Parar de" pressupõe a atividade anterior.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a reescrita que preserva a relação de sentido: “Embora estivesse doente, compareceu ao trabalho.”',
   '{"A":"Porque estava doente, compareceu ao trabalho.","B":"Apesar de estar doente, compareceu ao trabalho.","C":"Como estava doente, compareceu ao trabalho.","D":"Portanto estava doente, compareceu ao trabalho.","E":"Desde que estava doente, compareceu ao trabalho."}'::jsonb,
   'B', 'Preserva a concessão.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'A afirmação “Alguns servidores participaram da capacitação” não permite concluir que:',
   '{"A":"Pelo menos uma parte dos servidores participou.","B":"Houve participação de servidores.","C":"Todos os servidores participaram.","D":"A capacitação contou com participantes.","E":"A participação não foi necessariamente universal."}'::jsonb,
   'C', '"Alguns" não equivale a "todos".'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O sistema voltou a funcionar”, pressupõe-se que:',
   '{"A":"O sistema funcionava antes e deixou de funcionar por algum período.","B":"O sistema nunca funcionou.","C":"O sistema foi definitivamente desativado.","D":"O sistema será criado futuramente.","E":"O sistema funcionou pela primeira vez."}'::jsonb,
   'A', '"Voltar a" pressupõe funcionamento anterior e interrupção.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Leia: “O número de atendimentos aumentou. Esse crescimento exigiu a ampliação da equipe.” A segunda frase apresenta:',
   '{"A":"Contradição com a primeira.","B":"Uma consequência ou desdobramento da informação anterior.","C":"Um assunto sem relação com o primeiro.","D":"Uma negação da informação anterior.","E":"Uma comparação sem referente."}'::jsonb,
   'B', '"Esse crescimento" retoma o aumento e apresenta o que ele exigiu.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma extrapolação.',
   '{"A":"O texto informa que a prova ocorrerá em dezembro; portanto, a data indicada é dezembro.","B":"O texto afirma que o atendimento foi suspenso temporariamente; logo, houve uma suspensão não definitiva.","C":"O texto informa que foram realizadas três reuniões; portanto, ocorreram três reuniões.","D":"O texto afirma que o sistema apresentou falhas; logo, a empresa responsável agiu de má-fé.","E":"O texto informa que a inscrição foi concluída; portanto, a inscrição foi finalizada."}'::jsonb,
   'D', 'A má-fé não está no texto nem decorre das falhas.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a organização textual segue uma relação de problema e solução.',
   '{"A":"Primeiro ocorreu a inscrição; depois, a prova.","B":"O atendimento apresentava filas excessivas. Para reduzir a espera, foi implantado um sistema de agendamento.","C":"O candidato estudou e resolveu questões.","D":"A leitura amplia o vocabulário e desenvolve a interpretação.","E":"A prova foi difícil, mas interessante."}'::jsonb,
   'B', 'Apresenta um problema (filas) e a providência adotada.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “Finalmente, o candidato conseguiu a aprovação”, a expressão “finalmente” pode pressupor:',
   '{"A":"Que a aprovação ocorreu imediatamente e sem esforço.","B":"Que havia expectativa ou demora para alcançar a aprovação.","C":"Que o candidato não desejava a aprovação.","D":"Que a aprovação era impossível.","E":"Que o candidato nunca havia estudado."}'::jsonb,
   'B', '"Finalmente" indica espera ou expectativa prévia.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta coerência, mesmo contendo ideias aparentemente opostas.',
   '{"A":"A sala estava vazia e havia cinquenta pessoas dentro dela, no mesmo sentido.","B":"O servidor nunca faltou e faltou ontem, no mesmo período de referência.","C":"Embora estivesse cansado, o candidato continuou estudando.","D":"O sistema estava desligado e funcionava normalmente, sem distinção.","E":"O documento era original e não era original, na mesma situação."}'::jsonb,
   'C', 'A oposição é compatível: o cansaço não impediu o estudo.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Está frio aqui”, dito por alguém próximo a uma janela aberta, pode estar subentendida a intenção de:',
   '{"A":"Informar a previsão do tempo para o próximo mês.","B":"Solicitar indiretamente que a janela seja fechada.","C":"Afirmar que a janela está quebrada.","D":"Negar a existência de temperatura.","E":"Informar que o local está vazio."}'::jsonb,
   'B', 'Subentendido contextual: pedido indireto.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa que melhor apresenta progressão com tema constante.',
   '{"A":"O concurso exige disciplina. O automóvel possui quatro rodas. O tribunal publicou uma norma.","B":"A leitura desenvolve o vocabulário. Ela também favorece a interpretação. Além disso, amplia o conhecimento.","C":"A leitura desenvolve o vocabulário. O vocabulário amplia a interpretação. A interpretação favorece a leitura.","D":"O sistema foi implantado. O sistema foi implantado. O sistema foi implantado.","E":"O tribunal publicou uma norma. Choveu ontem."}'::jsonb,
   'B', 'O tema "a leitura" se mantém e recebe informações novas. A C é linear.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Leia: “O servidor não apenas organizou os documentos, mas também revisou os dados.” A expressão “não apenas... mas também” estabelece:',
   '{"A":"Concessão.","B":"Adição com reforço.","C":"Conclusão.","D":"Condição.","E":"Causa."}'::jsonb,
   'B', 'Soma uma ação a outra, com ênfase.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que a substituição altera indevidamente a abrangência da informação.',
   '{"A":"Muitos candidatos estudaram. → Grande número de candidatos estudou.","B":"Alguns servidores participaram. → Todos os servidores participaram.","C":"O sistema apresentou falhas. → O sistema teve problemas.","D":"O atendimento foi suspenso. → O atendimento foi interrompido.","E":"O candidato finalmente passou. → O candidato conseguiu aprovação após espera."}'::jsonb,
   'B', '"Alguns" não equivale a "todos".'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   '“Subir para cima” é um exemplo de:',
   '{"A":"Tautologia (repetição desnecessária da ideia).","B":"Paradoxo.","C":"Ironia.","D":"Contradição lógica.","E":"Zeugma."}'::jsonb,
   'A', '"Subir" já indica movimento para cima.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Pedro deixou de fumar”, o pressuposto é:',
   '{"A":"Pedro nunca fumou.","B":"Pedro fumava antes.","C":"Pedro fumará novamente.","D":"Pedro foi proibido de fumar.","E":"Pedro nunca deixará de fumar."}'::jsonb,
   'B', '"Deixar de" pressupõe a atividade anterior.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'No teste da negação, em “João não parou de estudar”, permanece a ideia de que:',
   '{"A":"João nunca estudou.","B":"João estudava anteriormente.","C":"João foi reprovado.","D":"João parou definitivamente.","E":"João não gosta de estudar."}'::jsonb,
   'B', 'O pressuposto resiste à negação.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   '“Está frio aqui” pode sugerir que alguém feche a janela. Essa informação é:',
   '{"A":"Um pressuposto acionado por elemento lexical.","B":"Um subentendido que depende do contexto.","C":"Uma tautologia.","D":"Uma contradição.","E":"Uma generalização indevida."}'::jsonb,
   'B', 'Depende da situação e da intenção do falante.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “O servidor nunca faltou antes de assumir o novo cargo. Na semana passada, faltou três vezes”, a relação entre as informações:',
   '{"A":"É uma contradição real.","B":"Não é contradição, pois os períodos de referência são diferentes.","C":"É uma tautologia.","D":"É uma ironia.","E":"É um paradoxo."}'::jsonb,
   'B', 'Um período é anterior ao cargo, o outro, posterior.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Quando alguém diz “Que ótimo, perdi o ônibus!”, o sentido contextual é:',
   '{"A":"Literal.","B":"Irônico.","C":"Pressuposto.","D":"Paradoxal necessariamente.","E":"Tautológico."}'::jsonb,
   'B', 'O elogio literal contrasta com a situação negativa.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “A preparação envolve três etapas: teoria, exercícios e revisão. A teoria exige compreensão. Os exercícios testam o conhecimento. A revisão consolida a aprendizagem”, há progressão:',
   '{"A":"Linear.","B":"Com divisão do tema.","C":"Sem progressão.","D":"Contraditória.","E":"Apenas por repetição."}'::jsonb,
   'B', 'O tema geral é dividido em três partes.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'A substituição de “geralmente” por “sempre” em “Os candidatos geralmente chegam cedo”:',
   '{"A":"Não altera o sentido.","B":"Altera a abrangência da afirmação.","C":"Torna a frase interrogativa.","D":"Transforma a frase em ironia.","E":"Exclui o sujeito."}'::jsonb,
   'B', '"Geralmente" é habitual; "sempre" é totalidade.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Texto: “Após três tentativas, o candidato finalmente conseguiu concluir a inscrição.” Assinale a afirmação que é extrapolação.',
   '{"A":"Houve três tentativas.","B":"A conclusão da inscrição era desejada.","C":"O sistema apresentou defeito nas duas primeiras tentativas.","D":"A inscrição foi concluída.","E":"Houve alguma dificuldade antes da conclusão."}'::jsonb,
   'C', 'O defeito do sistema não está no texto.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Qual reescrita preserva a relação de “Embora estivesse cansado, o servidor concluiu o trabalho”?',
   '{"A":"Apesar do cansaço, o servidor concluiu o trabalho.","B":"Como estava cansado, o servidor concluiu o trabalho.","C":"Porque estava cansado, o servidor concluiu o trabalho.","D":"Portanto, estava cansado, concluiu o trabalho.","E":"Caso estivesse cansado, o servidor concluiu o trabalho."}'::jsonb,
   'A', 'Preserva a concessão. B e C transformam o cansaço em causa.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “O atendimento presencial exige deslocamento, enquanto o atendimento digital pode ser realizado remotamente”, a organização textual é por:',
   '{"A":"Cronologia.","B":"Comparação.","C":"Enumeração.","D":"Problema e solução.","E":"Exemplificação."}'::jsonb,
   'B', 'Contrasta duas modalidades de atendimento.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O tribunal publicou uma nova resolução. Meu vizinho comprou um automóvel ontem”, a segunda frase:',
   '{"A":"Desenvolve o tema da primeira.","B":"Fere o princípio da relevância e a unidade temática.","C":"É uma conclusão lógica.","D":"É um paradoxo.","E":"É uma elipse."}'::jsonb,
   'B', 'Não tem relação aparente com o assunto.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
