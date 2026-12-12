-- TJSP — Bloco I (Língua Portuguesa) — Módulo 20: regência verbal e nominal, crase e relações entre regência e sentido (aprofunda o Módulo 7).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 20 (Módulo 20).
delete from days where track = 'tjsp' and week = 101 and day_number = 20;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 20, 'Regência verbal e nominal, crase e relações entre regência e sentido (aprofundamento)')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Regência: conceito e principais verbos', 40, $$REGÊNCIA: CONCEITO
Relação de dependência entre uma palavra e seu complemento; pode exigir ou não preposição. Regência verbal: entre o verbo e seu complemento ("O servidor obedeceu ao regulamento." "O candidato assistiu à palestra."). Regência nominal: entre um nome (substantivo, adjetivo ou advérbio) e seu complemento ("O servidor tinha obediência ao regulamento." "O candidato estava atento às instruções."). A preposição pode ser exigida pelo verbo ou pelo nome.

ASSISTIR
Ver, presenciar: assistir a ("Assisti à sessão."). Prestar assistência: assistir alguém ("O médico assistiu o paciente."). Caber, pertencer como direito: assistir a ("Esse direito assiste ao servidor."). Morar, residir (uso formal): assistir em ("Ele assiste em Ribeirão Preto."). Pegadinha: no sentido de presenciar, a norma tradicional exige "a": "Assisti ao julgamento." (incorreto: "Assisti o julgamento.")

ASPIRAR
Respirar, sorver: aspirar algo ("Aspirou o perfume."). Desejar, pretender: aspirar a algo ("Aspira ao cargo."; "Ela aspira à aprovação."). No sentido de desejar não se retira a preposição (errado: "aspira a aprovação", sem o "à").

VISAR
Mirar, apontar: visar algo ("O policial visou o alvo."). Dar visto: visar algo ("O chefe visou o documento."). Ter como objetivo: visar a algo ("O projeto visa à melhoria do serviço.").

PREFERIR
Estrutura recomendada: preferir uma coisa a outra. "Prefiro estudar Português a estudar Matemática." Incorreto: "Prefiro mais estudar Português do que Matemática." / "Prefiro antes estudar Português do que Matemática." Não use os reforços "mais" e "antes" nem "do que".

OBEDECER E DESOBEDECER
Transitivos indiretos, com "a": "O servidor obedeceu ao regulamento." "O funcionário desobedeceu às determinações." Na voz passiva: "As determinações foram obedecidas pelos funcionários."

PAGAR E PERDOAR
Coisa sem preposição, pessoa com "a": "O cidadão pagou a taxa." "O cidadão pagou ao funcionário." "O juiz perdoou a dívida." "O juiz perdoou ao réu."

INFORMAR, AVISAR E COMUNICAR
Informar algo a alguém; informar alguém de/sobre algo; avisar algo a alguém; avisar alguém de algo; comunicar algo a alguém; comunicar alguém de algo. "O servidor informou o resultado ao candidato." "O servidor informou o candidato sobre o resultado." "A secretaria comunicou a decisão aos interessados." Não misture as estruturas.

IMPLICAR
Acarretar, ocasionar: implicar algo ("A falha implicou a anulação."). Antipatizar: implicar com alguém ("Ele implica com o colega."). Envolver: implicar alguém em algo ("O fato implicou o servidor no processo."). Na norma tradicional, com sentido de acarretar é transitivo direto: "A decisão implicou a revisão do procedimento." (evite: "implicou na revisão").

CHEGAR E IR
Destino com "a": "Cheguei ao fórum." "Fui à secretaria." "O servidor chegou à audiência." ("Cheguei no fórum" é comum na fala; a banca costuma privilegiar "ao fórum".)

NAMORAR
Na norma tradicional, transitivo direto: "Ela namora o colega." (evite: "namora com o colega").

ESQUECER E LEMBRAR
Sem pronome, sem preposição ("Esqueci o documento." "Lembrei a data."). Com pronome, "de" ("Esqueci-me do documento." "Lembrei-me da data.").

