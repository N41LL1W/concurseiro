-- TJSP — Bloco I (Língua Portuguesa) — Módulo 49: revisão integrada de concordância, regência, crase e colocação pronominal.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, as questões 9, 14 e 24 foram ajustadas e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 49 (Módulo 49).
delete from days where track = 'tjsp' and week = 101 and day_number = 49;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 49, 'Revisão integrada de concordância, regência, crase e colocação pronominal')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Concordância verbal', 35, $$POR QUE ESTE MÓDULO IMPORTA
Reúne quatro assuntos que aparecem juntos em questões de gramática e de reescrita: concordância, regência, crase e colocação pronominal.

REGRA GERAL
O verbo concorda com o núcleo do sujeito em número e pessoa: "O servidor analisou o processo." / "Os servidores analisaram o processo." / "A candidata estudou bastante." / "As candidatas estudaram bastante." Concorda com o núcleo, e não com a palavra mais próxima: "A análise dos documentos foi concluída." (núcleo: análise).

SUJEITO COMPOSTO
Em geral, verbo no plural: "O juiz e o escrevente chegaram ao fórum." Pode ficar no singular quando os núcleos são sinônimos ou formam ideia única ("A dedicação e o esforço garantiram o resultado.") ou quando são resumidos por tudo, nada, ninguém ("A preocupação, o medo, a ansiedade, tudo prejudicava o candidato.").

EXPRESSÕES PARTITIVAS
Com a maioria de, grande parte de, metade de, uma parcela de, o verbo pode concordar com o núcleo singular ou com o termo plural: "A maioria dos candidatos foi aprovada." / "A maioria dos candidatos foram aprovados." Ambas são admitidas; não considere automaticamente errada a concordância com o plural.

PORCENTAGEM
"1% dos candidatos faltou." / "1% dos candidatos faltaram." / "20% dos candidatos faltaram." Com percentual superior a 1, é comum o plural; a estrutura e o determinante podem alterar a construção.

HAVER, FAZER E EXISTIR
Haver (existir, acontecer, tempo decorrido): impessoal, 3ª pessoa do singular. "Havia muitos processos pendentes." "Houve problemas durante a audiência." "Há vários candidatos inscritos." "Havia três anos que ele estudava." Errado: "Haviam muitos candidatos na sala." Com auxiliar: "Deve haver novas convocações." "Poderá haver mudanças no edital."
Fazer (tempo decorrido ou clima): impessoal. "Faz dois anos que estudo." "Fazia meses que aguardávamos." "Deve fazer três semanas..." Errado: "Fazem dois anos que estudo."
Existir concorda com o sujeito: "Havia muitos documentos." ✓; "Existiam muitos documentos." ✓; "Haviam muitos documentos." ✗; "Existia muitos documentos." ✗.

PRONOME RELATIVO
Com "que": concorda com o antecedente ("Fui eu que organizei os documentos." "Fomos nós que organizamos os documentos." "Foram os candidatos que apresentaram os recursos."). Com "quem": 3ª pessoa do singular ou concordância com o antecedente ("Fui eu quem apresentou o recurso." / "Fui eu quem apresentei o recurso.").

MAIS DE UM
Em regra, singular: "Mais de um candidato apresentou recurso." Com reciprocidade, plural: "Mais de um candidato cumprimentaram-se após a prova."$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Concordância nominal', 25, $$REGRA GERAL
O adjetivo concorda em gênero e número com o substantivo: documento correto, documentos corretos, decisão correta, decisões corretas.

ADJETIVO COM DOIS SUBSTANTIVOS
Depois dos substantivos: concorda com o mais próximo ou vai ao plural ("O juiz analisou o documento e a certidão original." / "...originais."). Antes dos substantivos: concorda com o mais próximo ("Apresentou excelentes documentos e certidões.").

É PROIBIDO, É NECESSÁRIO, É PERMITIDO
Sem determinante, invariável: "É proibido entrada de pessoas não autorizadas." "É necessário paciência." "É permitido acesso aos servidores." Com determinante, concorda: "É proibida a entrada de pessoas não autorizadas." "É necessária muita paciência." "É permitido o acesso aos servidores."

