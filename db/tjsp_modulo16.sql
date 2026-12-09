-- TJSP — Bloco I (Língua Portuguesa) — Módulo 16: interpretação de textos e compreensão textual (aprofundamento; retoma o Módulo 11).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 16 (Módulo 16).
delete from days where track = 'tjsp' and week = 101 and day_number = 16;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 16, 'Interpretação de textos (aprofundamento): leitura, inferência, implícitos, argumentação e efeitos de sentido')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Compreensão × interpretação, explícito e implícito, inferência, pressuposto e subentendido', 30, $$POR QUE ESTE MÓDULO IMPORTA
A banca apresenta textos de diferentes gêneros e cobra a capacidade de compreender informações, identificar ideias centrais, reconhecer posicionamentos e perceber relações de sentido. Não basta saber o significado das palavras: é preciso entender o que o autor afirmou, o que deixou implícito e quais conclusões o texto autoriza.

COMPREENSÃO × INTERPRETAÇÃO
Compreensão: identificar o que está expressamente apresentado. "Os servidores chegaram cedo ao tribunal para organizar os documentos antes do início do expediente." — onde chegaram? Ao tribunal (explícito).
Interpretação: compreender os sentidos construídos pelo texto, inclusive os não expressos, deduzidos por pistas. "Apesar de ter estudado durante meses, Carlos permaneceu inseguro diante da prova." — Carlos estava confiante? Não: o texto permite concluir que estava inseguro, embora tivesse estudado muito.
Compreensão: identifica informações explícitas, localiza dados, reconhece o que foi afirmado. Interpretação: extrai informações implícitas, estabelece relações entre ideias, deduz sentidos autorizados pelo texto.
Atenção: uma alternativa pode ser verdadeira no mundo real e estar errada porque não tem apoio no texto. Na interpretação, não responda com opinião ou conhecimento pessoal: a resposta precisa estar fundamentada no texto.

INFORMAÇÕES EXPLÍCITAS
Apresentadas diretamente: "Segundo o relatório, o atendimento presencial foi ampliado de segunda a sexta-feira." — afirma-se que há relatório, que o atendimento foi ampliado e que a ampliação vale de segunda a sexta. Comandos típicos: "De acordo com o texto...", "Segundo o autor...", "Conforme as informações apresentadas...", "O texto afirma que...", "Está correto afirmar que...". Procure a informação diretamente no texto.

INFORMAÇÕES IMPLÍCITAS
Não estão escritas diretamente, mas se compreendem por pistas. "Mariana voltou três vezes ao setor para resolver o mesmo problema." — infere-se que a solução não veio na primeira tentativa. "Quando percebeu que o prazo estava terminando, Pedro acelerou o ritmo dos estudos." — infere-se que considerava o prazo próximo ou precisava aproveitar melhor o tempo.
Cuidado com inferências exageradas: "João chegou atrasado à reunião." Autorizado: chegou depois do horário previsto. Não autorizado: não gosta de reuniões, perdeu o emprego, não conhecia os participantes. Inferir não é inventar: a conclusão precisa ser logicamente sustentada.

INFERÊNCIA
Conclusão a partir de informações disponíveis. "Embora o sistema estivesse funcionando, os usuários continuavam reclamando da demora no atendimento." — infere-se que o funcionamento técnico não bastou para garantir a satisfação dos usuários. Tipos: lógica ("Todos os candidatos aprovados entregaram os documentos. Pedro foi aprovado." → Pedro entregou os documentos); contextual ("Depois de meses de negociação, finalmente chegaram a um acordo." → "finalmente" sugere demora); pragmática (depende da situação e das intenções — "Você não vai precisar levar guarda-chuva?" pode ser aviso indireto de chuva).

PRESSUPOSTO
Informação implícita que decorre de uma marca linguística. "O servidor voltou a trabalhar no tribunal." (já trabalhava antes). "Maria deixou de estudar à noite." (estudava antes). "João ainda trabalha no setor." (já trabalhava). "Pedro também foi aprovado." (outra pessoa foi aprovada). "Ana parou de reclamar." (reclamava). "O diretor voltou a viajar." (já havia viajado). Procure ainda, também, novamente, deixar de, continuar, voltar a.