SIMPATIZAR E ANTIPATIZAR
Com "com", sem pronome reflexivo: "Simpatizei com o candidato." (errado: "Me simpatizei com o candidato.")$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Regência que muda o sentido e regência nominal', 30, $$VERBOS CUJA REGÊNCIA MUDA O SENTIDO
Assistir ao julgamento (presenciar) × assistir o paciente (prestar assistência). Aspirar o ar (respirar) × aspirar ao cargo (desejar). Visar o documento (dar visto) × visar ao sucesso (ter como objetivo). Proceder à análise (realizar) × "O argumento procede" (ser verdadeiro) × "O candidato procede de outra cidade" (origem). Querer o cargo (desejar) × querer ao filho (estimar, amar).
Proceder é importante em provas de tribunais: "O servidor procedeu à conferência dos documentos." (realizou); "A informação não procede." (não é verdadeira); "O candidato procede de outra cidade." (origem).

REGÊNCIA NOMINAL
O nome exige preposição para completar o sentido. Principais: acessível a (serviço acessível a todos); acostumado a/com; adaptado a; apto a/para; atento a; avesso a; compatível com; contente com/de; contrário a; desfavorável a; dúvida acerca de/sobre; favorável a; fiel a; grato a/por (grato pela ajuda); imune a; incompatível com; necessário a/para; preferível a; prejudicial a; próximo a/de; relacionado a/com; residente em; responsável por; sensível a; útil a/para.
Identificação: "O servidor estava favorável à decisão." × "O servidor tinha preferência pela decisão." "O candidato estava apto ao cargo." × "O candidato tinha aptidão para o cargo." Não basta memorizar a palavra isolada: observe a construção e o sentido.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Crase: conceito, casos obrigatórios, proibidos e facultativos', 35, $$CRASE: CONCEITO E FORMAÇÃO
Fusão de duas vogais idênticas: preposição "a" (exigida por um termo anterior) + artigo feminino "a" (do termo seguinte) = à. "Obedeceu a + a determinação = Obedeceu à determinação." Não há crase só porque uma palavra feminina vem depois de "a": é preciso verificar se a preposição é exigida e se há artigo feminino.

CRASE OBRIGATÓRIA
Antes de palavra feminina determinada, se o termo anterior exige "a": "O servidor obedeceu à determinação." "O candidato referiu-se à prova." "A decisão foi favorável à servidora." "O funcionário entregou o documento à diretora."
Locuções femininas (adverbiais, prepositivas, conjuntivas): à tarde, à noite, às vezes, à medida que, à proporção que, à procura de, à espera de, à disposição, à vontade, à direita. "A audiência ocorrerá à tarde." "À medida que estudava, melhorava." "Saiu à procura do documento." "Ficou à espera do resultado."
Horas determinadas: "A prova começará às 13 horas." "O atendimento ocorrerá às 16h30." "A audiência foi marcada à uma hora." Sem crase: "após as 14 horas", "entre as 8 e as 17 horas", "para as 15 horas".
"À moda de" subentendido, mesmo antes de masculino: "Escreveu um texto à Machado de Assis." "Preparou um prato à francesa." "Fez um gol à Pelé."

CRASE PROIBIDA
Antes de palavras masculinas ("Andava a pé." "Pagamento a prazo." "Documento enviado a lápis"). Antes de verbos ("Começou a estudar." "Voltou a trabalhar." "Passou a compreender a matéria."). Antes de pronomes pessoais ("Entreguei o documento a ela." "Expliquei a situação a você."). Antes de pronomes indefinidos ("Entregou o documento a alguém." "Referiu-se a qualquer pessoa." "Não contou o fato a ninguém."). Antes de artigos indefinidos ("Referiu-se a uma candidata."). Entre palavras repetidas ("cara a cara", "frente a frente", "gota a gota", "dia a dia"). Antes de nomes de cidades que não admitem artigo ("Fui a Brasília." "Cheguei a Curitiba." "Retornei a Ribeirão Preto.") × os que admitem ("Fui à Bahia." "Retornei à França.").

