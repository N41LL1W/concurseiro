-- TJSP — Bloco I (Língua Portuguesa) — Módulo 11: interpretação de textos, compreensão textual, tipologia e gêneros textuais.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 11 (Módulo 11).
delete from days where track = 'tjsp' and week = 101 and day_number = 11;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 11, 'Interpretação de textos, compreensão textual, tipologia e gêneros textuais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Compreensão × interpretação, informação explícita e implícita, pressuposto, subentendido e inferência', 30, $$POR QUE ESTE MÓDULO IMPORTA
A interpretação de textos aparece com frequência nas provas. Não basta entender o assunto geral: é preciso identificar informações explícitas e implícitas, reconhecer a intenção do autor, perceber relações entre ideias e evitar alternativas que distorcem o texto.

COMPREENSÃO × INTERPRETAÇÃO
Compreensão textual: identificar o que está escrito expressamente. Interpretação textual: entender o que o texto permite concluir, considerando as informações, o contexto e as relações entre as ideias.
Texto: "Apesar da chuva intensa, os servidores chegaram ao trabalho no horário previsto. A administração, entretanto, decidiu adiar o atendimento externo para evitar transtornos aos cidadãos." Pergunta 1: os servidores chegaram atrasados? Não — o texto afirma que chegaram no horário previsto (compreensão). Pergunta 2: por que a administração adiou o atendimento externo? Para evitar transtornos aos cidadãos (informação expressa). Pergunta 3: é possível concluir que as condições climáticas influenciaram a decisão? Sim — a chuva intensa e a justificativa apresentada permitem essa conclusão (interpretação).
Comandos frequentes: "De acordo com o texto...", "Segundo as informações apresentadas...", "Infere-se do texto que...", "É correto concluir que...", "Depreende-se da leitura...", "O texto permite afirmar que...", "A ideia central do texto é...". Com "infere-se", "conclui-se" ou "depreende-se", em geral é preciso ir além da simples localização de uma frase.

INFORMAÇÃO EXPLÍCITA E IMPLÍCITA
Explícita: aparece diretamente ("O atendimento ao público será realizado das 12h às 18h."). Implícita: não aparece diretamente, mas é identificada por pistas textuais. "Quando chegou ao fórum, Carlos percebeu que as portas já estavam fechadas. Consultou o relógio e suspirou." — é possível inferir que provavelmente chegou depois do horário de funcionamento; o texto não afirma isso expressamente.

PRESSUPOSTO
Informação implícita que decorre de determinada palavra ou construção. "Maria voltou a estudar." (já estudava antes). "João parou de fumar." (fumava antes). "Ana continua trabalhando." (já trabalhava). "Pedro começou a estudar." (não estudava antes, ou não estava estudando até então). "Até o diretor compareceu." (a presença era inesperada ou digna de destaque). "Finalmente, o processo foi concluído." (a conclusão era esperada ou demorou a acontecer). Palavras como continuar, voltar, parar, ainda, novamente e finalmente frequentemente carregam pressupostos.

SUBENTENDIDO
Depende mais do contexto e da intenção comunicativa. "Está muito frio aqui, não está?" — pode ser só um comentário sobre a temperatura ou uma sugestão para fechar a janela. Diferença: pressuposto está associado a uma expressão linguística; subentendido é sugerido pelo contexto e pela situação de comunicação.

INFERÊNCIA
Conclusão com base nas informações fornecidas; precisa estar apoiada no texto, e não na opinião pessoal do candidato. Exemplo: "O número de processos eletrônicos aumentou nos últimos anos. Com isso, tornou-se necessário investir na capacitação dos servidores e na atualização dos sistemas utilizados pelo tribunal." Pode-se inferir que o aumento dos processos eletrônicos trouxe novas demandas administrativas. Não se pode inferir que a informatização eliminou a necessidade de servidores, que os sistemas são necessariamente ineficientes, que todos os servidores têm dificuldade com tecnologia ou que o tribunal pretende abandonar os processos eletrônicos.
Regra de ouro: a pergunta não é "isso poderia acontecer?", e sim "o texto permite afirmar isso?".$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Ideia central, tema, tópico frasal e finalidade', 20, $$TEMA E IDEIA CENTRAL
Tema: assunto geral. Ideia central: o que o autor afirma principalmente sobre esse assunto. Exemplo: "A digitalização dos serviços públicos tem facilitado o acesso dos cidadãos a diferentes procedimentos administrativos. Entretanto, a modernização tecnológica precisa ser acompanhada de medidas que garantam a inclusão de pessoas com dificuldades de acesso à internet." Tema: digitalização dos serviços públicos. Ideia central: a digitalização facilita o acesso, mas deve ser acompanhada de medidas de inclusão. A ideia central costuma reunir o assunto e a posição principal do autor.
Como identificar: 1) leia o texto inteiro; 2) identifique o assunto que se repete; 3) observe o que o autor afirma sobre ele; 4) separe ideias principais de exemplos e detalhes; 5) escolha a alternativa que representa o conjunto do texto. Armadilha: uma alternativa pode trazer uma informação verdadeira, mas secundária; ela não representa a ideia central.

