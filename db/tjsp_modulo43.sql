-- TJSP — Bloco I (Língua Portuguesa) — Módulo 43: ortografia oficial — emprego de letras, grafias semelhantes, dificuldades ortográficas e palavras frequentemente confundidas.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, duas questões tiveram ajustes e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 43 (Módulo 43).
delete from days where track = 'tjsp' and week = 101 and day_number = 43;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 43, 'Ortografia oficial: emprego de letras, grafias semelhantes, dificuldades ortográficas e palavras frequentemente confundidas')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Ortografia e emprego de S, SS, C, Ç, SC, XC, X e CH', 35, $$O QUE É ORTOGRAFIA OFICIAL
Conjunto de regras que determina a escrita correta das palavras, segundo as normas vigentes, incluindo as alterações do Acordo Ortográfico. Envolve: emprego das letras; uso de S, SS, C, Ç, SC, XC, X e CH; G e J; Z e S; E e I; O e U; grafia de palavras semelhantes; palavras que geram dúvidas frequentes; homônimos e parônimos. A banca pode apresentar uma frase com palavra escrita incorretamente e pedir a alternativa em que todas as palavras estão corretas. O objetivo é reconhecer padrões e evitar pegadinhas, não apenas decorar.

EMPREGO DE S
Palavras que começam com S: saúde, satisfação, seguro, servidor, silêncio, sociedade, situação. Derivadas de palavras que têm S: análise → analisar; pesquisa → pesquisar; paralisia → paralisar; aviso → avisar; improviso → improvisar. S com som de Z entre vogais: casa, mesa, camisa, análise, aviso, tesoura (som de Z não significa que se escreva com Z).

EMPREGO DE SS
Entre vogais, representa o som forte de /s/: assunto, assinar, necessário, processo, comissão, professor, possibilidade, discussão, apressado, ressalva. Correto × incorreto: necessário × necesário; processo × proceso; comissão × comisão; assunto × asunto; possibilidade × posibilidade; discussão × discusão. Não confunda o som com a quantidade de letras.

EMPREGO DE C E Ç
C com som de /s/ antes de E e I: cidade, cedo, cimento, certeza, cidadania. Ç antes de A, O e U: coração, atenção, formação, situação, condição, proteção, exceção. O Ç nunca aparece no início de palavra nem antes de E ou I.

EMPREGO DE SC
Principalmente antes de E e I: crescer, crescimento, nascer, nascimento, descender, disciplina, piscina, fascinante. Famílias: nascer → nascimento; crescer → crescimento; acrescer → acréscimo. Nem todas as palavras de som semelhante seguem a mesma grafia.

EMPREGO DE XC
Em palavras específicas: exceção, excesso, excelente, exceto, exceder, excêntrico. Exceção: o que foge à regra; excesso: o que ultrapassa o limite; exceder: ultrapassar.

X E CH
Em muitos casos, é preciso memorizar. Com X: enxergar, enxugar, enxame, mexer, mexicano, xícara, xadrez, exame, exemplo, excesso. Com CH: chave, chegar, chuva, chamar, mochila, cachorro, enchente, chuchu. Mexer (movimentar) — "mecher" é incorreto; enxergar (perceber pela visão) — "enchergar" é incorreto.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'G e J, Z e S, E e I, O e U', 30, $$G E J
G: gelo, girafa, gesto, geral, gíria, inteligência, origem, viagem. Substantivos terminados em -agem normalmente levam G: viagem, paisagem, coragem, linguagem, aprendizagem, mensagem. J: jeito, jejum, jiboia, jiló, sujeito, rejeição, objetivo, trajetória. Correto × incorreto: jeito × geito; jiboia × giboia; sujeito × sugeito; rejeição × regeição; trajetória × tragétoria.
Viagem × viajem: viagem (com G) é substantivo ("A viagem foi tranquila."; "A viagem está marcada para amanhã."); viajem (com J) é forma do verbo viajar ("Espero que eles viajem amanhã."; "É importante que os servidores viajem com antecedência.").