SUBENTENDIDO
Sugerido indiretamente; depende do contexto e da intenção. A: "Você gostou da apresentação?" B: "O cenário estava muito bonito." — pode sugerir reserva quanto à apresentação em si. Pressuposto: ligado a marcas linguísticas ("voltou a estudar"). Subentendido: depende muito do contexto (elogiar só o cenário para evitar avaliar a apresentação).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Assunto, tema e ideia central; tese, argumentos, ponto de vista e fato × opinião', 30, $$ASSUNTO, TEMA E IDEIA CENTRAL
Assunto: tema geral (digitalização dos serviços públicos). Tema: recorte específico dentro do assunto (os benefícios e desafios da digitalização do atendimento para a população). Ideia central: mensagem principal que o autor desenvolve.
Exemplo: "A digitalização dos serviços públicos facilitou o acesso a diversos procedimentos. Entretanto, a ausência de equipamentos e de conhecimentos tecnológicos ainda dificulta a utilização dessas ferramentas por determinados grupos. Por isso, a modernização deve ser acompanhada de políticas de inclusão digital." Ideia central: a modernização digital deve ser acompanhada de medidas que garantam acesso também às pessoas com dificuldades tecnológicas.
Como identificar: sobre o que o texto fala? qual é a principal mensagem? o que o autor deseja que o leitor compreenda? A resposta abrange o conjunto do texto, não só um parágrafo.
Ideias principais × secundárias: a principal sustenta o desenvolvimento; as secundárias explicam, exemplificam, justificam, detalham, comparam ou apresentam consequências. "Os livros continuam sendo importantes para a formação intelectual. A leitura amplia o vocabulário, estimula a reflexão e contribui para o desenvolvimento da escrita." Principal: a importância dos livros para a formação intelectual. Secundárias: vocabulário, reflexão, escrita. Uma alternativa pode trazer informação do texto que não é a ideia central.

TESE E ARGUMENTOS
Tese: posição principal que o autor defende. Argumentos: razões que a sustentam. "A ampliação do transporte público deve ser uma prioridade dos governos municipais, pois reduz congestionamentos, melhora a mobilidade e amplia o acesso da população aos serviços essenciais." Tese: deve ser prioridade. Argumentos: redução de congestionamentos, melhoria da mobilidade, acesso aos serviços essenciais.
Tipos de argumento: de autoridade ("Segundo pesquisadores da área..."); por dados e estatísticas ("Uma pesquisa apontou aumento no número de usuários dos serviços digitais."); por exemplificação (bibliotecas comunitárias, projetos de leitura, clubes literários); causa e consequência ("A falta de planejamento aumenta os custos e provoca atrasos."); comparação ("Assim como a educação exige continuidade, a formação profissional também depende de aprendizado constante.").

PONTO DE VISTA DO AUTOR
Perspectiva com que apresenta o assunto: defende, critica, reflete, demonstra preocupação, denuncia ou apenas informa. "A tecnologia trouxe avanços importantes, mas não pode ser utilizada como justificativa para excluir pessoas que ainda dependem do atendimento presencial." — a tecnologia é positiva, mas sua implementação não deve excluir quem precisa do presencial. Pegadinha: não confunda a opinião do autor com a de personagem, entrevistado ou pessoa citada: "Segundo o especialista..." pode ser opinião do especialista, não do autor.

FATO E OPINIÃO
Fato: pode ser verificado ("O tribunal publicou o edital na segunda-feira."; "O tribunal possui 100 servidores."; "A reunião ocorreu ontem."). Opinião: avaliação ou julgamento ("O edital apresenta uma excelente organização."; "O tribunal possui poucos servidores."; "A reunião foi produtiva."). Palavras que costumam indicar opinião: excelente, inadequado, importante, preocupante, injusto, necessário, melhor, pior — mas o contexto é sempre determinante.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Organização do texto, coesão, coerência e conectivos', 25, $$INTRODUÇÃO, DESENVOLVIMENTO E CONCLUSÃO
Introdução: apresenta o assunto, contextualiza ou introduz a tese. Desenvolvimento: explicações, argumentos, dados, exemplos. Conclusão: retoma a ideia central e apresenta síntese ou encaminhamento. Exemplo: "Os serviços digitais transformaram a relação entre cidadãos e instituições públicas." (introdução) / "Com essas ferramentas, procedimentos podem ser realizados sem deslocamentos. Além disso, o atendimento eletrônico pode reduzir filas e agilizar solicitações." (desenvolvimento: benefícios) / "Entretanto, para que essa transformação seja efetiva, é necessário garantir acesso e orientação a todos os usuários." (conclusão: condição para a modernização ser efetiva).

PROGRESSÃO E COERÊNCIA
Progressão textual: avanço das ideias; o texto bem organizado traz informações novas ligadas às anteriores (apresenta um problema, explica causas, apresenta consequências, propõe solução). Para responder sobre a função de um parágrafo, identifique seu papel no conjunto. Coerência: relação lógica entre as ideias — "Choveu durante toda a madrugada. Por isso, algumas ruas ficaram alagadas." (coerente) × "Choveu durante toda a madrugada. Por isso, o sol ficou mais intenso." (sem relação lógica adequada).

COESÃO
Ligação entre as partes do texto por pronomes, conjunções, advérbios, repetição controlada, sinônimos e expressões de retomada. "Maria comprou um livro. Ela pretende utilizá-lo durante os estudos." (ela retoma Maria; -lo retoma livro). Evita repetições desnecessárias e conecta as informações.