CRASE FACULTATIVA
Antes de possessivos femininos no singular ("Entreguei o documento a minha chefe." / "à minha chefe."); antes de nomes próprios femininos ("Entreguei a correspondência a Maria." / "à Maria."); depois de "até" ("Caminhou até a entrada." / "até à entrada.").$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Crase: demonstrativos, relativos, expressões, método e pegadinhas', 25, $$CRASE COM DEMONSTRATIVOS
Antes de aquele, aquela, aqueles, aquelas, aquilo, quando o termo anterior exige "a": "Refiro-me àquele processo." "O servidor deu atenção àquela solicitação." "O candidato não se referiu àquilo." "A decisão foi favorável àqueles servidores." Macete: substitua por "a este", "a esta", "a isto"; se aparecer a preposição "a", a crase fica identificada. Não há crase antes de este, esse, isto, isso, esta, essa.

CRASE E PRONOMES RELATIVOS
Antes de "que", normalmente não há crase ("A decisão a que me referi foi publicada." "A regra a que obedecemos é importante." — há preposição, mas não há artigo). Antes de "a qual" e "as quais", pode haver crase se a regência exige "a" ("A norma à qual obedeci foi alterada." "As regras às quais fiz referência são importantes."). "A regra a que me referi." e "A regra à qual me referi." podem estar corretas.

EXPRESSÕES QUE CONFUNDEM
A prazo (sem crase); à vista (com); a pé (sem); à noite (com); a partir de (sem); à medida que (com); a princípio (sem); em princípio (sem); à disposição (com); a distância (sem, em sentido genérico); à distância de dez metros (com, distância determinada). "O servidor observava o local a distância." × "O servidor observava o local à distância de dez metros."

MÉTODO
Teste da substituição pelo masculino: "A servidora dirigiu-se à secretaria." → "dirigiu-se ao setor." "O candidato entregou o documento à diretora." → "ao diretor." O teste não substitui a análise da regência: verifique se a preposição realmente é exigida.

PEGADINHAS CLÁSSICAS
1) Trocar "assistir ao julgamento" por "assistir o julgamento" (sentido de presenciar). 2) "Preferir mais uma coisa do que outra." 3) Retirar a preposição de "obedecer a". 4) "Aspirar o cargo" no sentido de desejar. 5) Crase antes de verbo. 6) Crase antes de palavra masculina. 7) Esquecer a crase em locução feminina. 8) Confundir "a" artigo com "a" preposição. 9) Crase antes de pronome pessoal. 10) Confundir "a qual" com "à qual".

RESUMO
Assistir (ver): assistir a. Aspirar (desejar): aspirar a. Visar (objetivar): visar a. Obedecer: obedecer a. Preferir: preferir X a Y. Simpatizar: simpatizar com. Chegar: chegar a. Ir: ir a. Esquecer-se e lembrar-se: de. Proceder (realizar): proceder a. Favorável a; contrário a; compatível com; responsável por.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Regência e crase', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Regência nominal, demonstrativos, relativos e misturas de regência com crase.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: proceder, querer, namorar, esquecer/lembrar, regência nominal, horas, à distância, a princípio, à vista, até, que e preferir.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Ajustes, plano de revisão e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
Questão 9: o texto trazia uma observação de ambiguidade; o enunciado foi reescrito com a estrutura "informar algo a alguém" (informou à candidata a decisão administrativa), e a resposta é a alternativa B. Texto: o exemplo de "aspirar" foi corrigido e o exemplo de regência nominal de "acessível" foi reescrito. Os erros entram automaticamente no caderno de erros do app.

PLANO DE REVISÃO
Dia 1: revisar os verbos e suas regências; criar exemplos próprios. Dia 2: memorizar a regência nominal. Dia 3: revisar crase obrigatória, proibida e facultativa. Dia 4: questões misturando regência e crase. Dia 5: refazer as erradas e explicar a regra de cada uma. A banca costuma modificar o sentido do verbo, trocar a preposição ou inserir crase indevida: não basta decorar que um verbo exige preposição.