Z E S
-EZ e -EZA: substantivos abstratos derivados de adjetivos: belo — beleza; rico — riqueza; pobre — pobreza; triste — tristeza; claro — clareza; rápido — rapidez; sensato — sensatez; lúcido — lucidez (maduro — maturidade não segue o padrão).
-IZAR: atualizar, realizar, organizar, fiscalizar, modernizar, memorizar, economizar, finalizar. Nem todo som /izar/ se escreve com Z: observe a formação (análise → analisar; pesquisa → pesquisar; paralisia → paralisar mantêm o S da palavra de origem).
-OSO e -OSA: adjetivos com S: carinhoso, cuidadoso, perigoso, gostoso, bondosa, vaidosa, curiosa, poderosa. "Gostozo" é incorreto.

E E I
Corretos: empecilho, privilégio, beneficente, discriminação, descrição, reivindicar, dignitário, intitulado. Formas incorretas frequentes: impecilho (correto: empecilho); previlegio (privilégio); reinvindicar (reivindicar); beneficiente (beneficente). Descrição: ato de descrever ("A descrição do imóvel estava completa."); discrição: qualidade de quem é discreto ("O servidor agiu com discrição."). Discriminação: tratamento desigual; descriminar: tirar o caráter de crime (cuidado com a troca).

O E U
Corretos: costume, costumeiro, tábua, bueiro, entupir, curtume, moleque. Palavras confundidas: bulir (mexer, incomodar) e bolar (planejar, imaginar); comprimento (extensão) e cumprimento (saudação ou ato de cumprir); soar (produzir som) e suar (transpirar). A troca de uma letra pode mudar completamente o significado.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Palavras frequentemente confundidas', 35, $$MAS × MAIS
Mas: conjunção adversativa ("Estudou bastante, mas não conseguiu aprovação."). Mais: quantidade, intensidade ou acréscimo ("Preciso estudar mais." "Quero mais exercícios.").

MAU × MAL
Mau: contrário de bom ("O candidato teve um mau desempenho."). Mal: contrário de bem ("O candidato foi mal na prova."). Se pode substituir por "bom", use mau; se pode substituir por "bem", use mal.

HÁ × A
Há: verbo haver, tempo passado ou existência ("Há dois anos estudo para concursos." "Há muitos candidatos inscritos."). A: tempo futuro ou distância ("A prova será realizada daqui a dois meses." "A escola fica a três quilômetros daqui."). Há três anos: passado; daqui a três anos: futuro.

ONDE × AONDE
Onde: permanência ou localização ("Onde você trabalha?" "A cidade onde moro é tranquila."). Aonde: movimento com a preposição "a" ("Aonde você vai?" "Aonde o candidato pretende chegar?"). O verbo deve admitir a preposição "a".

SENÃO × SE NÃO
Senão: caso contrário, a não ser, defeito ("Estude, senão terá dificuldades." "Não havia alternativa senão continuar." "O projeto tinha um senão."). Se não: conjunção condicional + advérbio de negação ("Se não estudar, não será aprovado." "Se não houver recurso, o resultado será mantido.").

AFIM × A FIM
Afim: semelhante, relacionado ("Os assuntos são afins."). A fim: finalidade, na expressão "a fim de" ("Estudo a fim de conseguir aprovação.").

ACERCA DE × A CERCA DE × HÁ CERCA DE
Acerca de: sobre ("Conversamos acerca do edital."). A cerca de: aproximadamente ou a uma distância de ("A escola fica a cerca de dois quilômetros daqui."). Há cerca de: tempo decorrido ou existência aproximada ("O edital foi publicado há cerca de dois meses.").

TAMPOUCO × TÃO POUCO
Tampouco: também não ("Não estudou Português e tampouco Matemática."). Tão pouco: quantidade ou intensidade pequena ("Estudou tão pouco que não conseguiu acompanhar a turma.").

AO ENCONTRO DE × DE ENCONTRO A
Ao encontro de: aproximação, concordância, favorecimento ("A proposta vai ao encontro dos interesses dos servidores."). De encontro a: oposição, choque ("A decisão foi de encontro aos interesses dos servidores.").

EMINENTE × IMINENTE
Eminente: ilustre, importante ("O eminente jurista participou do evento."). Iminente: prestes a acontecer ("O encerramento do prazo é iminente.").$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Homônimos, parônimos e palavras para memorizar', 25, $$HOMÔNIMOS
Palavras com identidade de pronúncia e/ou grafia e significados diferentes. Homógrafos: mesma grafia (colher: utensílio; colher: verbo). Homófonos: mesma pronúncia, grafia diferente (censo: levantamento estatístico; senso: juízo, discernimento). Outros: concerto (apresentação musical) × conserto (reparo); cessão (ato de ceder) × sessão (reunião, período de atividade) × seção (divisão, departamento); cela (compartimento de prisão) × sela (peça do cavalo).