TÓPICO FRASAL
Frase que apresenta a ideia principal de um parágrafo; geralmente no início, mas pode estar no meio ou no fim. "A leitura é fundamental para o desenvolvimento intelectual. Por meio dela, o indivíduo amplia seu vocabulário, desenvolve o pensamento crítico e entra em contato com diferentes formas de compreender a realidade." O tópico frasal é a primeira frase; as seguintes a desenvolvem.
Formas de desenvolvimento do parágrafo: enumeração (vários elementos de uma mesma ideia), exemplificação, comparação, causa e consequência, definição e contraste. A banca pode perguntar como o parágrafo foi desenvolvido.

FINALIDADE E INTENÇÃO COMUNICATIVA
Todo texto tem finalidade: informar (notícia sobre alteração no funcionamento de um órgão), convencer (artigo defendendo uma proposta), orientar (manual de procedimento), criticar (texto que aponta problemas de uma política pública), narrar (relato de acontecimentos), explicar (texto didático), divulgar (anúncio de serviço ou evento). Cuidado: o assunto não é necessariamente a finalidade. Um texto sobre educação pode ter como finalidade convencer o leitor de que uma mudança é necessária.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Argumentação: tese, argumentos, fato × opinião e estratégias argumentativas', 25, $$TESE, ARGUMENTO E CONCLUSÃO
Em textos argumentativos: tese é a posição principal defendida; argumento é a justificativa que sustenta a tese; conclusão é o fechamento do raciocínio (retoma a tese ou apresenta uma consequência). Exemplo: "A ampliação das bibliotecas públicas deve ser considerada uma prioridade. Esses espaços oferecem acesso gratuito à leitura, favorecem a formação cultural e contribuem para reduzir desigualdades educacionais. Portanto, investir em bibliotecas representa um compromisso com a democratização do conhecimento." Tese: a ampliação das bibliotecas deve ser prioridade. Argumentos: acesso gratuito à leitura, formação cultural, redução de desigualdades. Conclusão: investir em bibliotecas democratiza o conhecimento.

FATO E OPINIÃO
Fato: informação verificável objetivamente. Opinião: avaliação, julgamento ou posicionamento. "O tribunal publicou o edital em março." (fato, se confirmado documentalmente) × "O edital foi publicado em um momento inadequado." (opinião). Uma opinião pode vir em forma aparentemente objetiva: "É indispensável que o atendimento seja humanizado." — "é indispensável" revela posicionamento.
Marcas de opinião: é necessário, é fundamental, é lamentável, infelizmente, felizmente, é evidente, deve-se, é inadmissível, sem dúvida.

ESTRATÉGIAS ARGUMENTATIVAS
Exemplificação: casos concretos ("Hospitais e escolas já adotaram o sistema."). Dados estatísticos: números e pesquisas ("O levantamento apontou crescimento de 20%."). Argumento de autoridade: cita especialistas ou instituições ("Segundo pesquisadores da área..."). Comparação ("Diferentemente do modelo anterior..."). Causa e consequência ("A falta de planejamento provocou atrasos."). Contraste ("Embora tenha vantagens, o sistema apresenta limitações."). Analogia: explica algo por meio de situação semelhante ("A organização funciona como uma engrenagem.").
Atenção: a presença de números não significa que o argumento seja verdadeiro ou suficiente. A questão pode perguntar qual recurso foi utilizado; observe a função do trecho.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Coesão, coerência e conectivos', 20, $$COESÃO
Ligação entre palavras, frases, orações e parágrafos; evita que o texto pareça uma sequência de frases desconectadas. Principal mecanismo: substituição por pronomes ou expressões equivalentes — "O servidor recebeu o processo. Ele deverá analisá-lo até sexta-feira." ("ele" retoma "o servidor"; "-lo" retoma "o processo"). Anáfora: retoma o que já apareceu ("A administração publicou uma nova norma. Essa medida deverá ser observada por todos os servidores."). Catáfora: antecipa o que virá ("Só desejo uma coisa: que todos sejam aprovados." — "uma coisa" antecipa a informação depois dos dois-pontos). Elipse: termo omitido, recuperável pelo contexto ("João estudou Português; Maria, Matemática."). Substituição lexical: "O tribunal publicou o edital. A instituição também divulgou o cronograma." Armadilha: nem toda palavra parecida tem o mesmo significado; a substituição precisa preservar o sentido no contexto.