ANEXO, INCLUSO, OBRIGADO
Variam: "Seguem anexos os documentos." "Segue anexa a certidão." "As taxas estão inclusas." "Muito obrigado" (quem fala é homem) / "muito obrigada" (mulher). "Em anexo" é invariável: "Os documentos seguem em anexo."

MESMO E PRÓPRIO
Como reforço, concordam com o termo: "A própria candidata resolveu a questão." "Os próprios servidores organizaram o arquivo."

BASTANTE, MEIO E MENOS
Bastante: acompanha substantivo (muitos, suficientes) e varia ("Havia bastantes documentos."); modifica adjetivo, verbo ou advérbio e é invariável ("Os candidatos estavam bastante preparados." "Os servidores trabalharam bastante."). Meio: numeral (metade) varia ("meia hora", "meio período"); advérbio (um pouco) não varia ("A candidata estava meio nervosa." "Os candidatos estavam meio preocupados."). Menos: sempre invariável ("menos pessoas", "menos ansiosas"); nunca "menas".$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Regência verbal e nominal', 35, $$REGÊNCIA VERBAL
Relação entre o verbo e seus complementos: se exige preposição e qual. É essencial para compreender a crase.
Verbos cobrados: assistir (ver) — a ("Assisti à audiência."); assistir (prestar assistência) — OD ("O médico assistiu o paciente."); assistir (caber) — a ("Esse direito assiste ao interessado."); aspirar (desejar) — a ("Aspirava ao cargo."); aspirar (respirar) — OD ("Aspirou o ar."); visar (objetivar) — a ("O projeto visa à melhoria do atendimento."); visar (pôr visto) — OD ("O diretor visou o documento."); obedecer e desobedecer — a ("Obedeceu à ordem." "Desobedeceu ao regulamento."); preferir — OD + a ("Prefiro estudar a descansar."; evite "Prefiro mais Português do que Matemática."); simpatizar e antipatizar — com ("Simpatizei com o candidato."); implicar (acarretar) — OD ("A aprovação implica responsabilidade."); implicar (antipatizar) — com ("O servidor implicava com o colega."); esquecer/lembrar — OD ("Esqueci o documento."), esquecer-se/lembrar-se — de ("Esqueci-me do documento.").
Informar, avisar e comunicar admitem dois complementos: "Informei o resultado ao candidato." / "Informei o candidato do resultado." / "Avisei o servidor sobre a alteração." / "Comuniquei a decisão aos interessados." Não misture preposições de modo inadequado. Chegar e ir: destino com "a" ("Cheguei ao fórum." "Fui ao tribunal."); na fala é comum "em", mas a banca pode exigir a construção tradicional.

REGÊNCIA NOMINAL
Acesso — a (acesso à informação); obediência — a; respeito — a/por (respeito às regras); necessário — a/para; favorável — a; contrário — a; compatível — com; responsável — por; capaz — de; ansioso — por/para/de; dúvida — sobre/acerca de; preferível — a. A regência nominal pode provocar crase: "O servidor demonstrou respeito às normas." (respeito exige "a"; "normas" admite o artigo "as": às).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Crase', 35, $$FORMAÇÃO E TESTES
Crase é a fusão da preposição "a" com o artigo "a(s)": à, às. Para ocorrer: 1) termo anterior que exija "a"; 2) termo seguinte que admita artigo feminino. "O candidato dirigiu-se à secretaria." Teste do masculino: se aparecer "ao", há forte indício de crase no feminino ("O candidato foi à escola." → "ao colégio"; "entregou o documento à diretora." → "ao diretor"). O teste não substitui a análise da regência.

CASOS OBRIGATÓRIOS
Antes de palavras femininas determinadas regidas por "a": "Referiu-se à decisão." "Obedeceu à determinação." "Entregou o documento à funcionária." "Compareceu à audiência." Locuções adverbiais femininas: à tarde, à noite, às pressas, às vezes, à direita, à esquerda, à vontade. Locuções prepositivas e conjuntivas: à espera de, à procura de, à medida que, à proporção que. Horas determinadas: "A prova começará às 13 horas." "A audiência ocorrerá à uma hora."