CONECTIVOS E RELAÇÕES DE SENTIDO
Adição (além disso, também, bem como); oposição (mas, porém, contudo, entretanto); conclusão (portanto, logo, assim, por isso); causa (porque, visto que, já que); consequência (de modo que, tão... que); concessão (embora, ainda que, mesmo que); condição (se, caso, desde que); finalidade (para que, a fim de que); tempo (quando, enquanto, assim que); comparação (como, tal qual, mais que); explicação (pois, porque, que); conformidade (conforme, segundo, consoante).
Substituição sem alterar o sentido: "Embora estivesse cansado, continuou estudando." → "Mesmo que estivesse cansado, continuou estudando." (concessão). "Estudou bastante, portanto foi aprovado." — trocar "portanto" por "mas" altera o sentido (conclusão × oposição). Verifique relação de sentido, estrutura sintática, correção gramatical e manutenção do significado.
Atenção: "porque" pode indicar causa ("Faltou porque estava doente.") ou explicação ("Não falte, porque sua presença é importante."); "assim" pode ser conclusão ("Não apresentou os documentos; assim, foi eliminado.") ou modo ("Faça assim."). Analise a relação entre as orações, não o conectivo isolado.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Ironia, humor, ambiguidade, denotação e conotação e reescrita com equivalência de sentido', 30, $$IRONIA
A expressão transmite sentido diferente, muitas vezes contrário, do literal. Alguém chega muito atrasado e comentam: "Que pontualidade impressionante!" — o elogio aparente é uma crítica. Depende da relação entre o dito e a situação. A banca pode perguntar qual é a intenção do autor, se há tom irônico, qual efeito a expressão produz ou se a afirmação deve ser lida literalmente. "Depois de três horas esperando, o atendimento foi tão rápido que quase não percebemos o tempo passar." — contraste entre longa espera e afirmação de rapidez.

HUMOR
Pode ser construído por ambiguidade, duplo sentido, contraste, exagero, quebra de expectativa, ironia e inversão de expectativas. "Meu computador é tão lento que, quando clico para abrir um arquivo, tenho tempo de preparar o café." (exagero). Outras figuras: hipérbole (exagero), eufemismo (suavização), metáfora, comparação, personificação, antítese, paradoxo. A questão pode pedir apenas o efeito de sentido, sem o nome da figura.

AMBIGUIDADE
Possibilidade de mais de uma interpretação. "Vi o servidor com o binóculo." (quem estava com o binóculo?). "Maria encontrou Ana em sua casa." (de quem é a casa?). Pode ser intencional (humor, ironia, duplo sentido) ou resultado de construção mal organizada. Em textos informativos e administrativos, evita-se. A banca pede identificação de duplo sentido, reescrita que elimine ambiguidade, interpretação de pronome com referente indefinido e identificação de efeito humorístico.

DENOTAÇÃO E CONOTAÇÃO
Denotação: sentido literal. "O servidor abriu a porta." Conotação: sentido figurado. "O servidor abriu as portas para novas oportunidades." Comparação: "A criança quebrou o braço." × "A notícia quebrou o silêncio." "A criança caiu no fundo do poço." (literal) × "O projeto chegou ao fundo do poço." (figurado). "A porta está aberta." × "A instituição abriu as portas para o diálogo." Não interprete literalmente expressões figuradas.

REESCRITA E EQUIVALÊNCIA DE SENTIDO
Reescrever mantendo o significado essencial. Observe conectivos, tempos verbais, negação, pronomes, ordem das informações e relações de causa, consequência e oposição. Concessão: "Embora estivesse cansado, continuou estudando." → "Apesar de estar cansado, continuou estudando." Causa: "Não compareceu porque estava doente." → "Não compareceu em razão de estar doente." Conclusão: "Não apresentou os documentos; portanto, foi eliminado." → "Como não apresentou os documentos, foi eliminado." Oposição: "Estudou bastante, mas não conseguiu aprovação." → "Apesar de ter estudado bastante, não conseguiu aprovação."
Quantificação e negação: "Nem todos os candidatos foram aprovados." (pelo menos alguns não foram; não quer dizer que nenhum foi) × "Todos foram reprovados." (não equivalem). "Poucos servidores compareceram." não equivale a "Nenhum servidor compareceu."$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Método de leitura, alternativas incorretas, texto de treino e pegadinhas', 25, $$MÉTODO DE LEITURA EM SEIS ETAPAS
1) Leia o texto inteiro antes de responder (a ideia principal pode estar no desenvolvimento ou na conclusão). 2) Identifique o assunto. 3) Identifique a ideia central. 4) Observe o posicionamento do autor: defende, critica, explica, questiona ou apenas informa. 5) Volte ao trecho relacionado à pergunta; não confie só na memória. 6) Elimine alternativas exageradas ou incompatíveis: sempre, nunca, todos, nenhum, exclusivamente, obrigatoriamente, completamente, apenas — não tornam a alternativa automaticamente errada, mas indicam generalizações que o texto pode não autorizar.

COMO RECONHECER ALTERNATIVAS INCORRETAS
Extrapolação: acrescenta informação não apresentada ("A leitura frequente contribui para ampliar o vocabulário." × "A leitura frequente garante aprovação em concursos públicos."). Contradição: afirma o contrário ("O atendimento presencial continuará disponível." × "...será encerrado."). Generalização: transforma uma informação limitada em regra absoluta ("Alguns usuários apresentaram dificuldades." × "Todos os usuários..."). Redução: considera só uma parte do texto. Distorção: altera o sentido de uma informação. Troca de referente: atribui a informação à pessoa ou ao elemento errado. Confusão de causa e consequência: inverte a relação lógica.