COERÊNCIA
Organização lógica das ideias: informações compatíveis entre si, raciocínio compreensível. Incoerente: "O atendimento foi suspenso durante todo o dia. Por isso, todos os cidadãos foram atendidos normalmente naquele mesmo período." Coerente: "O atendimento foi suspenso durante todo o dia. Por isso, os cidadãos precisaram retornar em outra data." Coesão: ligação linguística (pronomes, conjunções, substituições), ligada à organização formal. Coerência: relação lógica e compatibilidade das ideias, ligada à construção do significado. Um texto pode ter conectivos corretos e ser incoerente.

CONECTIVOS E RELAÇÕES DE SENTIDO
Adição: e, também, além disso, bem como. Oposição: mas, porém, contudo, entretanto. Conclusão: portanto, logo, assim, por conseguinte. Explicação: porque, pois, que. Causa: porque, visto que, já que, uma vez que. Consequência: de modo que, de forma que, tanto que. Concessão: embora, ainda que, mesmo que, apesar de. Condição: se, caso, desde que, contanto que. Finalidade: para que, a fim de que. Comparação: como, tal qual, assim como. Proporção: à medida que, à proporção que. Tempo: quando, enquanto, assim que, depois que.
Exemplos: oposição — "O servidor estava preparado, mas não conseguiu concluir a tarefa." Concessão — "Embora estivesse preparado, o servidor não conseguiu concluir a tarefa." Causa e consequência — "Como o sistema apresentou falhas, o atendimento foi interrompido." Condição — "Se o candidato estudar regularmente, terá melhores condições de realizar a prova." Finalidade — "O órgão atualizou os equipamentos para que os servidores pudessem trabalhar com mais eficiência." Não memorize só o significado isolado: observe a relação entre as orações.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Tipos textuais, gêneros textuais e linguagem verbal, não verbal e mista', 30, $$TIPOS TEXTUAIS
Estruturas linguísticas que organizam o conteúdo: narração, descrição, dissertação (expositiva ou argumentativa) e injunção. Um mesmo texto pode misturar tipos, mas costuma haver um predominante.
Narração: acontecimentos reais ou fictícios em sequência temporal; narrador, personagens, enredo, tempo, espaço e conflito; verbos de ação e mudança. "Ao chegar ao fórum, Pedro percebeu que havia esquecido os documentos em casa. Retornou rapidamente, mas, ao chegar novamente, descobriu que o atendimento já havia terminado." Pergunta típica: qual é a sequência de acontecimentos?
Descrição: características de pessoas, objetos, lugares, ambientes ou situações; adjetivos, verbos de estado (ser, estar), detalhes. "A sala era ampla, iluminada e silenciosa. As paredes claras contrastavam com os móveis escuros." Pode ser objetiva (direta) ou subjetiva (impressões e avaliações).
Dissertação: desenvolve ideias. Expositiva: apresenta e explica informações ("A administração pública brasileira é organizada por diferentes órgãos e entidades, que desempenham funções específicas na execução das atividades estatais."). Argumentativa: apresenta tese e argumentos ("A modernização dos serviços públicos deve ser acompanhada de investimentos na capacitação dos servidores, pois a tecnologia, isoladamente, não garante um atendimento eficiente.").
Injunção: orienta o leitor a realizar uma ação; manuais, receitas, regulamentos, instruções, editais, procedimentos; verbos no imperativo ou com valor de orientação. "Preencha o formulário, anexe os documentos exigidos e encaminhe a solicitação pelo sistema eletrônico."
Memorização: narração = contar; descrição = caracterizar; exposição = explicar; argumentação = defender; injunção = orientar.