CASOS EM QUE NÃO HÁ CRASE
Antes de palavras masculinas ("Andou a cavalo." "Pagamento a prazo."); antes de verbos ("Começou a estudar." "O servidor passou a trabalhar."); antes de pronomes pessoais ("Entreguei o documento a ela." "Dirigi-me a você."); antes de artigo indefinido ("Referiu-se a uma decisão."); antes de feminino genérico sem artigo ("Não dou importância a reclamações."); entre palavras repetidas (cara a cara, frente a frente, gota a gota, dia a dia).

NOMES DE LUGARES
Teste "voltar de/da": "Vou a Brasília. Volto de Brasília." (sem crase) × "Vou à Bahia. Volto da Bahia." (com crase). O uso do artigo pode variar conforme o nome e a tradição.

DEMONSTRATIVOS
Antes de aquele, aquela, aquilo, com preposição "a": "Refiro-me àquele processo." "O servidor entregou o documento àquela funcionária." "Não dei importância àquilo." (a + aquele = àquele).

CRASE FACULTATIVA
Possessivos femininos no singular ("Entreguei o documento a minha chefe." / "à minha chefe."); nomes próprios femininos ("Fiz referência a Maria." / "à Maria."); depois de "até" ("Fui até a escola." / "até à escola."). Paralelismo: "das 8h às 12h" / "de 8h a 12h" (errado: "de 8h às 12h").$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Colocação pronominal, integração dos quatro assuntos e resumo', 35, $$COLOCAÇÃO PRONOMINAL
Posição dos oblíquos átonos (me, te, se, o, a, lhe, nos, vos, os, as, lhes) em relação ao verbo: próclise (antes: "Não me avisaram."), mesóclise (no meio: "Avisar-me-ão."), ênclise (depois: "Avisaram-me.").
Próclise obrigatória: palavras negativas ("Não me avisaram." "Nunca se esqueça." "Ninguém o encontrou." "Nada lhe disseram."); pronomes relativos ("O candidato que se preparou foi aprovado."); indefinidos ("Alguém me chamou." "Todos se manifestaram."); interrogativos ("Quem lhe contou isso?"); conjunções subordinativas ("Quando me chamarem, responderei." "Embora se esforçasse, não conseguiu." "Se lhe perguntarem, explique."); advérbios sem pausa ("Aqui se trabalha muito." "Sempre me lembro daquele dia." "Talvez o encontrem amanhã.").
Ênclise: início de oração sem atrativo ("Entregaram-me os documentos." "Informaram-lhe a decisão."); imperativo afirmativo ("Entregue-me o processo."); infinitivo impessoal ("É importante preparar-se."). Na norma formal, não se inicia oração com oblíquo átono: evite "Me entregaram os documentos."
Mesóclise: futuro do presente e futuro do pretérito, sem fator de próclise ("Entregar-lhe-ei o documento." "Convidá-lo-emos para a reunião."); havendo atrativo, próclise ("Não lhe entregarei o documento.").
Locuções verbais: com atrativo, favorece-se a próclise ("Não me estavam avisando." / "Não estavam me avisando." / "Não estavam avisando-me."). Com particípio, o pronome não vai depois dele: evite "Tinha avisado-me"; prefira "Tinha-me avisado." (e, após sujeito, "O servidor me tinha avisado.").
Conjunções: "Quando se iniciou a audiência, todos ficaram em silêncio." "Embora me avisassem, não consegui comparecer." Infinitivo: "Para não prejudicá-lo, o servidor revisou o documento." (ênclise admitida) × "Não o prejudicar."

INTEGRAÇÃO
"Os servidores obedeceram às determinações que lhes foram encaminhadas." — concordância (obedeceram com servidores); regência (obedecer a); crase (a + as = às); colocação ("lhes" antes do verbo, atraído pelo relativo "que"). "Não se devem encaminhar os documentos àqueles que não apresentaram a solicitação." — concordância (devem com os documentos: passiva sintética); colocação ("não" atrai "se"); crase (àqueles = a + aqueles); regência (encaminhar algo a alguém). Estratégia: leia a frase inteira e verifique a relação entre todos os termos.