TEXTO DE TREINO — A MODERNIZAÇÃO DO ATENDIMENTO PÚBLICO (ANÁLISE)
Assunto: modernização dos serviços públicos. Tema: benefícios e desafios da digitalização do atendimento. Ideia central: a tecnologia pode melhorar os serviços, mas deve ser acompanhada de inclusão e orientação para que parte da população não seja excluída. Ponto de vista: favorável à modernização, contrário à substituição que ignore as dificuldades de acesso de certos grupos. Argumentos: redução de burocracia, menos deslocamentos, dificuldades de acesso à tecnologia, risco de ampliar desigualdades, necessidade de políticas de inclusão. Relações de sentido: "Entretanto" e "porém" (oposição); "Por essa razão" (conclusão, retoma as informações anteriores: elemento de coesão); "também" (adição); "Sem essas medidas" (condição negativa).

AS DEZ PRINCIPAIS PEGADINHAS
1) Extrapolação. 2) Generalização ("alguns" vira "todos"). 3) Contradição. 4) Troca de sentido (oposição por conclusão). 5) Confusão entre autor e personagem. 6) Leitura literal de ironia ou figura. 7) Confusão entre pressuposto e inferência. 8) Interpretar a palavra fora do contexto. 9) Quantificadores ("nem todos" × "nenhum"). 10) Tratar informação secundária como ideia central.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Texto 1 — Questões 1 a 4', 6,
    $$Texto-base: "A leitura não deve ser compreendida apenas como uma atividade de decodificação de palavras. Ler exige estabelecer relações, reconhecer intenções e construir sentidos a partir das informações apresentadas. Por isso, duas pessoas podem ler o mesmo texto e perceber aspectos diferentes, sem que isso signifique que qualquer interpretação seja válida. Uma leitura consistente precisa encontrar apoio nos elementos do próprio texto."$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Texto 2 — Questões 5 a 8', 6,
    $$Texto-base: "Em muitas instituições, a implantação de sistemas eletrônicos foi apresentada como solução para reduzir filas e agilizar procedimentos. De fato, diversas atividades passaram a ser realizadas com maior rapidez. Isso, entretanto, não significa que todos os problemas tenham sido resolvidos. A eficiência de um serviço depende também da clareza das orientações, da estabilidade das ferramentas e da possibilidade de acesso por diferentes usuários."$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Texto 3 — Questões 9 a 12', 6,
    $$Texto-base: "Pedro costumava afirmar que não tinha tempo para estudar. Certo dia, percebeu que passava várias horas utilizando o celular sem uma finalidade específica. A partir dessa constatação, reorganizou sua rotina e reservou pequenos períodos para a leitura. Não passou a dispor de mais horas no dia; apenas começou a utilizar melhor o tempo de que já dispunha."$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Texto 4 — Questões 13 a 16', 6,
    $$Texto-base: "Há quem considere a burocracia um obstáculo inevitável à administração pública. Entretanto, procedimentos formais também podem proteger os cidadãos, desde que sejam estabelecidos de maneira proporcional e transparente. O problema não está necessariamente na existência de regras, mas na criação de exigências desnecessárias, na falta de clareza e na ausência de critérios uniformes."$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 17 a 20 — Implícitos e efeitos de sentido', 6, $$Pressuposto, ironia, ambiguidade e equivalência de sentido.$$
  from d returning id
),
b_x6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'exercicios', 'Texto inédito — A modernização do atendimento público (Questões 21 a 30)', 12,
    $$Texto-base: "A incorporação de ferramentas digitais aos serviços públicos modificou a maneira como cidadãos e instituições se relacionam. Procedimentos que antes exigiam deslocamentos e longos períodos de espera passaram a ser realizados, em muitos casos, por meio de plataformas eletrônicas. Essa transformação trouxe benefícios evidentes, como a redução de etapas burocráticas e a possibilidade de acompanhar solicitações sem sair de casa. Entretanto, a modernização tecnológica não elimina, por si só, todas as dificuldades de acesso aos serviços. Parte da população ainda enfrenta obstáculos relacionados à falta de equipamentos, à conexão limitada com a internet ou à ausência de conhecimentos necessários para utilizar determinadas ferramentas. Para essas pessoas, a substituição integral do atendimento presencial por canais digitais pode representar uma nova barreira. Por essa razão, a eficiência administrativa não deve ser avaliada apenas pela velocidade dos procedimentos. É necessário considerar também a capacidade de atender diferentes grupos sociais, respeitando suas necessidades e condições de acesso. A tecnologia, quando acompanhada de políticas de inclusão e orientação, pode aproximar as instituições dos cidadãos. Sem essas medidas, porém, aquilo que deveria facilitar o atendimento corre o risco de ampliar desigualdades já existentes."$$
  from d returning id
),
b_x7 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 12, 'Língua Portuguesa', 'exercicios', 'Questões 31 a 36 — Complementares', 8, $$Pressuposto, reescrita, quantificação, argumentos, subentendido e opinião de terceiros.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 13, 'Língua Portuguesa', 'revisao', 'Resumo, plano de revisão e próximo passo', 8, $$O QUE VOCÊ PRECISA DOMINAR
Compreensão (informações explícitas); interpretação (sentidos autorizados pelo texto); inferência (conclusão por pistas); pressuposto (marca linguística); subentendido (contexto); assunto, tema e ideia central; tese, argumento e ponto de vista; fato e opinião; coesão e coerência; ironia, ambiguidade, denotação e conotação; equivalência de sentido (reescrita).

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: compreensão, interpretação e inferência. Dia 2: pressupostos, subentendidos, tema e ideia central. Dia 3: tese, argumentos, ponto de vista e fato/opinião. Dia 4: coesão, coerência, conectivos, ironia e ambiguidade. Dia 5: reescrita e as 20 questões. Meta: pelo menos 16 acertos em 20; se ficar abaixo, descubra se os erros foram de interpretação, inferência, conectivos ou equivalência de sentido. Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO PASSO
O tema "semântica e significação das palavras" já foi tratado nos Módulos 3 e 12. O Módulo 17 do painel é a revisão geral e o simulado de Português, no padrão do edital (15 questões), que fecha o Bloco I. Se você enviar o material de semântica novamente, ele entra como reforço dentro do Módulo 17.
Marque este bloco como concluído para fechar o Módulo 16.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'De acordo com o texto, a leitura:',
   '{"A":"Consiste exclusivamente em reconhecer palavras e seus significados isolados.","B":"Dispensa a análise das intenções do autor.","C":"Envolve a construção de sentidos a partir das informações apresentadas.","D":"Permite qualquer interpretação, independentemente do conteúdo.","E":"Deve produzir obrigatoriamente a mesma compreensão em todos os leitores."}'::jsonb,
   'C', 'O texto afirma que ler exige estabelecer relações, reconhecer intenções e construir sentidos: a leitura vai além da decodificação.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A expressão “Por isso” estabelece, no contexto, uma relação de:',
   '{"A":"Oposição.","B":"Conclusão.","C":"Comparação.","D":"Concessão.","E":"Alternância."}'::jsonb,
   'B', '"Por isso" introduz uma conclusão decorrente da informação anterior.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'É correto inferir do texto que:',
   '{"A":"Toda interpretação individual é necessariamente correta.","B":"Leitores diferentes podem perceber aspectos distintos de um mesmo texto.","C":"A interpretação depende exclusivamente da opinião pessoal.","D":"A leitura deve ignorar as informações explícitas.","E":"A compreensão textual dispensa o contexto."}'::jsonb,
   'B', 'O texto diz que duas pessoas podem perceber aspectos diferentes, mas que a interpretação precisa de apoio no texto.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A expressão “Uma leitura consistente precisa encontrar apoio nos elementos do próprio texto” significa que:',
   '{"A":"O leitor deve evitar qualquer interpretação.","B":"A interpretação deve ser sustentada por informações textuais.","C":"O conhecimento pessoal deve substituir o texto.","D":"Todos os leitores devem apresentar opiniões idênticas.","E":"A leitura deve considerar apenas o significado literal das palavras."}'::jsonb,
   'B', 'As conclusões precisam ser justificáveis pelo texto, o que não exige que todos interpretem de modo idêntico.'),

  ((select id from b_x2), 5, 'Língua Portuguesa',
   'A ideia central do texto é:',
   '{"A":"A implantação de sistemas eletrônicos eliminou todos os problemas do atendimento.","B":"A rapidez é o único critério necessário para avaliar um serviço.","C":"A eficiência dos serviços eletrônicos depende de outros fatores além da velocidade.","D":"Os sistemas eletrônicos devem ser abandonados pelas instituições.","E":"A estabilidade das ferramentas é irrelevante para o atendimento."}'::jsonb,
   'C', 'O texto reconhece os ganhos de rapidez, mas afirma que a eficiência depende de clareza, estabilidade e acessibilidade.'),
  ((select id from b_x2), 6, 'Língua Portuguesa',
   'A expressão “Isso, entretanto” introduz uma ideia de:',
   '{"A":"Adição.","B":"Oposição.","C":"Explicação.","D":"Finalidade.","E":"Consequência."}'::jsonb,
   'B', '"Entretanto" opõe a melhoria da rapidez à permanência de outros problemas.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'No trecho “Isso, entretanto, não significa que todos os problemas tenham sido resolvidos”, a palavra “Isso” retoma:',
   '{"A":"Apenas a estabilidade das ferramentas.","B":"A implantação dos sistemas eletrônicos e os ganhos de rapidez mencionados anteriormente.","C":"A ausência de orientações.","D":"A impossibilidade de acesso por usuários.","E":"Somente a redução das filas."}'::jsonb,
   'B', 'O demonstrativo retoma a informação anterior: a implantação dos sistemas e a maior rapidez das atividades.'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'De acordo com o texto, é correto afirmar que:',
   '{"A":"Todos os usuários conseguem utilizar os sistemas eletrônicos.","B":"A rapidez dos procedimentos garante a qualidade do serviço.","C":"A eficiência também depende de orientações claras e acesso adequado.","D":"A implantação de sistemas eletrônicos sempre provoca problemas.","E":"Os procedimentos eletrônicos são necessariamente instáveis."}'::jsonb,
   'C', 'O texto afirma que a eficiência depende também de orientações claras, estabilidade e possibilidade de acesso.'),

  ((select id from b_x3), 9, 'Língua Portuguesa',
   'O texto apresenta como ideia principal:',
   '{"A":"A necessidade de abandonar completamente o uso do celular.","B":"A impossibilidade de estudar quando se trabalha.","C":"A importância da organização do tempo para a realização de atividades.","D":"A necessidade de estudar durante várias horas seguidas.","E":"A ideia de que somente pessoas com muito tempo livre conseguem estudar."}'::jsonb,
   'C', 'Pedro passou a organizar o tempo que já tinha: a ideia central é a organização do tempo.'),
  ((select id from b_x3), 10, 'Língua Portuguesa',
   'A expressão “A partir dessa constatação” indica:',
   '{"A":"Uma consequência relacionada à percepção de Pedro.","B":"Uma oposição entre duas situações.","C":"Uma comparação entre pessoas.","D":"Uma dúvida do personagem.","E":"Uma explicação sobre o funcionamento do celular."}'::jsonb,
   'A', 'A reorganização da rotina decorreu da percepção de que havia tempo sem finalidade específica.'),
  ((select id from b_x3), 11, 'Língua Portuguesa',
   'É possível inferir que Pedro:',
   '{"A":"Não tinha nenhuma atividade durante o dia.","B":"Percebeu que parte do tempo era utilizada sem planejamento.","C":"Passou a ter mais horas disponíveis diariamente.","D":"Abandonou todas as atividades de lazer.","E":"Não conseguiu manter a nova rotina."}'::jsonb,
   'B', 'Passava várias horas no celular sem finalidade específica: parte do tempo não era planejada. As demais extrapolam o texto.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'A expressão “apenas começou a utilizar melhor o tempo” indica que:',
   '{"A":"A quantidade de horas do dia aumentou.","B":"O personagem deixou de realizar suas atividades profissionais.","C":"A mudança ocorreu na organização do tempo, e não em sua quantidade.","D":"O personagem passou a estudar durante todo o dia.","E":"A leitura substituiu completamente o uso do celular."}'::jsonb,
   'C', 'O texto afirma que ele não passou a dispor de mais horas: mudou a maneira de usar o tempo.'),

  ((select id from b_x4), 13, 'Língua Portuguesa',
   'O ponto de vista defendido no texto é que:',
   '{"A":"Toda regra administrativa prejudica o cidadão.","B":"A burocracia deve ser eliminada em qualquer situação.","C":"Procedimentos formais podem ser úteis, desde que sejam proporcionais e transparentes.","D":"A administração pública deve funcionar sem critérios.","E":"A criação de exigências é sempre necessária."}'::jsonb,
   'C', 'O autor não defende eliminar regras: procedimentos formais podem proteger os cidadãos quando proporcionais e transparentes.'),
  ((select id from b_x4), 14, 'Língua Portuguesa',
   'A expressão “desde que” estabelece uma relação de:',
   '{"A":"Causa.","B":"Condição.","C":"Conclusão.","D":"Comparação.","E":"Consequência."}'::jsonb,
   'B', '"Desde que" introduz uma condição.'),
  ((select id from b_x4), 15, 'Língua Portuguesa',
   'No trecho “O problema não está necessariamente na existência de regras”, o autor procura:',
   '{"A":"Defender a eliminação de todos os procedimentos.","B":"Distinguir a existência de regras de sua aplicação inadequada.","C":"Afirmar que as regras são sempre desnecessárias.","D":"Demonstrar que a transparência prejudica a administração.","E":"Apresentar uma contradição sem solução."}'::jsonb,
   'B', 'O problema, segundo o autor, está nas exigências desnecessárias, na falta de clareza e na ausência de critérios uniformes.'),
  ((select id from b_x4), 16, 'Língua Portuguesa',
   'A palavra “necessariamente” contribui para o sentido de:',
   '{"A":"Certeza absoluta.","B":"Negação definitiva.","C":"Ressalva, indicando que a existência de regras não é, por si só, o problema.","D":"Comparação entre regras.","E":"Finalidade administrativa."}'::jsonb,
   'C', '"Não... necessariamente" evita afirmação absoluta: o problema nem sempre está na existência de regras.'),

  ((select id from b_x5), 17, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um exemplo de pressuposto.',
   '{"A":"João talvez participe da reunião.","B":"João voltou a estudar para o concurso.","C":"João poderia estudar amanhã.","D":"João pretende estudar mais.","E":"João estuda diariamente."}'::jsonb,
   'B', '"Voltou a" pressupõe que João já estudava antes.'),
  ((select id from b_x5), 18, 'Língua Portuguesa',
   'Na frase “Que atendimento maravilhoso: esperei apenas três horas para ser atendido!”, considerando o contexto de crítica à demora, ocorre:',
   '{"A":"Linguagem exclusivamente denotativa.","B":"Ironia.","C":"Comparação.","D":"Eufemismo.","E":"Personificação."}'::jsonb,
   'B', 'O elogio aparente a um atendimento demorado revela crítica: ironia.'),
  ((select id from b_x5), 19, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta ambiguidade.',
   '{"A":"O servidor entregou o documento ao diretor.","B":"A comissão publicou o resultado ontem.","C":"Maria encontrou Ana em sua casa.","D":"Os candidatos chegaram cedo ao local da prova.","E":"O diretor analisou cuidadosamente o relatório."}'::jsonb,
   'C', '"Sua casa" pode ser a de Maria ou a de Ana.'),
  ((select id from b_x5), 20, 'Língua Portuguesa',
   'Leia: “Nem todos os candidatos conseguiram concluir a prova no tempo previsto.” Assinale a alternativa que mantém o sentido do trecho.',
   '{"A":"Nenhum candidato conseguiu concluir a prova.","B":"Todos os candidatos conseguiram concluir a prova.","C":"Alguns candidatos não conseguiram concluir a prova.","D":"Todos os candidatos foram eliminados.","E":"A maioria dos candidatos concluiu a prova, obrigatoriamente."}'::jsonb,
   'C', '"Nem todos" = não foram todos: ao menos alguns não concluíram. Não se pode concluir que nenhum terminou nem que a maioria terminou.'),

  ((select id from b_x6), 21, 'Língua Portuguesa',
   'A ideia central do texto é:',
   '{"A":"A tecnologia piora todos os serviços públicos.","B":"A tecnologia pode melhorar os serviços públicos, mas deve vir acompanhada de inclusão e orientação.","C":"Os serviços presenciais devem ser extintos.","D":"A velocidade é o único critério de eficiência.","E":"Não existem dificuldades de acesso aos serviços digitais."}'::jsonb,
   'B', 'O autor reconhece benefícios, mas defende inclusão e orientação para não ampliar desigualdades.'),
  ((select id from b_x6), 22, 'Língua Portuguesa',
   'No segundo parágrafo, “Entretanto” estabelece uma relação de:',
   '{"A":"Adição.","B":"Oposição.","C":"Conclusão.","D":"Causa.","E":"Finalidade."}'::jsonb,
   'B', 'Opõe os benefícios da modernização à permanência de dificuldades de acesso.'),
  ((select id from b_x6), 23, 'Língua Portuguesa',
   'A expressão “Por essa razão”, no quarto parágrafo, retoma:',
   '{"A":"Os benefícios da redução de etapas burocráticas.","B":"As dificuldades de acesso enfrentadas por parte da população.","C":"A velocidade dos procedimentos.","D":"O acompanhamento de solicitações sem sair de casa.","E":"A existência de políticas de inclusão."}'::jsonb,
   'B', 'A conclusão sobre a eficiência decorre dos obstáculos descritos antes: falta de equipamentos, conexão limitada e ausência de conhecimentos.'),
  ((select id from b_x6), 24, 'Língua Portuguesa',
   'O ponto de vista do autor é:',
   '{"A":"Contrário a qualquer uso de tecnologia nos serviços públicos.","B":"Favorável à modernização, mas contrário à substituição que ignore as dificuldades de acesso de certos grupos.","C":"Favorável à eliminação do atendimento presencial.","D":"Indiferente à inclusão dos usuários.","E":"Favorável a que a velocidade seja o único critério."}'::jsonb,
   'B', 'O texto reconhece benefícios evidentes e alerta para o risco de exclusão.'),
  ((select id from b_x6), 25, 'Língua Portuguesa',
   'No trecho “Para essas pessoas, a substituição integral do atendimento presencial por canais digitais pode representar uma nova barreira”, a expressão “essas pessoas” retoma:',
   '{"A":"Os cidadãos em geral.","B":"A parcela da população com dificuldades de acesso.","C":"Os servidores públicos.","D":"As instituições.","E":"Os usuários que acompanham solicitações em casa."}'::jsonb,
   'B', 'O parágrafo anterior fala da parte da população com obstáculos de equipamentos, conexão ou conhecimento.'),
  ((select id from b_x6), 26, 'Língua Portuguesa',
   'Em “aquilo que deveria facilitar o atendimento corre o risco de ampliar desigualdades”, a expressão “aquilo que deveria facilitar o atendimento” refere-se:',
   '{"A":"Às desigualdades.","B":"À tecnologia.","C":"Às políticas de inclusão.","D":"Ao atendimento presencial.","E":"À burocracia."}'::jsonb,
   'B', 'Sem as medidas de inclusão e orientação, a tecnologia, que deveria facilitar, pode ampliar desigualdades.'),
  ((select id from b_x6), 27, 'Língua Portuguesa',
   'Infere-se do texto que:',
   '{"A":"A tecnologia, isoladamente, não garante a inclusão de todos os usuários.","B":"Toda a população tem equipamentos e conexão adequados.","C":"O atendimento presencial é sempre melhor que o digital.","D":"A tecnologia sempre amplia desigualdades.","E":"A burocracia aumentou com a digitalização."}'::jsonb,
   'A', 'O texto afirma que a modernização "não elimina, por si só" as dificuldades de acesso. As demais usam absolutos ou extrapolam.'),
  ((select id from b_x6), 28, 'Língua Portuguesa',
   'Em “benefícios evidentes”, a palavra “evidentes” indica benefícios:',
   '{"A":"Duvidosos.","B":"Claros, facilmente reconhecíveis.","C":"Restritos a poucos usuários.","D":"Que só ocorrerão no futuro.","E":"Ocultos."}'::jsonb,
   'B', '"Evidente" = claro, manifesto.'),
  ((select id from b_x6), 29, 'Língua Portuguesa',
   'Assinale a alternativa que NÃO está de acordo com o texto.',
   '{"A":"A modernização trouxe redução de etapas burocráticas.","B":"É possível acompanhar solicitações sem sair de casa.","C":"A substituição integral do atendimento presencial pode ser uma barreira para parte da população.","D":"A tecnologia elimina, por si só, todas as dificuldades de acesso aos serviços.","E":"A eficiência deve considerar também o atendimento a diferentes grupos sociais."}'::jsonb,
   'D', 'O texto afirma o contrário: a modernização não elimina, por si só, todas as dificuldades de acesso.'),
  ((select id from b_x6), 30, 'Língua Portuguesa',
   'Quanto à organização do texto, é correto afirmar que:',
   '{"A":"O primeiro parágrafo apresenta a transformação provocada pelas ferramentas digitais, e o último indica condição e risco da modernização.","B":"O segundo parágrafo apresenta apenas as dificuldades, sem benefícios.","C":"O terceiro parágrafo defende a eliminação do atendimento presencial.","D":"O quarto parágrafo critica o uso da tecnologia.","E":"O último parágrafo contradiz a ideia central."}'::jsonb,
   'A', 'O 1º parágrafo apresenta a mudança; o último retoma a ideia central, com condição ("quando acompanhada...") e risco ("sem essas medidas...").'),

  ((select id from b_x7), 31, 'Língua Portuguesa',
   'Em “Maria deixou de estudar à noite”, o pressuposto é:',
   '{"A":"Maria nunca estudou.","B":"Maria estudava à noite antes.","C":"Maria estuda à noite atualmente.","D":"Maria vai estudar de dia.","E":"Maria terminou os estudos."}'::jsonb,
   'B', '"Deixar de" pressupõe que a ação ocorria antes.'),
  ((select id from b_x7), 32, 'Língua Portuguesa',
   'Assinale a alternativa que mantém o sentido de “Embora estivesse cansado, continuou estudando.”',
   '{"A":"Porque estava cansado, continuou estudando.","B":"Apesar de estar cansado, continuou estudando.","C":"Como estava cansado, parou de estudar.","D":"Se estivesse cansado, continuaria estudando.","E":"Estava cansado, portanto continuou estudando."}'::jsonb,
   'B', '"Apesar de" mantém a concessão. As demais mudam a relação de sentido (causa, condição, conclusão).'),
  ((select id from b_x7), 33, 'Língua Portuguesa',
   'A frase “Poucos servidores compareceram” equivale a:',
   '{"A":"Nenhum servidor compareceu.","B":"Todos os servidores compareceram.","C":"Compareceu um pequeno número de servidores.","D":"A maioria dos servidores compareceu.","E":"Os servidores não foram convocados."}'::jsonb,
   'C', '"Poucos" indica pequena quantidade, não ausência (nenhum) nem totalidade.'),
  ((select id from b_x7), 34, 'Língua Portuguesa',
   'Em “Uma pesquisa apontou aumento de 30% no uso de serviços digitais”, o recurso argumentativo predominante é:',
   '{"A":"Dados estatísticos.","B":"Analogia.","C":"Ironia.","D":"Exemplificação com caso individual.","E":"Personificação."}'::jsonb,
   'A', 'O argumento se apoia em números de uma pesquisa: dados estatísticos.'),
  ((select id from b_x7), 35, 'Língua Portuguesa',
   'Diálogo: — Você gostou da apresentação? — O cenário estava muito bonito. A resposta pode subentender:',
   '{"A":"Elogio total à apresentação.","B":"Reserva quanto à apresentação em si.","C":"Que o cenário estava feio.","D":"Que a pessoa não viu a apresentação.","E":"Que a apresentação foi o ponto alto."}'::jsonb,
   'B', 'Ao elogiar apenas o cenário, sugere-se (subentende-se) que a apresentação não foi elogiável. É inferência pelo contexto.'),
  ((select id from b_x7), 36, 'Língua Portuguesa',
   'Em “Segundo o especialista consultado, a reforma é inadequada”, a opinião sobre a reforma:',
   '{"A":"É necessariamente do autor do texto.","B":"É atribuída ao especialista.","C":"É um fato comprovado.","D":"É de domínio público.","E":"É uma pergunta."}'::jsonb,
   'B', '"Segundo o especialista" atribui a avaliação a ele; não se pode afirmar que seja do autor.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