PARÔNIMOS
Palavras parecidas, com significados diferentes: ratificar (confirmar) × retificar (corrigir); descrição × discrição; eminente × iminente; infligir (aplicar pena ou castigo) × infringir (desrespeitar uma regra); mandado (ordem judicial) × mandato (período de exercício de um cargo); comprimento (extensão) × cumprimento (saudação ou execução); tráfego (circulação) × tráfico (comércio ilegal). "O juiz expediu um mandado." "O vereador iniciou seu mandato." "O motorista infringiu a lei." "A autoridade infligiu uma penalidade."

PALAVRAS PARA MEMORIZAR
Exceção (o que foge à regra); excesso (quantidade exagerada); empecilho (obstáculo); privilégio (vantagem especial); reivindicar (exigir um direito); imprescindível (indispensável); obsessão (ideia fixa); obcecado; espontâneo (natural, voluntário); beneficente; discrepância (divergência); suscetível (que pode sofrer algo); perspectiva (ponto de vista); ascensão (elevação); pretensão (intenção ou ambição); concessão (ato de conceder); ressarcimento (reparação de prejuízo); subsídio (auxílio ou contribuição; grafia com S, pronunciado com som de /s/ no início); repercussão (consequência ou efeito).$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Como a banca cobra ortografia e resumo', 15, $$COMO A VUNESP COBRA
A banca não precisa perguntar diretamente "qual palavra está correta?": a ortografia aparece dentro de outros conteúdos.
Modelo 1 — grafia correta: "Assinale a alternativa em que todas as palavras estão corretamente grafadas." (Exceção – empecilho – privilégio.)
Modelo 2 — emprego conforme o sentido: "O servidor agiu com muita ______ ao elaborar a ______ dos fatos." → discrição – descrição.
Modelo 3 — relação de sentido: "O servidor precisava estudar mais, mas não tinha tempo." (mais/mas corretos); "A escola fica a dois quilômetros" × "O edital foi publicado há dois meses".

RESUMO PARA MEMORIZAR
Viagem (substantivo) × viajem (verbo). Mau (contrário de bom) × mal (contrário de bem). Mas (oposição) × mais (quantidade). Há (passado/existência) × a (futuro/distância). Onde (localização) × aonde (movimento com a). Senão (caso contrário) × se não (condição + negação). Afim (semelhante) × a fim (finalidade). Ratificar (confirmar) × retificar (corrigir). Eminente (ilustre) × iminente (prestes a ocorrer). Mandado (ordem) × mandato (exercício de cargo). Concerto (apresentação musical) × conserto (reparo). Descrição (ato de descrever) × discrição (reserva).
Recomendação: dê atenção às palavras frequentemente confundidas e aos grupos S/SS/Ç/X/CH/G/J.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Grafia e palavras confundidas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Homônimos, parônimos, ratificar × retificar, infringir × infligir e grafias de palavras do dia a dia.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Descrição × discrição, palavras de uso frequente, mas × mais, mandado × mandato e grafias combinadas.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: Ç, SS, -agem, J, -eza, -oso, discrição, mandado, acerca de, tampouco, de encontro a e conserto.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Ajustes, aviso e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
Questão 5: o enunciado original ("teve um ___ desempenho, mas se preparou ___") não tinha resposta lógica entre as opções; foi reescrito como "teve um ___ desempenho porque se preparou ___ para a prova" (mau – mal). Questão 13: a alternativa B ("recebeu o cumprimento do prazo") era uma construção estranha, mas com grafia correta; foi alterada para "garantiu o comprimento do prazo" (errada), de modo que só a C fique correta. Na teoria, foi retirado um item solto ("Requerimento? Não...") da lista de palavras com Ç. Aviso: a banca aceita as grafias "suscetível" e "susceptível"; as questões usam "suscetível". Os erros entram automaticamente no caderno de erros do app.