PRÓXIMO MÓDULO
Módulo 21 — colocação pronominal: próclise, mesóclise e ênclise, casos obrigatórios e facultativos (retoma o Módulo 8). Depois, a revisão geral e o simulado de Português fecham o Bloco I.
Marque este bloco como concluído para fechar o Módulo 20.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência verbal está de acordo com a norma-padrão.',
   '{"A":"O candidato assistiu o julgamento atentamente.","B":"O servidor obedeceu o regulamento interno.","C":"A funcionária aspirava ao cargo de chefia.","D":"O cidadão chegou no fórum às oito horas.","E":"O juiz preferiu mais a primeira proposta."}'::jsonb,
   'C', '"Aspirar" (desejar) exige "a". A: assistir ao; B: obedecer ao; D: chegar ao; E: sem o reforço "mais".'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a frase correta quanto à regência do verbo esquecer.',
   '{"A":"Esqueci-me o compromisso.","B":"Esqueci do compromisso, sem me pronunciar.","C":"Esqueci-me do compromisso.","D":"Me esqueci o compromisso.","E":"Esqueci ao compromisso."}'::jsonb,
   'C', 'Com pronome (esquecer-se), exige "de". Sem pronome, é transitivo direto ("Esqueci o compromisso").'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A alternativa em que o verbo “visar” está corretamente empregado no sentido de ter como objetivo é:',
   '{"A":"O projeto visa a melhoria do atendimento.","B":"O projeto visa à melhoria do atendimento.","C":"O projeto visa na melhoria do atendimento.","D":"O projeto visa com a melhoria do atendimento.","E":"O projeto visa pela melhoria do atendimento."}'::jsonb,
   'B', 'Com sentido de objetivar, "visar a": "visa à melhoria" (a + a = à).'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta segundo a norma-padrão.',
   '{"A":"Prefiro mais estudar a trabalhar.","B":"Prefiro estudar do que trabalhar.","C":"Prefiro estudar a trabalhar.","D":"Prefiro antes estudar que trabalhar.","E":"Prefiro estudar do que a trabalhar."}'::jsonb,
   'C', 'Estrutura tradicional: preferir uma coisa a outra, sem "mais", "antes" ou "do que".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'A regência nominal está correta em:',
   '{"A":"O servidor estava favorável com a proposta.","B":"O candidato estava apto ao exercício do cargo.","C":"A decisão era incompatível à norma.","D":"O funcionário estava atento com as orientações.","E":"O procedimento era prejudicial com o serviço."}'::jsonb,
   'B', 'Apto a/para. Favorável a; incompatível com; atento a; prejudicial a.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da crase está correto.',
   '{"A":"O servidor começou à preencher o formulário.","B":"O documento foi entregue à diretora.","C":"O candidato caminhou à pé até o fórum.","D":"O atendimento ocorrerá à partir das 13 horas.","E":"O funcionário dirigiu-se à ela."}'::jsonb,
   'B', 'Entregar a + a diretora = à diretora. Não há crase antes de verbo, palavra masculina, "partir" ou pronome pessoal.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase é obrigatória.',
   '{"A":"Entreguei o documento a minha irmã.","B":"O servidor chegou a Brasília.","C":"A reunião começará às 14 horas.","D":"O candidato começou a estudar.","E":"O funcionário dirigiu-se a ela."}'::jsonb,
   'C', 'Horas determinadas levam crase. A: facultativa; B, D e E: sem crase.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'A alternativa em que a crase foi empregada incorretamente é:',
   '{"A":"O servidor ficou à disposição da chefia.","B":"A audiência ocorrerá à tarde.","C":"O candidato referiu-se àquela decisão.","D":"O funcionário entregou o documento à ela.","E":"A medida foi aplicada às servidoras."}'::jsonb,
   'D', 'Não há crase antes de pronome pessoal: "a ela".'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Complete (informar algo a alguém): “O servidor informou ___ candidata ___ decisão administrativa.”',
   '{"A":"a – a","B":"à – a","C":"a – à","D":"à – à","E":"a – de"}'::jsonb,
   'B', '"Informou à candidata a decisão": a + a = à (objeto indireto) e "a" artigo (objeto direto). (Enunciado reescrito para eliminar ambiguidade.)'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em qual alternativa o verbo “assistir” tem o sentido de prestar assistência?',
   '{"A":"Assistimos à sessão do tribunal.","B":"O advogado assistiu ao julgamento.","C":"O médico assistiu o paciente.","D":"Os servidores assistiram à palestra.","E":"O público assistiu ao evento."}'::jsonb,
   'C', 'No sentido de ajudar, "assistir" é transitivo direto. Nas demais, significa presenciar e pede "a".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao uso de crase antes de demonstrativo.',
   '{"A":"O servidor fez referência àquele processo.","B":"O candidato obedeceu à esse regulamento.","C":"A decisão foi favorável à esta servidora.","D":"O funcionário dirigiu-se à aquilo.","E":"O juiz deu atenção à cada pedido."}'::jsonb,
   'A', 'Antes de aquele/aquela/aquilo, a + aquele = àquele. Não há crase antes de este/esse, nem antes de "cada".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a regência de “proceder” está correta.',
   '{"A":"O servidor procedeu a análise dos documentos.","B":"O servidor procedeu à análise dos documentos.","C":"O servidor procedeu na análise dos documentos.","D":"O servidor procedeu com a análise dos documentos.","E":"O servidor procedeu pela análise dos documentos."}'::jsonb,
   'B', 'Proceder (realizar) rege "a": "procedeu à análise".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'A frase que apresenta regência nominal correta é:',
   '{"A":"A medida é contrária com o regulamento.","B":"O servidor é responsável pelo setor.","C":"O candidato está sensível com as críticas.","D":"O procedimento é compatível à norma.","E":"O funcionário é fiel com seus princípios."}'::jsonb,
   'B', 'Responsável por. Contrário a; sensível a; compatível com; fiel a.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o uso da crase é facultativo.',
   '{"A":"O servidor foi à repartição.","B":"Entreguei o documento à minha chefe.","C":"A reunião ocorrerá às 10 horas.","D":"O candidato dirigiu-se àquela sala.","E":"O funcionário ficou à espera."}'::jsonb,
   'B', 'Antes de possessivo feminino singular, a crase é facultativa. As demais são obrigatórias.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência.',
   '{"A":"O servidor simpatizou-se com a proposta.","B":"O funcionário namorava com a colega.","C":"O cidadão pagou a taxa ao atendente.","D":"O candidato obedeceu o edital.","E":"O servidor aspirava o cargo de chefia."}'::jsonb,
   'C', '"Pagar a taxa (coisa) ao atendente (pessoa)". Os demais violam a regência tradicional (simpatizar com; namorar alguém; obedecer a; aspirar a).'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase foi corretamente empregada.',
   '{"A":"O servidor ficou cara à cara com o chefe.","B":"O candidato foi à pé ao local da prova.","C":"A decisão foi tomada à revelia do interessado.","D":"O funcionário começou à trabalhar cedo.","E":"O atendimento será feito à partir das oito."}'::jsonb,
   'C', '"À revelia de" é locução prepositiva feminina. Não há crase entre palavras repetidas, antes de masculino, de verbo ou em "a partir".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à regência do verbo implicar.',
   '{"A":"A decisão implicou na revisão do procedimento.","B":"A falha implicou a anulação do ato.","C":"O atraso implicou com a suspensão.","D":"A medida implicou pela alteração.","E":"O erro implicou de uma correção."}'::jsonb,
   'B', 'Com sentido de acarretar, implicar é transitivo direto.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'A alternativa em que a crase está corretamente empregada antes de pronome relativo é:',
   '{"A":"A norma à que obedeci foi publicada.","B":"A norma a qual obedeci foi publicada.","C":"A norma à qual obedeci foi publicada.","D":"A norma à quem obedeci foi publicada.","E":"A norma a cuja obedeci foi publicada."}'::jsonb,
   'C', 'Obedecer a + a norma: "à qual". Antes de "que" não há crase; "quem" e "cuja" não admitem artigo.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Complete: “O servidor chegou ___ repartição e dirigiu-se ___ sala da chefia.”',
   '{"A":"a – a","B":"à – à","C":"a – à","D":"à – a","E":"na – na"}'::jsonb,
   'B', 'Chegar a e dirigir-se a, seguidos de palavra feminina com artigo: à repartição, à sala.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa inteiramente de acordo com a norma-padrão.',
   '{"A":"O servidor assistiu o evento e obedeceu o regulamento.","B":"O servidor aspirava à função e era favorável à proposta.","C":"O candidato preferia mais a primeira opção e chegou no fórum.","D":"O funcionário simpatizou-se com a equipe e referiu-se a ela.","E":"O juiz procedeu a análise e comunicou o resultado à todos."}'::jsonb,
   'B', 'B está correta nas duas orações. A: assistiu ao/obedeceu ao; C: sem "mais" e "chegou ao"; D: "simpatizou com"; E: "procedeu à" e "a todos".'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Em “A informação não procede”, o verbo “proceder” significa:',
   '{"A":"É realizada.","B":"Não é verdadeira.","C":"Origina-se.","D":"É confirmada.","E":"É dispensada."}'::jsonb,
   'B', '"Proceder" (sem complemento): ter fundamento, ser verdadeiro.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Em “Quero ao meu filho”, o verbo “querer” significa:',
   '{"A":"Desejar possuir.","B":"Estimar, amar.","C":"Exigir.","D":"Ordenar.","E":"Pretender."}'::jsonb,
   'B', '"Querer a alguém" = estimar, amar; "querer algo" = desejar.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Segundo a norma tradicional, está correta:',
   '{"A":"Ela namora com o colega.","B":"Ela namora o colega.","C":"Ela namora ao colega.","D":"Ela namora do colega.","E":"Ela namora no colega."}'::jsonb,
   'B', '"Namorar" é transitivo direto na norma tradicional.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa INCORRETA quanto a esquecer e lembrar.',
   '{"A":"Esqueci o documento.","B":"Esqueci-me do documento.","C":"Lembrei a data.","D":"Lembrei-me da data.","E":"Lembrei-me a data."}'::jsonb,
   'E', 'Com pronome (lembrar-se), exige "de": "lembrei-me da data".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Complete: “O servidor é grato ________ ajuda recebida.”',
   '{"A":"à","B":"pela","C":"de","D":"com","E":"em"}'::jsonb,
   'B', '"Grato a alguém por algo": "grato pela ajuda".'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Complete: “A audiência começará ________ 14 horas.”',
   '{"A":"as","B":"às","C":"à","D":"a","E":"há"}'::jsonb,
   'B', 'Horas determinadas: a + as = às.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase está correta.',
   '{"A":"Ficou à distância de dez metros do fórum.","B":"Ficou à dez metros do fórum.","C":"Ficou à pé.","D":"Começou à estudar.","E":"Falou à ela."}'::jsonb,
   'A', 'Distância determinada leva crase ("à distância de dez metros"). Não há crase antes de numeral cardinal, masculino, verbo ou pronome pessoal.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à crase.',
   '{"A":"À princípio, não houve problemas.","B":"A princípio, não houve problemas.","C":"Há princípio, não houve problemas.","D":"Á princípio, não houve problemas.","E":"Às princípio, não houve problemas."}'::jsonb,
   'B', '"A princípio" (= inicialmente) não leva crase.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa em que a crase está correta.',
   '{"A":"Pagamento à prazo.","B":"Pagamento à vista.","C":"Pagamento a vista.","D":"Pagamento à lápis.","E":"Pagamento à dinheiro."}'::jsonb,
   'B', '"À vista" é locução adverbial feminina; "a prazo", "a lápis" e "a dinheiro" não levam crase.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “Caminhou até a entrada” e “Caminhou até à entrada”, a crase é:',
   '{"A":"Obrigatória.","B":"Proibida.","C":"Facultativa.","D":"Incorreta em ambas.","E":"Exigida pelo verbo."}'::jsonb,
   'C', 'Depois da preposição "até", a crase é facultativa.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Em “A norma a que me referi”, não há crase porque:',
   '{"A":"Não há artigo feminino antes do pronome “que”.","B":"O verbo não exige preposição.","C":"“Norma” é masculina.","D":"“Referir-se” é intransitivo.","E":"Há verbo no infinitivo."}'::jsonb,
   'A', 'O pronome relativo "que" não admite artigo: existe a preposição "a", mas sem artigo para fundir.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Prefiro café a chá.","B":"Prefiro mais café do que chá.","C":"Prefiro antes café que chá.","D":"Prefiro café do que chá.","E":"Prefiro café de que chá."}'::jsonb,
   'A', 'Estrutura tradicional: preferir uma coisa a outra.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