GÊNEROS TEXTUAIS
Formas concretas de comunicação usadas em situações sociais: notícia, reportagem, artigo de opinião, crônica, editorial, carta, e-mail, memorando, relatório, requerimento, receita, manual, propaganda, entrevista. Tipo = estrutura predominante; gênero = forma social de comunicação. Uma notícia é um gênero que costuma ter predominância narrativa e expositiva.
Notícia: informa sobre acontecimentos; linguagem geralmente objetiva; o que ocorreu, quando, onde, com quem. Reportagem: aprofunda um assunto, com entrevistas, dados, contextualização, depoimentos. Artigo de opinião: posição de um autor, com tese, argumentos e linguagem persuasiva. Editorial: posicionamento institucional do veículo de comunicação, e não necessariamente de um autor identificado. Crônica: texto breve sobre situações cotidianas, com humor, ironia, reflexão ou crítica social. Charge: imagem e texto para criticar ou comentar situações sociais, políticas ou culturais, geralmente dependendo do contexto histórico ou social. Cartum: também usa humor e imagem, mas costuma tratar de situações mais universais. Propaganda: divulga ideia, produto, serviço ou comportamento; linguagem persuasiva, imagens, slogans, imperativos, recursos emocionais. Relatório: informações organizadas sobre atividades, resultados ou procedimentos (descritivo, expositivo ou analítico).

LINGUAGEM VERBAL, NÃO VERBAL E MISTA
Verbal: palavras, faladas ou escritas (notícia, conversa, comunicado, livro). Não verbal: placas, sinais de trânsito, fotografias, gestos, símbolos, imagens. Mista: combina as duas (histórias em quadrinhos, charges, cartazes, anúncios, infográficos). Em questões com imagem e texto, a imagem também participa da construção do significado.$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Armadilhas da banca e método passo a passo', 15, $$ARMADILHAS FREQUENTES
Alternativas que extrapolam o texto: texto "A implantação do sistema eletrônico reduziu o tempo médio de tramitação dos processos." × alternativa "eliminou todos os atrasos processuais" (errada: reduziu o tempo médio; não eliminou todos os atrasos).
Generalização indevida: o texto apresenta uma situação limitada e a alternativa a transforma em regra absoluta. Atenção a todos, nenhum, sempre, nunca, exclusivamente, necessariamente, apenas: não tornam a alternativa automaticamente errada, mas exigem conferência.
Inversão de sentido: "A falta de planejamento provocou atrasos" × "Os atrasos provocaram a falta de planejamento" (relação invertida).
Opinião do autor × opinião de terceiros: "Segundo os especialistas consultados, a medida pode trazer benefícios, embora ainda existam dúvidas sobre sua eficácia." Não se pode afirmar que o autor considera a medida comprovadamente eficaz: o texto relata a posição dos especialistas e apresenta ressalvas.
Troca de conectivos: "Embora estivesse cansado, continuou estudando." (concessão) × "Porque estava cansado, interrompeu os estudos." (causa). Em reescrita, a palavra precisa manter a relação semântica, não só ser gramaticalmente correta.

MÉTODO PASSO A PASSO
1) Leia o texto inteiro, sem responder de imediato. 2) Identifique o assunto principal. 3) Descubra a posição ou a finalidade do autor. 4) Observe palavras de oposição, causa, consequência e conclusão. 5) Identifique pronomes e expressões que retomam informações. 6) Leia o comando com atenção. 7) Volte ao trecho que fundamenta a resposta. 8) Elimine alternativas que exageram, generalizam ou distorcem o texto.
Técnica de eliminação: se uma alternativa diz algo que o texto não afirma nem permite inferir, elimine-a. Se estiver parcialmente correta mas acrescentar uma conclusão indevida, elimine-a também.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Texto-base — Questões 1 a 5', 8,
    $$Texto-base: "A tecnologia modificou profundamente a maneira como os serviços públicos são prestados. Processos que antes exigiam deslocamentos e longas esperas podem, atualmente, ser realizados por meio de plataformas digitais. Essa transformação, entretanto, não elimina todos os desafios da administração pública. Parte da população ainda enfrenta dificuldades para acessar a internet ou utilizar ferramentas digitais. Por essa razão, a modernização dos serviços precisa ser acompanhada de políticas que garantam atendimento adequado a todos os cidadãos. A eficiência administrativa, portanto, não deve ser medida apenas pela velocidade dos procedimentos, mas também pela capacidade de atender às necessidades da população."$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Pressupostos, inferência e argumentação', 8, $$Cada questão traz o seu texto no enunciado.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Coesão, coerência e conectivos', 8, $$Identifique retomadas e relações lógicas.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Tipologia e gêneros textuais', 8, $$Tipo = estrutura predominante; gênero = forma social de comunicação.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras sobre pressuposto, subentendido, tópico frasal, estratégias argumentativas, gêneros e linguagem mista.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 12, 'Língua Portuguesa', 'revisao', 'Resumo, estratégia de revisão, desempenho e próximo passo', 8, $$O QUE VOCÊ PRECISA DOMINAR