PRÓXIMO MÓDULO
Módulo 44 — acentuação gráfica: regras gerais, oxítonas, paroxítonas, proparoxítonas, hiatos e acentos diferenciais.
Marque este bloco como concluído para fechar o Módulo 43.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Exceção – empecilho – privilégio.","B":"Excessão – empecilho – privilégio.","C":"Exceção – impecilho – previlégio.","D":"Excessão – impecilho – previlégio.","E":"Excessão – empecilho – previlégio."}'::jsonb,
   'A', 'Exceção (XC e Ç), empecilho e privilégio.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'A alternativa que apresenta palavra grafada incorretamente é:',
   '{"A":"Pesquisa.","B":"Análise.","C":"Paralisar.","D":"Reinvindicar.","E":"Improviso."}'::jsonb,
   'D', 'A grafia correta é "reivindicar".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a frase que emprega corretamente viagem ou viajem.',
   '{"A":"Espero que eles viagem amanhã.","B":"A viajem foi muito cansativa.","C":"A viagem foi adiada.","D":"Desejo uma boa viajem.","E":"A viagem que eles viajem foi longa."}'::jsonb,
   'C', '"Viagem" é substantivo; "viajem" é verbo.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'A alternativa em que todas as palavras estão corretas é:',
   '{"A":"Mexer – enxergar – xícara.","B":"Mecher – enchergar – xícara.","C":"Mexer – enchergar – chícara.","D":"Mecher – enxergar – xícara.","E":"Mexer – enxugar – chícara."}'::jsonb,
   'A', 'Mexer, enxergar e xícara.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa que completa corretamente: “O candidato teve um ___ desempenho porque se preparou ___ para a prova.”',
   '{"A":"mal – mau.","B":"mau – mal.","C":"mau – mau.","D":"mal – mal.","E":"mais – mau."}'::jsonb,
   'B', '"Mau" (contrário de bom) acompanha o substantivo; "mal" (contrário de bem) modifica o verbo. (Enunciado reescrito em relação ao material original.)'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'A frase em que o emprego de há ou a está correto é:',
   '{"A":"O edital foi publicado a dois anos.","B":"A prova ocorrerá daqui há três meses.","C":"Há muitos candidatos aguardando a convocação.","D":"Estamos há poucos dias da prova.","E":"O concurso será realizado há três meses."}'::jsonb,
   'C', '"Há" com sentido de existir. A: "há dois anos"; B: "daqui a três meses"; D: "a poucos dias"; E: futuro exige "a".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que onde ou aonde foi empregado corretamente.',
   '{"A":"Aonde fica o fórum?","B":"Onde você pretende chegar?","C":"Aonde você vai depois da prova?","D":"Aonde está o documento?","E":"Onde o servidor dirigiu-se?"}'::jsonb,
   'C', '"Ir a" indica movimento: "aonde". Nas demais, A e D pedem "onde"; B e E pedem "aonde".'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'A alternativa que completa corretamente a frase “Estude, ___ poderá enfrentar dificuldades; ___ não houver revisão, o conteúdo será esquecido” é:',
   '{"A":"se não – senão.","B":"senão – se não.","C":"senão – senão.","D":"se não – se não.","E":"senão – mais."}'::jsonb,
   'B', '"Senão" (caso contrário) e "se não" (condição + negação).'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao uso de afim e a fim.',
   '{"A":"Os temas são a fim.","B":"Estudo afim de ser aprovado.","C":"As matérias são afins.","D":"Ele está afim de estudar.","E":"Os assuntos são a fim."}'::jsonb,
   'C', '"Afins" = semelhantes; finalidade pede "a fim de".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'A expressão “há cerca de” está corretamente empregada em:',
   '{"A":"A escola fica há cerca de dois quilômetros.","B":"O edital foi publicado há cerca de um mês.","C":"A cerca de dois anos, o servidor tomou posse.","D":"O prédio está há cerca de três quilômetros daqui.","E":"Daqui há cerca de duas semanas ocorrerá a prova."}'::jsonb,
   'B', 'Tempo decorrido: "há cerca de". Distância e futuro: "a cerca de" / "daqui a".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra destacada está corretamente empregada.',
   '{"A":"O concerto do veículo foi rápido.","B":"A sessão de cinema começou às 20 horas.","C":"O censo comum recomenda cautela.","D":"O conserto musical foi emocionante.","E":"A seção de música da orquestra foi chamada de cessão."}'::jsonb,
   'B', '"Sessão" = período de atividade. As demais confundem concerto/conserto e censo/senso.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta o emprego correto de ratificar ou retificar.',
   '{"A":"O diretor precisou ratificar o erro do documento, corrigindo-o.","B":"A autoridade decidiu retificar a decisão, confirmando-a sem alterações.","C":"O servidor retificou o dado incorreto do cadastro.","D":"O juiz ratificou a grafia, corrigindo-a.","E":"O setor ratificou o endereço, alterando-o."}'::jsonb,
   'C', 'Retificar = corrigir; ratificar = confirmar.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A frase em que o par de palavras está corretamente empregado é:',
   '{"A":"O vereador cumpriu seu comprimento.","B":"O servidor garantiu o comprimento do prazo.","C":"O comprimento da sala foi medido.","D":"O candidato deu um comprimento ao examinador.","E":"O comprimento cordial foi adequado."}'::jsonb,
   'C', 'Comprimento = extensão. Para saudação ou execução, o certo é "cumprimento". (Alternativa B reescrita em relação ao material original.)'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que infringir e infligir foram empregados corretamente.',
   '{"A":"O motorista infligiu a lei de trânsito.","B":"A autoridade infringiu uma penalidade ao servidor.","C":"O motorista infringiu a norma, e a autoridade infligiu a penalidade prevista.","D":"O servidor infringiu uma sanção ao colega.","E":"A autoridade infringiu a pena prevista."}'::jsonb,
   'C', 'Infringir = desrespeitar; infligir = aplicar pena.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão grafadas corretamente.',
   '{"A":"Beneficiente – espontâneo – suscetível.","B":"Beneficente – espontâneo – suscetível.","C":"Beneficente – expontâneo – sucetível.","D":"Beneficiente – expontâneo – suscetível.","E":"Beneficente – espontâneo – sucetível."}'::jsonb,
   'B', 'Beneficente, espontâneo e suscetível.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'A palavra que completa corretamente a frase “A proposta vai ___ aos interesses dos servidores” é:',
   '{"A":"de encontro","B":"ao encontro","C":"a cerca","D":"acerca","E":"há cerca"}'::jsonb,
   'B', '"Ao encontro de": concordância e favorecimento.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de tampouco ou tão pouco está correto.',
   '{"A":"Ele não estudou tampouco, por isso foi aprovado.","B":"O candidato estudou tão pouco que não conseguiu resolver as questões.","C":"Não quero tão pouco participar do curso.","D":"Tampouco candidatos compareceram, indicando pequena quantidade.","E":"Ele não revisou e tão pouco fez exercícios, no sentido de também não."}'::jsonb,
   'B', '"Tão pouco" indica intensidade pequena; "tampouco" equivale a "também não".'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras apresentam grafia correta.',
   '{"A":"Ascensão – pretensão – concessão.","B":"Ascenção – pretensão – concessão.","C":"Ascensão – pretenção – concessão.","D":"Ascensão – pretensão – conceção.","E":"Ascenção – pretenção – conceção."}'::jsonb,
   'A', 'Ascensão, pretensão e concessão.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa que completa corretamente: “O ___ jurista afirmou que o risco era ___.”',
   '{"A":"iminente – eminente.","B":"eminente – iminente.","C":"eminente – eminente.","D":"iminente – iminente.","E":"eminênte – iminente."}'::jsonb,
   'B', 'Eminente = ilustre; iminente = prestes a ocorrer.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'A alternativa que contém apenas palavras corretamente grafadas é:',
   '{"A":"Excesso – excelente – exceto.","B":"Excesso – exelente – exceto.","C":"Exceço – excelente – esseto.","D":"Excesso – excelente – esseto.","E":"Exceção – exelente – exceto."}'::jsonb,
   'A', 'Excesso, excelente e exceto.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a frase em que a palavra destacada está corretamente empregada.',
   '{"A":"O servidor agiu com descrição durante a reunião, sendo discreto.","B":"A descrição do imóvel foi detalhada e objetiva.","C":"O funcionário demonstrou discrição ao listar as características físicas do objeto.","D":"A discrição do relatório apresentou medidas e dimensões.","E":"A descrição do servidor demonstrou que ele era reservado."}'::jsonb,
   'B', 'Descrição = ato de descrever. Ser reservado = discrição.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretas.',
   '{"A":"Privilégio – imprescindível – obsessão.","B":"Previlegio – imprescindível – obcessão.","C":"Privilégio – imprescendível – obsessão.","D":"Privilégio – imprescindível – obcessão.","E":"Previlegio – imprescendível – obcessão."}'::jsonb,
   'A', 'Privilégio, imprescindível e obsessão.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de mas ou mais está correto.',
   '{"A":"O candidato estudou mas horas do que o previsto.","B":"O servidor queria mais não conseguiu concluir o relatório.","C":"Estudou bastante, mas ainda precisava revisar.","D":"A prova estava mas difícil que a anterior.","E":"Não havia mais, porém havia mas candidatos."}'::jsonb,
   'C', '"Mas" (oposição) em C. Nas demais, "mais" é que seria o correto (A, D, E) ou o contrário (B).'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'A alternativa em que a grafia e o sentido estão corretos é:',
   '{"A":"O juiz expediu um mandato judicial.","B":"O vereador iniciou seu mandado de quatro anos.","C":"O juiz expediu um mandado, e o vereador iniciou seu mandato.","D":"O servidor recebeu um mandato de prisão.","E":"O prefeito cumpriu seu mandado eletivo."}'::jsonb,
   'C', 'Mandado = ordem; mandato = exercício de cargo.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras estão corretamente grafadas.',
   '{"A":"Reivindicar – empecilho – discrição – suscetível.","B":"Reinvindicar – empecilho – discrição – suscetível.","C":"Reivindicar – impecilho – descrição – sucetível.","D":"Reivindicar – empecilho – discrição – sucetível.","E":"Reinvindicar – impecilho – descrição – suscetível."}'::jsonb,
   'A', 'Reivindicar, empecilho, discrição e suscetível.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Assinale a palavra corretamente grafada.',
   '{"A":"Atenção","B":"Atensão","C":"Atenssão","D":"Atencão","E":"Atenscão"}'::jsonb,
   'A', 'Ç antes de A, O e U.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Assinale a palavra corretamente grafada.',
   '{"A":"Necessário","B":"Necesário","C":"Necessário com um S só: necesário","D":"Nescessário","E":"Neccessário"}'::jsonb,
   'A', 'SS entre vogais: necessário.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra é escrita com G, por terminar em -agem.',
   '{"A":"Paisagem","B":"Ajem","C":"Jeito","D":"Sujeito","E":"Trajetória"}'::jsonb,
   'A', 'Substantivos em -agem levam G.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Assinale a palavra corretamente grafada.',
   '{"A":"Sujeito","B":"Sugeito","C":"Sugueito","D":"Sujeyto","E":"Suieito"}'::jsonb,
   'A', 'Sujeito, com J.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que o substantivo derivado do adjetivo claro está corretamente grafado.',
   '{"A":"Clareza","B":"Clarêza","C":"Clarese","D":"Clareça","E":"Clarezza"}'::jsonb,
   'A', 'Substantivos abstratos derivados de adjetivos: -eza.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Assinale a palavra corretamente grafada.',
   '{"A":"Perigoso","B":"Perigozo","C":"Perigôzo","D":"Perigosso","E":"Perigoço"}'::jsonb,
   'A', 'Adjetivos em -oso levam S.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Complete: “O servidor agiu com ___ ao tratar das informações sigilosas.”',
   '{"A":"discrição","B":"descrição","C":"discrissão","D":"descrissão","E":"decrição"}'::jsonb,
   'A', '"Discrição" = reserva.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Complete: “O juiz expediu um ___ de busca e apreensão.”',
   '{"A":"mandado","B":"mandato","C":"mandatto","D":"mandáto","E":"mandade"}'::jsonb,
   'A', '"Mandado" = ordem judicial.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Complete: “Conversamos ___ do edital.”',
   '{"A":"acerca","B":"a cerca","C":"há cerca","D":"cerca","E":"ao cerca"}'::jsonb,
   'A', '"Acerca de" = sobre.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Complete: “Não estudou Português e ___ Matemática.”',
   '{"A":"tampouco","B":"tão pouco","C":"tanto pouco","D":"tampouco que","E":"tão poco"}'::jsonb,
   'A', '"Tampouco" = também não.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Complete: “A decisão foi ___ aos interesses dos servidores.” (sentido de oposição)',
   '{"A":"de encontro","B":"ao encontro","C":"acerca","D":"a cerca","E":"há cerca"}'::jsonb,
   'A', '"De encontro a" = em oposição.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Complete: “O ___ do carro ficou pronto ontem.”',
   '{"A":"conserto","B":"concerto","C":"consêrto","D":"conzerto","E":"consserto"}'::jsonb,
   'A', '"Conserto" = reparo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