RESUMO
Haver = existir: singular. Fazer = tempo decorrido: singular. Existir: concorda com o sujeito. Assistir = presenciar: a. Obedecer: a. Preferir: uma coisa a outra. Implicar = acarretar: sem preposição. Crase: preposição a + artigo ou demonstrativo. Palavra negativa e pronome relativo atraem o pronome. Futuro sem atrativo: mesóclise possível. Verbo no particípio: pronome não vai depois dele. Menos: invariável. Meio = um pouco: invariável. Anexo: varia; em anexo: invariável.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Concordância, regência, crase e colocação', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Os quatro assuntos combinados, crase facultativa e concordância com relativos.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Frases com mais de um assunto: regência, concordância, mesóclise e crase.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: haver, fazer, relativo, crase, regência, próclise, mesóclise e concordância nominal.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico o núcleo do sujeito; reconheço verbos impessoais; domino a concordância nominal com expressões especiais; memorizo os verbos de regência mais cobrados; identifico quando a preposição "a" provoca crase; reconheço os casos obrigatórios, proibidos e facultativos de crase; identifico palavras atrativas de próclise; diferencio próclise, ênclise e mesóclise; resolvo questões que misturam os quatro assuntos. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Questão 9: a alternativa E ("Haviam ocorrido problemas no sistema") também estava correta (haver, auxiliar de "ocorrer", concorda com o sujeito); foi trocada por "Haviam muitos problemas no sistema" (errada), e a resposta é a D. Questão 24: a alternativa E ("Não deve obedecer-se às ordens ilegais") também seria admitida (ênclise ao infinitivo); foi trocada por "Não deve-se obedecer às ordens ilegais" (errada), de modo que só a A fique correta. Teoria: foi retirado "Me tinha avisado" da lista de formas recomendadas (iniciava a oração com pronome); mantido "O servidor me tinha avisado". O gabarito das 25 questões foi conferido.