Compreensão: informações expressas. Interpretação: conclusões autorizadas pelo texto. Pressuposto: implícito ligado a uma expressão linguística. Subentendido: sugerido pelo contexto. Ideia central: principal mensagem do texto. Tese: posição defendida. Argumento: justificativa da tese. Coesão: ligação entre os elementos. Coerência: organização lógica. Anáfora: retoma; catáfora: antecipa. Narração relata; descrição caracteriza; exposição explica; argumentação defende; injunção orienta. Gênero textual: forma concreta de comunicação.

ESTRATÉGIA DE REVISÃO (5 DIAS)
Dia 1: compreensão, interpretação, inferência e pressupostos. Dia 2: tese, argumentos, fato, opinião e finalidade. Dia 3: coesão, coerência e conectivos. Dia 4: tipos e gêneros textuais. Dia 5: refazer as questões sem consultar o gabarito e revisar os erros. Os erros entram automaticamente no caderno de erros do app.

COMO LER SEU DESEMPENHO
Nas 20 primeiras questões: 18 a 20, excelente domínio inicial; 15 a 17, bom, revise os erros; 12 a 14, intermediário, reforce conceitos; 8 a 11, revise os fundamentos; 0 a 7, retome a teoria. Faixas de referência para estudo, não previsão de desempenho na prova.

PRÓXIMO PASSO
Fim do Bloco I: faça um simulado de Português de 15 questões no padrão do edital (interpretação e gramática), usando os módulos 1 a 11. Depois, o curso segue para o Bloco II, Conhecimentos Específicos (Direito Penal).
Marque este bloco como concluído para fechar o Módulo 11.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'A ideia central do texto é:',
   '{"A":"A tecnologia tornou desnecessária a atuação dos servidores públicos.","B":"A digitalização dos serviços públicos deve ser acompanhada de medidas que garantam inclusão e atendimento adequado.","C":"A população não possui interesse em utilizar serviços digitais.","D":"A eficiência administrativa depende exclusivamente da velocidade dos procedimentos.","E":"Os serviços públicos presenciais devem ser completamente eliminados."}'::jsonb,
   'B', 'O texto afirma que a digitalização facilita os serviços, mas precisa vir com medidas de inclusão. As demais extrapolam ou contradizem o texto (o texto rejeita a velocidade como critério exclusivo).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'De acordo com o texto, é correto afirmar que:',
   '{"A":"Todos os cidadãos possuem facilidade para utilizar plataformas digitais.","B":"A tecnologia eliminou os desafios da administração pública.","C":"A digitalização pode facilitar procedimentos, mas ainda existem pessoas com dificuldades de acesso.","D":"Os serviços digitais são necessariamente menos eficientes que os presenciais.","E":"A administração pública deve abandonar as ferramentas digitais."}'::jsonb,
   'C', 'O texto reconhece os benefícios e destaca que parte da população tem dificuldades de acesso. As demais generalizam ou contradizem.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'No trecho “Essa transformação, entretanto, não elimina todos os desafios”, o termo “entretanto” estabelece relação de:',
   '{"A":"Adição.","B":"Conclusão.","C":"Explicação.","D":"Oposição.","E":"Finalidade."}'::jsonb,
   'D', '"Entretanto" é adversativa: opõe os benefícios da tecnologia à persistência de desafios.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A expressão “Por essa razão” introduz uma ideia de:',
   '{"A":"Consequência ou conclusão decorrente da informação anterior.","B":"Comparação entre duas situações.","C":"Contradição entre argumentos.","D":"Alternância de possibilidades.","E":"Condição necessária."}'::jsonb,
   'A', 'Como existem dificuldades de acesso, a modernização precisa vir com políticas de inclusão: consequência da informação anterior.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Infere-se do texto que:',
   '{"A":"A modernização administrativa deve considerar as diferentes condições de acesso da população.","B":"O atendimento presencial é sempre superior ao digital.","C":"A velocidade é o único critério de eficiência administrativa.","D":"A tecnologia deve ser evitada nos serviços públicos.","E":"As dificuldades digitais atingem todos os cidadãos da mesma maneira."}'::jsonb,
   'A', 'É a conclusão autorizada pelo texto. As demais usam absolutos ("sempre", "único", "todos") que o texto não afirma.'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Na frase “O servidor voltou a utilizar o sistema eletrônico”, pressupõe-se que:',
   '{"A":"O servidor nunca utilizou o sistema.","B":"O servidor já havia utilizado o sistema anteriormente.","C":"O sistema foi criado naquele momento.","D":"O servidor deixou definitivamente de trabalhar.","E":"O sistema foi substituído por outro."}'::jsonb,
   'B', 'O verbo "voltar" indica repetição: o servidor já usava o sistema antes.'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma opinião.',
   '{"A":"O edital foi publicado em dezembro.","B":"O concurso possui 100 vagas.","C":"A prova será aplicada em duas etapas.","D":"A nova regra representa um avanço importante para a administração.","E":"As inscrições foram encerradas na sexta-feira."}'::jsonb,
   'D', '"Representa um avanço importante" é uma avaliação. As demais são informações verificáveis (fatos).'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Leia: “A ampliação do transporte público é necessária, pois permite que mais pessoas tenham acesso ao trabalho, à educação e aos serviços essenciais.” A palavra “pois” introduz:',
   '{"A":"Uma oposição.","B":"Uma justificativa para a afirmação anterior.","C":"Uma condição.","D":"Uma conclusão contrária.","E":"Uma comparação."}'::jsonb,
   'B', '"Pois" explicativo: justifica por que a ampliação é necessária.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Leia: “Embora os equipamentos fossem modernos, o setor continuava apresentando dificuldades operacionais.” A oração introduzida por “Embora” expressa:',
   '{"A":"Causa.","B":"Finalidade.","C":"Concessão.","D":"Consequência.","E":"Condição."}'::jsonb,
   'C', '"Embora" é conjunção concessiva: apesar da modernidade dos equipamentos, as dificuldades continuavam.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Em um texto argumentativo, a tese corresponde:',
   '{"A":"Ao exemplo utilizado para ilustrar uma situação.","B":"À posição principal defendida pelo autor.","C":"À informação secundária do texto.","D":"À descrição física de um personagem.","E":"Ao acontecimento que inicia uma narrativa."}'::jsonb,
   'B', 'A tese é a posição principal que o autor pretende defender; exemplos e dados funcionam como argumentos.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Leia: “O tribunal publicou uma nova orientação administrativa. Essa determinação deverá ser observada por todos os setores.” A expressão “Essa determinação” retoma:',
   '{"A":"Todos os setores.","B":"A publicação.","C":"O tribunal.","D":"A nova orientação administrativa.","E":"Uma orientação futura não mencionada."}'::jsonb,
   'D', 'Coesão referencial anafórica: "essa determinação" retoma "uma nova orientação administrativa".'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta uma relação de causa e consequência.',
   '{"A":"Embora estivesse cansado, continuou trabalhando.","B":"O sistema apresentou falhas, por isso o atendimento foi interrompido.","C":"O servidor estudou e realizou os exercícios.","D":"O candidato poderá estudar Português ou Matemática.","E":"O atendimento foi organizado, mas permaneceu lento."}'::jsonb,
   'B', 'Falhas no sistema (causa) e interrupção do atendimento (consequência), ligadas por "por isso".'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Na frase “Se o candidato mantiver uma rotina de estudos, poderá melhorar seu desempenho”, o conectivo “Se” estabelece relação de:',
   '{"A":"Causa.","B":"Conclusão.","C":"Condição.","D":"Oposição.","E":"Comparação."}'::jsonb,
   'C', '"Se" introduz uma condição: manter a rotina de estudos.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta incoerência.',
   '{"A":"O servidor chegou cedo e iniciou suas atividades no horário previsto.","B":"O atendimento foi suspenso por falta de energia, razão pela qual os cidadãos precisaram retornar posteriormente.","C":"A equipe concluiu o trabalho antes do prazo e entregou o relatório no dia seguinte.","D":"O prédio permaneceu fechado durante todo o expediente, mas todos os cidadãos foram atendidos presencialmente em seu interior naquele mesmo período.","E":"O sistema foi atualizado para melhorar o desempenho das operações."}'::jsonb,
   'D', 'Contradição: o prédio fechado durante todo o expediente e, ao mesmo tempo, atendimento presencial em seu interior.'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Em “O candidato estudou bastante; portanto, estava mais preparado para a prova”, o termo “portanto” indica:',
   '{"A":"Conclusão.","B":"Oposição.","C":"Causa.","D":"Concessão.","E":"Finalidade."}'::jsonb,
   'A', '"Portanto" é conclusivo: introduz o resultado do que foi dito antes.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Leia: “Misture os ingredientes, acrescente água aos poucos e leve ao forno por aproximadamente 30 minutos.” O trecho apresenta predominância do tipo textual:',
   '{"A":"Narrativo.","B":"Descritivo.","C":"Dissertativo.","D":"Injuntivo.","E":"Argumentativo."}'::jsonb,
   'D', 'Instruções com verbos no imperativo: tipo injuntivo.'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Leia: “O prédio possuía amplas janelas, paredes claras e corredores silenciosos. Na entrada, uma recepção organizada recebia os visitantes.” Predomina o tipo textual:',
   '{"A":"Narrativo.","B":"Descritivo.","C":"Injuntivo.","D":"Argumentativo.","E":"Dialogal."}'::jsonb,
   'B', 'O trecho caracteriza o prédio e seus ambientes: descrição.'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Um texto que apresenta uma tese e utiliza argumentos para convencer o leitor caracteriza-se predominantemente como:',
   '{"A":"Narração.","B":"Descrição.","C":"Dissertação argumentativa.","D":"Injunção.","E":"Relato pessoal."}'::jsonb,
   'C', 'Tese + argumentos = dissertação argumentativa.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'A principal característica de um artigo de opinião é:',
   '{"A":"Apresentar exclusivamente instruções de uso.","B":"Relatar acontecimentos sem qualquer posicionamento.","C":"Defender um ponto de vista por meio de argumentos.","D":"Descrever detalhadamente um ambiente.","E":"Apresentar somente dados numéricos."}'::jsonb,
   'C', 'O artigo de opinião defende o posicionamento de um autor, sustentado por argumentos.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Assinale a alternativa correta sobre tipos e gêneros textuais.',
   '{"A":"Notícia e reportagem são tipos textuais, enquanto narração e descrição são gêneros.","B":"Os gêneros textuais são formas concretas de comunicação, enquanto os tipos textuais correspondem a estruturas linguísticas.","C":"Todo gênero textual apresenta exclusivamente uma única estrutura tipológica.","D":"Uma notícia não pode apresentar elementos narrativos.","E":"Um artigo de opinião não pode utilizar dados estatísticos."}'::jsonb,
   'B', 'Gênero = forma social de comunicação; tipo = estrutura linguística. A inverte os conceitos; C, D e E trazem absolutos incorretos.'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Na frase “João parou de fumar”, o pressuposto é:',
   '{"A":"João nunca fumou.","B":"João fumava antes.","C":"João fuma atualmente.","D":"João vai voltar a fumar.","E":"João não sabe fumar."}'::jsonb,
   'B', 'O verbo "parar de" pressupõe que a ação ocorria antes.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Em “Finalmente, o processo foi concluído”, o advérbio “finalmente” pressupõe que:',
   '{"A":"A conclusão era esperada ou demorou a acontecer.","B":"O processo nunca existiu.","C":"O processo foi arquivado.","D":"A conclusão era impossível.","E":"O processo foi concluído antes do previsto."}'::jsonb,
   'A', '"Finalmente" indica que a conclusão era aguardada ou demorou.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'Dita a alguém que está perto de uma janela aberta, a frase “Está muito frio aqui, não está?” pode sugerir:',
   '{"A":"Um pedido para fechar a janela.","B":"A previsão do tempo para o fim de semana.","C":"Um convite para viajar.","D":"Uma reclamação sobre o calor.","E":"Uma ordem para sair da sala."}'::jsonb,
   'A', 'É um subentendido: a intenção (pedir que feche a janela) é sugerida pelo contexto, sem estar escrita.'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Leia: “A leitura é fundamental para o desenvolvimento intelectual. Por meio dela, o indivíduo amplia seu vocabulário, desenvolve o pensamento crítico e entra em contato com diferentes formas de compreender a realidade.” O tópico frasal do parágrafo é:',
   '{"A":"“Por meio dela, o indivíduo amplia seu vocabulário”.","B":"“A leitura é fundamental para o desenvolvimento intelectual.”","C":"“Desenvolve o pensamento crítico”.","D":"“Entra em contato com diferentes formas de compreender a realidade”.","E":"Não há tópico frasal."}'::jsonb,
   'B', 'A primeira frase apresenta a ideia principal; as seguintes a desenvolvem.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Em “O levantamento apontou crescimento de 20% no número de atendimentos digitais”, o recurso argumentativo predominante é:',
   '{"A":"Dados estatísticos.","B":"Analogia.","C":"Argumento de autoridade.","D":"Exemplificação com caso individual.","E":"Ironia."}'::jsonb,
   'A', 'O uso de números e de levantamento caracteriza dados estatísticos.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Em “A organização de um tribunal funciona como uma engrenagem: se uma peça falha, todo o conjunto é afetado”, o recurso utilizado é:',
   '{"A":"Analogia.","B":"Dados estatísticos.","C":"Argumento de autoridade.","D":"Contraste.","E":"Enumeração."}'::jsonb,
   'A', 'Explica algo (o tribunal) por meio de uma situação semelhante (a engrenagem): analogia.'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Em “Segundo pesquisadores da área, a medida tende a reduzir o tempo de tramitação”, o recurso argumentativo é:',
   '{"A":"Argumento de autoridade.","B":"Comparação.","C":"Narração.","D":"Analogia.","E":"Descrição objetiva."}'::jsonb,
   'A', 'A citação de especialistas ("pesquisadores da área") é argumento de autoridade.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'O gênero que costuma aprofundar um tema, com entrevistas, dados e contextualização, é:',
   '{"A":"Notícia.","B":"Reportagem.","C":"Bilhete.","D":"Receita.","E":"Memorando."}'::jsonb,
   'B', 'A reportagem aprofunda o assunto; a notícia tende a informar sobre o acontecimento.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'O gênero que apresenta o posicionamento institucional de um veículo de comunicação é:',
   '{"A":"Crônica.","B":"Editorial.","C":"Artigo de opinião assinado.","D":"Reportagem.","E":"Charge."}'::jsonb,
   'B', 'O editorial representa a posição do veículo; o artigo assinado, a de um autor identificado.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Leia: “Segundo os especialistas consultados, a medida pode trazer benefícios, embora ainda existam dúvidas sobre sua eficácia.” É correto concluir que:',
   '{"A":"O autor considera a medida comprovadamente eficaz.","B":"O texto relata a posição dos especialistas e apresenta ressalvas sobre a eficácia.","C":"A medida foi rejeitada.","D":"Os especialistas afirmam que a medida é inútil.","E":"Não há dúvidas sobre a eficácia da medida."}'::jsonb,
   'B', 'O texto relata a opinião de terceiros e traz ressalvas ("pode", "dúvidas"); não afirma eficácia comprovada.'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Uma charge, por combinar imagem e texto, é exemplo de linguagem:',
   '{"A":"Verbal.","B":"Não verbal.","C":"Mista.","D":"Oral.","E":"Nenhuma das anteriores."}'::jsonb,
   'C', 'Imagem e palavras juntas formam a linguagem mista.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'A charge, diferentemente do cartum, geralmente depende:',
   '{"A":"De um fato social ou político específico, para produzir sentido.","B":"De nenhum contexto.","C":"De uma narrativa longa.","D":"De linguagem exclusivamente verbal.","E":"Do uso obrigatório de dados estatísticos."}'::jsonb,
   'A', 'A charge costuma comentar situações sociais, políticas ou culturais específicas; o cartum trata de situações mais universais.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