PRÓXIMO MÓDULO
Módulo 50 — revisão integrada de pontuação, orações subordinadas e coordenadas.
Marque este bloco como concluído para fechar o Módulo 49.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"Haviam muitos processos aguardando análise.","B":"Fazem três meses que o servidor foi nomeado.","C":"Existiam documentos pendentes de conferência.","D":"Deve haverem novas convocações.","E":"Aconteceu várias irregularidades."}'::jsonb,
   'C', '"Existir" concorda com o sujeito (documentos). Haver e fazer, impessoais, ficam no singular.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a frase correta quanto à concordância nominal.',
   '{"A":"Seguem anexo as certidões.","B":"As servidoras estavam meia preocupadas.","C":"É proibida a entrada de pessoas não autorizadas.","D":"Havia menas pessoas no recinto.","E":"Os documentos seguem inclusa."}'::jsonb,
   'C', 'Com artigo ("a entrada"), concorda com o substantivo.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A alternativa que apresenta regência verbal de acordo com a norma-padrão é:',
   '{"A":"O candidato aspirava o cargo público.","B":"O servidor obedeceu o regulamento.","C":"A decisão implicará em novas providências.","D":"O candidato assistiu à palestra.","E":"Prefiro mais estudar do que descansar."}'::jsonb,
   'D', 'Assistir (presenciar) rege "a". As demais violam a regência tradicional.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase está correto.',
   '{"A":"O servidor começou à preencher o formulário.","B":"O candidato dirigiu-se à secretaria.","C":"A decisão foi comunicada à ele.","D":"O processo foi entregue à um funcionário.","E":"O documento estava à disposição de todos e foi encaminhado à prazo."}'::jsonb,
   'B', 'Dirigir-se a + a secretaria. Não há crase antes de verbo, pronome pessoal, artigo indefinido ou palavra masculina.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a frase correta quanto à colocação pronominal.',
   '{"A":"Não avisaram-me sobre a mudança.","B":"Sempre lembro-me daquele episódio.","C":"Quando me chamarem, responderei.","D":"Me entregaram o documento ontem.","E":"Jamais disseram-me a verdade."}'::jsonb,
   'C', 'A conjunção "quando" atrai o pronome (próclise).'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"A maioria dos candidatos foram aprovados, construção sempre incorreta.","B":"A maioria dos candidatos foi aprovada, construção correta.","C":"A maioria dos candidatos foi aprovados.","D":"A maioria dos candidatos foram aprovado.","E":"A maioria dos candidato foi aprovada."}'::jsonb,
   'B', 'Com expressão partitiva, o singular é correto (o plural também seria admitido, não "sempre incorreto").'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência nominal está correta.',
   '{"A":"O servidor estava favorável com a proposta.","B":"A medida é compatível à função.","C":"O candidato demonstrou respeito às normas.","D":"A decisão foi contrária com o regulamento.","E":"O acesso da informação foi facilitado."}'::jsonb,
   'C', 'Respeito a(s). Favorável a; compatível com; contrário a; acesso à informação.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'O emprego do acento indicativo de crase está correto em:',
   '{"A":"O candidato fez referência àquele processo.","B":"O servidor começou à revisar os documentos.","C":"A informação foi entregue à todos.","D":"O funcionário chegou à pé.","E":"O candidato se dirigiu à uma sala."}'::jsonb,
   'A', 'Referência a + aquele = àquele.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância.',
   '{"A":"Faziam dois anos que ele trabalhava no fórum.","B":"Houveram diversas reclamações.","C":"Deve existir soluções para o problema.","D":"Pode haver mudanças no procedimento.","E":"Haviam muitos problemas no sistema."}'::jsonb,
   'D', 'Haver impessoal: o auxiliar fica no singular. (Alternativa E reescrita em relação ao material original.)'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Entregarei-lhe o documento amanhã, mesmo havendo palavra atrativa.","B":"Não entregar-lhe-ei o documento.","C":"Talvez o servidor se manifeste amanhã.","D":"Me informaram que a prova foi adiada.","E":"Nunca disseram-me o motivo."}'::jsonb,
   'C', '"Talvez" atrai o pronome: próclise.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância nominal está correta.',
   '{"A":"As cópias seguem anexo.","B":"É necessária a apresentação dos documentos.","C":"As candidatas estavam meio nervosas e bastantes preparadas.","D":"Seguem inclusa as declarações.","E":"Muito obrigado, disse a candidata."}'::jsonb,
   'B', 'Com artigo, concorda com o substantivo. "Seguem em anexo", "inclusas", "bastante preparadas" e "obrigada" seriam as formas corretas nas demais.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência verbal está correta.',
   '{"A":"O candidato simpatizou com a nova equipe.","B":"O servidor chegou no tribunal.","C":"O diretor visou ao documento, no sentido de pôr visto.","D":"O candidato preferia mais Português que Matemática.","E":"A mudança implicou em atraso, no sentido de acarretar."}'::jsonb,
   'A', 'Simpatizar com. Visar (pôr visto) é VTD; chegar rege "a"; preferir "a"; implicar (acarretar) é VTD.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o uso da crase está correto.',
   '{"A":"O atendimento ocorre de segunda à sexta.","B":"A audiência será às 14 horas.","C":"O candidato entregou o recurso à você.","D":"O servidor foi à pé ao trabalho.","E":"A reunião começará daqui à duas horas."}'::jsonb,
   'B', 'Horas determinadas: a + as = às. Em A, o correto é "de segunda a sexta"; em E, "daqui a duas horas".'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"O servidor tinha avisado-me sobre a mudança.","B":"O servidor tinha-me avisado sobre a mudança.","C":"O servidor me tinha avisado sobre a mudança.","D":"Apenas B e C estão corretas.","E":"Todas estão corretas."}'::jsonb,
   'D', 'Com particípio, o pronome não vai depois dele; vai junto ao auxiliar (antes ou depois dele).'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Fui eu que organizou os documentos.","B":"Fomos nós que organizamos os documentos.","C":"Foram eles que organizou o arquivo.","D":"Fui eu que organizaram o processo.","E":"Fomos nós que organizou a reunião."}'::jsonb,
   'B', 'Com "que", o verbo concorda com o antecedente ("nós").'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase é facultativa.',
   '{"A":"O candidato foi à escola.","B":"O servidor chegou às oito horas.","C":"Entreguei o documento à minha chefe.","D":"O funcionário começou à trabalhar.","E":"O candidato dirigiu-se àquela sala."}'::jsonb,
   'C', 'Antes de possessivo feminino singular, a crase é facultativa.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência.',
   '{"A":"O servidor informou ao candidato o resultado.","B":"O servidor informou o resultado o candidato.","C":"O servidor informou para o candidato do resultado.","D":"O candidato obedeceu o superior.","E":"O servidor lembrou-se o prazo."}'::jsonb,
   'A', 'Informar algo a alguém. Obedecer a; lembrar-se de.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"Mais de um candidato apresentaram recurso, sem ideia de reciprocidade.","B":"Mais de um candidato apresentou recurso.","C":"Mais de um candidato apresentaram recursos, obrigatoriamente.","D":"Mais de um candidato apresentarão recurso, por concordância com mais.","E":"Mais de um candidatos apresentou recurso."}'::jsonb,
   'B', 'Em regra, "mais de um" leva o verbo ao singular.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'A frase corretamente pontuada e com colocação pronominal adequada é:',
   '{"A":"Embora esforçou-se, não obteve aprovação.","B":"Embora se esforçasse, não obteve aprovação.","C":"Embora esforçasse-se, não obteve aprovação.","D":"Embora, se esforçasse não obteve aprovação.","E":"Embora se esforçou, não obteve aprovação."}'::jsonb,
   'B', '"Embora" atrai o pronome (próclise) e exige subjuntivo.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase foi empregada corretamente.',
   '{"A":"O servidor fez alusão à normas internas.","B":"O candidato referiu-se à decisão anterior.","C":"A reunião foi marcada à partir das 9 horas.","D":"O documento foi entregue à qualquer interessado.","E":"O funcionário começou à preencher os dados."}'::jsonb,
   'B', 'Referir-se a + a decisão.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância e à regência.',
   '{"A":"Os servidores assistiram o julgamento e obedeceram as determinações.","B":"Os servidores assistiram ao julgamento e obedeceram às determinações.","C":"Os servidores assistiram à julgamento e obedeceram as determinações.","D":"Os servidores assistiram no julgamento e obedeceram com as determinações.","E":"Os servidores assistiram o julgamento e obedeceram às determinações."}'::jsonb,
   'B', 'Assistir (ver) a + o julgamento; obedecer a + as determinações.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Se divulgarão os resultados amanhã.","B":"Divulgarão-se os resultados amanhã.","C":"Divulgar-se-ão os resultados amanhã.","D":"Não divulgar-se-ão os resultados amanhã.","E":"Jamais divulgarão-se os resultados."}'::jsonb,
   'C', 'Futuro do presente sem atrativo: mesóclise. A, B e E violam a colocação; em D, "não" exige próclise.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"É proibido a entrada de pessoas estranhas.","B":"É proibida entrada de pessoas estranhas, obrigatoriamente.","C":"É proibida a entrada de pessoas estranhas.","D":"São proibido as entradas de pessoas estranhas.","E":"É proibidos os acessos."}'::jsonb,
   'C', 'Com artigo, concorda com o substantivo.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta correção gramatical integral.',
   '{"A":"Não se deve obedecer às ordens ilegais.","B":"Não deve-se obedecer as ordens ilegais.","C":"Não se devem obedecer as ordens ilegais.","D":"Não se deve obedecer as ordens ilegais.","E":"Não deve-se obedecer às ordens ilegais."}'::jsonb,
   'A', 'Próclise ao "não", singular com infinitivo e crase (obedecer a + as). (Alternativa E reescrita em relação ao material original.)'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa inteiramente correta segundo a norma-padrão.',
   '{"A":"Haviam menos candidatos que o esperado, e os documentos estavam anexo.","B":"Fazem dois anos que os servidores assistem às sessões.","C":"Os candidatos que se prepararam compareceram à prova e entregaram os documentos ao fiscal.","D":"Os candidatos preferem mais estudar do que revisar, e dirigiram-se à pé ao fórum.","E":"Não informaram-me à respeito da decisão."}'::jsonb,
   'C', 'Relativo atrai o pronome; comparecer a + a prova; entregar ao fiscal.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Houve problemas durante a audiência.","B":"Houveram problemas durante a audiência.","C":"Houvemos problemas durante a audiência.","D":"Hão problemas durante a audiência.","E":"Haveram problemas durante a audiência."}'::jsonb,
   'A', 'Haver impessoal: singular.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Faz dois anos que estudo para concursos.","B":"Fazem dois anos que estudo para concursos.","C":"Fazia-se dois anos que estudo.","D":"Fazemos dois anos que estudo.","E":"Fazem-se dois anos que estudo."}'::jsonb,
   'A', 'Fazer (tempo decorrido) é impessoal.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Fui eu que organizei os documentos.","B":"Fui eu que organizou os documentos.","C":"Fui eu que organizaram os documentos.","D":"Fui eu que organizaste os documentos.","E":"Fui eu que organizamos os documentos."}'::jsonb,
   'A', 'O verbo concorda com o antecedente "eu".'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Assinale a alternativa com crase correta.',
   '{"A":"O candidato dirigiu-se à secretaria.","B":"O candidato dirigiu-se à ela.","C":"O candidato começou à estudar.","D":"O candidato foi à pé.","E":"O candidato entregou o recurso à um fiscal."}'::jsonb,
   'A', 'Dirigir-se a + a secretaria.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Assinale a alternativa sem crase.',
   '{"A":"Começou a estudar.","B":"Foi à escola.","C":"Referiu-se à decisão.","D":"Obedeceu à ordem.","E":"Chegou à audiência."}'::jsonb,
   'A', 'Não há crase antes de verbo.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"A prova começará às 13 horas.","B":"A prova começará as 13 horas.","C":"A prova começará à 13 horas.","D":"A prova começará há 13 horas.","E":"A prova começará a 13 horas."}'::jsonb,
   'A', 'Horas determinadas: crase (às).'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência.',
   '{"A":"O servidor obedeceu às determinações.","B":"O servidor obedeceu as determinações.","C":"O servidor obedeceu com as determinações.","D":"O servidor obedeceu de as determinações.","E":"O servidor obedeceu em as determinações."}'::jsonb,
   'A', 'Obedecer a + as determinações.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência de “preferir”.',
   '{"A":"Prefiro estudar a descansar.","B":"Prefiro estudar do que descansar.","C":"Prefiro mais estudar que descansar.","D":"Prefiro antes estudar que descansar.","E":"Prefiro estudar em vez a descansar."}'::jsonb,
   'A', 'Preferir uma coisa a outra.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Nunca me avisaram.","B":"Nunca avisaram-me.","C":"Nunca avisaram me.","D":"Nunca avisarammé.","E":"Me nunca avisaram."}'::jsonb,
   'A', '"Nunca" atrai o pronome.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Entregar-lhe-ei o documento.","B":"Entregarei-lhe o documento.","C":"Entregar lhe-ei o documento.","D":"Lhe entregarei o documento.","E":"Entregar-lhe ei o documento."}'::jsonb,
   'A', 'Mesóclise no futuro do presente, sem atrativo.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Segue anexa a certidão.","B":"Segue anexo a certidão.","C":"Seguem anexa a certidão.","D":"Segue anexas a certidão.","E":"Seguem anexo as certidões."}'::jsonb,
   'A', '"Anexa" concorda com "a certidão".'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Assinale a alternativa inteiramente correta.',
   '{"A":"Os servidores obedeceram às determinações que lhes foram encaminhadas.","B":"Os servidores obedeceu as determinações que foram-lhes encaminhadas.","C":"Os servidores obedeceram as determinações que lhes foi encaminhadas.","D":"Os servidores obedeceram às determinações que foram encaminhadas-lhes.","E":"Os servidores obedeceram à determinações que lhes foram encaminhadas."}'::jsonb,
   'A', 'Concordância, regência (obedecer a), crase (às) e próclise atraída pelo relativo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
