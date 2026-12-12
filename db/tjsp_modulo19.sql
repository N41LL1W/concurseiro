-- TJSP — Bloco I (Língua Portuguesa) — Módulo 19: concordância verbal e nominal — regras avançadas e casos especiais (retoma os Módulos 6 e 9).
-- O texto original não trazia gabarito; as respostas das 20 questões e as 12 complementares foram conferidas para este módulo.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 19 (Módulo 19).
delete from days where track = 'tjsp' and week = 101 and day_number = 19;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 19, 'Concordância verbal e nominal: regras avançadas e casos especiais')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Concordância verbal: sujeito simples e composto, partitivas, "um dos que", porcentagens, frações e coletivos', 40, $$POR QUE ESTE MÓDULO IMPORTA
A banca apresenta frases em que uma pequena alteração no sujeito, no pronome ou na posição de uma expressão muda a concordância correta. Este módulo aprofunda o que foi visto nos Módulos 6 e 9.

CONCORDÂNCIA VERBAL: REGRA GERAL
O verbo concorda com o sujeito em número e pessoa; mais precisamente, com o núcleo do sujeito. "Os servidores do tribunal trabalham diariamente." (núcleo: servidores). Não confunda o núcleo com palavras que apenas o acompanham.
Sujeito simples: o verbo concorda com o único núcleo ("O juiz analisou o processo." "A documentação foi encaminhada.").
Expressões partitivas (a maioria de, a maior parte de, grande parte de, uma parcela de, metade de, a minoria de, parte de): o verbo pode concordar com o núcleo singular ou com o termo plural. "A maioria dos candidatos foi aprovada." / "A maioria dos candidatos foram aprovados." "Metade dos documentos foi analisada." / "Metade dos documentos foram analisados." Não considere automaticamente errado o plural quando a expressão vem com termo plural.

SUJEITO COMPOSTO
Antes do verbo: plural ("O juiz e o escrevente analisaram o processo." "A disciplina e a dedicação são fundamentais."). Depois do verbo: plural ou concordância com o núcleo mais próximo ("Compareceram o juiz e os servidores." / "Compareceu o juiz e os servidores."; a primeira é a geral e recomendada, a segunda é admitida).
Ligado por "ou": exclusão — singular ("João ou Pedro será escolhido."); inclusão ou soma — plural ("A falta de organização ou a ausência de planejamento prejudicam o serviço."); retificação — concorda com o termo mais próximo ("O responsável, ou melhor, os responsáveis foram identificados.").
Ligado por "nem": geralmente plural ("Nem o juiz nem os servidores compareceram.").
Ligado por "com" (companhia): singular ou plural, conforme construção e pontuação ("O diretor com os servidores participou da reunião." / "O diretor, com os servidores, participaram da reunião.").

"UM DOS QUE"
Normalmente o verbo da oração relativa vai ao plural: "Ele é um dos candidatos que mais estudam." Compare: "Ele é o candidato que mais estuda." (singular, antecedente candidato). Memorize: um dos que mais estudam; o único que estuda; um dos servidores que trabalham; o servidor que trabalha.

PORCENTAGENS
Sem especificador: o verbo concorda com o número ("10% foram aprovados." "50% compareceram." "1% faltou."). Com substantivo: concorda com a expressão numérica ou com o substantivo ("30% dos candidatos foram aprovados." "30% da turma foi aprovada." "1% dos servidores faltou." / "faltaram."). Com 1%: "1% dos candidatos compareceu." / "compareceram." Não escolha apenas pelo número: analise a construção toda.

FRAÇÕES
O verbo concorda com o numerador: "Um terço dos candidatos faltou." "Dois terços dos candidatos faltaram." "Um quinto dos documentos foi analisado." "Três quintos dos documentos foram analisados." (1/2, 1/3, 1/5: singular; 2/3, 3/4: plural).

COLETIVOS
Singular em geral: "A equipe venceu a competição." "A multidão permaneceu no local." "O grupo chegou cedo." "O rebanho atravessou a estrada." Com complemento plural: "A equipe de servidores participou da reunião." (direta e recomendável) / "...participaram da reunião." (concordância atrativa).$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Tratamento, que/quem, o pronome SE, verbos impessoais e fenômenos da natureza', 35, $$PRONOMES DE TRATAMENTO
Verbo na 3ª pessoa: "Vossa Excelência decidiu." "Vossa Senhoria informou." "Vossa Excelência apresentou sua decisão." (não "apresentastes").

PRONOME RELATIVO "QUE"
O verbo concorda com o antecedente: "Fui eu que organizei os documentos." "Fomos nós que organizamos os documentos." "Foram os servidores que organizaram os documentos." "Foi o juiz que analisou o processo."

PRONOME RELATIVO "QUEM"
O verbo fica na 3ª pessoa do singular ou concorda com o antecedente: "Fui eu quem organizou os documentos." / "Fui eu quem organizei os documentos." "Foram eles quem resolveu a questão." / "resolveram."

O PRONOME SE
Partícula apassivadora: o verbo concorda com o sujeito paciente. "Vende-se uma casa." "Vendem-se casas." (= Casas são vendidas.) "Aluga-se uma sala." "Alugam-se salas." "Analisou-se o processo." "Analisaram-se os processos."
Índice de indeterminação do sujeito: verbo no singular, com verbos intransitivos, transitivos indiretos e de ligação. "Precisa-se de funcionários." "Vive-se bem naquela cidade." "Trata-se de assuntos importantes." "Confia-se em bons profissionais." "Era-se mais otimista naquela época." Cai muito: "Vendem-se casas." (apassivadora: plural) × "Precisa-se de funcionários." (indeterminação: singular); "Tratam-se de assuntos importantes." (incorreto) × "Trata-se de assuntos importantes." (correto).
Como identificar: o verbo é transitivo direto? A frase passa para a voz passiva analítica? ("Publicam-se editais." → Editais são publicados.) Se não passa e o verbo exige preposição ou é intransitivo, o SE tende a ser índice de indeterminação ("Necessita-se de servidores.").

VERBOS IMPESSOAIS
Ficam na 3ª pessoa do singular. Haver = existir, acontecer, ocorrer: "Há muitos candidatos." "Havia documentos sobre a mesa." "Houve problemas durante a audiência." "Haverá novas oportunidades." "Deve haver soluções." O auxiliar também fica no singular com haver impessoal: "Deve haver problemas." "Poderá haver mudanças." "Pode haver novas vagas." (errado: "Devem haver", "Poderão haver", "Podem haver"). Fazer (tempo decorrido): "Faz dois anos que estudo." "Fazia dez anos que não nos encontrávamos." "Vai fazer cinco anos." Haver (tempo): "Há dois anos trabalho no tribunal." "Há três dias ocorreu a reunião." Ser (horas, datas, distâncias): "É uma hora." "São duas horas." "Hoje são dez de dezembro." "Daqui até o fórum são cinco quilômetros." Com tudo, isto, isso, aquilo, o verbo ser pode concordar com o predicativo: "Tudo são dificuldades." "Isso são problemas antigos." "Nem tudo são flores."

FENÔMENOS DA NATUREZA
Em sentido literal, impessoais: "Choveu durante a madrugada." "Nevou na região." "Trovejou bastante." "Ventou muito ontem." Em sentido figurado, com sujeito expresso: "Choveram críticas sobre a administração." (sujeito: críticas) × "Choveu muito ontem." (fenômeno natural) × "Choveram reclamações." (figurado).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Concordância nominal e palavras especiais', 40, $$CONCORDÂNCIA NOMINAL
Artigos, adjetivos, numerais e pronomes concordam com o substantivo em gênero e número: o servidor dedicado, a servidora dedicada, os servidores dedicados, as servidoras dedicadas.
Adjetivo com mais de um substantivo, depois deles: concorda com o conjunto (masculino plural, se os gêneros forem diferentes) ou com o mais próximo, conforme o sentido. "O juiz e o escrevente foram atenciosos." "A sala e o corredor estavam limpos." "O juiz e a servidora estavam preparados." "A mesa e o armário estavam organizados." Possível: "Comprei um livro e uma revista interessante." (o adjetivo se refere só à revista). Antes dos substantivos: concorda com o mais próximo ("Excelente professor e aluna." "Excelente professora e aluno." "Bela cidade e bairro."). Predicativo de sujeito composto: plural ("O juiz e o escrevente estavam atentos.").

ANEXO, EM ANEXO, INCLUSO, QUITE
Anexo varia: "Segue anexo o documento." "Seguem anexos os documentos." "Segue anexa a certidão." "Seguem anexas as certidões." Em anexo é invariável: "Segue em anexo o documento." "Seguem em anexo os documentos." Incluso varia: "O comprovante está incluso." "As certidões estão inclusas." Quite varia em número: "Estou quite..." "Estamos quites..." "A servidora está quite com suas obrigações."

OBRIGADO, MESMO, PRÓPRIO
Obrigado concorda com quem agradece: obrigado, obrigada, obrigados, obrigadas. Mesmo (= próprio) varia: "Ela mesma elaborou o documento." "Eles mesmos organizaram a reunião." Próprio varia: "Ela própria resolveu a questão." "Eles próprios resolveram."

MEIO, BASTANTE, MUITO, POUCO, CARO
Meio (= metade) varia: "meia maçã", "meio copo", "meio-dia e meia". Meio (= um pouco) é advérbio, invariável: "Ela estava meio cansada." "As candidatas estavam meio nervosas." (errado: "meias cansadas"). Bastante (= muitos) varia: "Havia bastantes candidatos." Bastante advérbio é invariável: "Os candidatos estudaram bastante." "Ela estava bastante preocupada." Muito e pouco: determinantes variam ("Muitos candidatos compareceram." "Poucas servidoras compareceram."); advérbios são invariáveis ("muito cansadas", "pouco confiantes", "estudaram pouco"). Caro e barato: adjetivos variam ("Os produtos são caros."); advérbios não ("Os produtos custaram caro." "foram vendidas barato").

SÓ, ALERTA E MENOS
Só (= sozinho) varia: "Os servidores estavam sós." Só (= somente) é invariável: "Só os candidatos aprovados poderão participar." Alerta, como advérbio, é invariável: "Os servidores ficaram alerta."; como substantivo, varia: "Os alertas foram emitidos." Menos é sempre invariável: "Havia menos candidatas." Nunca "menas".

POSSÍVEL
"Quero respostas as mais claras possíveis." (artigo e adjetivo no plural: possível acompanha o plural). "As soluções mais simples possíveis." "Os documentos mais completos possíveis." Com o mais no singular, possível fica no singular ("o mais claro possível").

É PROIBIDO, É NECESSÁRIO, É BOM
Sem determinante: masculino singular ("É proibido entrada." "É necessário paciência." "É permitido acesso."). Com determinante: concorda com o substantivo ("É proibida a entrada." "É necessária a paciência." "É boa a cautela." "É permitido o acesso."). Pegadinha: o artigo muda a concordância.

NUMERAIS E "HAJA VISTA"
Milhão, bilhão e trilhão são substantivos masculinos: "Dois milhões de reais." "Três bilhões de reais." (errado: "duas milhões"). Mil: "Dois mil candidatos." "Duas mil candidatas." Uma das melhores servidoras; um dos melhores servidores. "Haja vista" — forma tradicionalmente mais segura: verbo no singular ("Haja vista os resultados." "Haja vista as dificuldades encontradas."); encontra-se também "hajam vista".$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Pegadinhas, estratégia e dez regras para memorizar', 15, $$ERROS QUE VOCÊ NÃO PODE COMETER
"Haviam muitos candidatos." → "Havia muitos candidatos." "Fazem dois anos." → "Faz dois anos." "Devem haver problemas." → "Deve haver problemas." "Tratam-se de documentos." → "Trata-se de documentos." "Vende-se casas." → "Vendem-se casas." "Segue anexas os documentos." → "Seguem anexos os documentos." "Ela estava meia cansada." → "meio cansada." "Havia menas pessoas." → "menos pessoas." "As candidatas estavam meias nervosas." → "meio nervosas." "Elas mesmo resolveram." → "mesmas." "Os documentos seguem incluso." → "inclusos." "Obrigado, disse a servidora." → "Obrigada."

COMO RESOLVER
1) Identifique o verbo. 2) Encontre o sujeito. 3) Localize o núcleo. 4) Verifique se há expressão especial. 5) Analise se o verbo é impessoal. 6) Observe se há SE. 7) Confira se o adjetivo concorda com o substantivo. 8) Elimine as alternativas que violam as regras. Exemplo: "_____ muitos documentos no setor, mas ainda não _____ as informações necessárias." — haver com sentido de existir é impessoal (havia); existir tem sujeito (as informações): existiam. Resposta: "Havia / existiam."

DEZ REGRAS
1) O verbo concorda com o núcleo do sujeito. 2) A maioria dos candidatos admite singular ou plural. 3) Sujeito composto normalmente: plural. 4) "Um dos que": plural na oração relativa. 5) "Vendem-se casas": concorda com o paciente. 6) "Precisa-se de funcionários": singular. 7) Haver (existir): singular. 8) Fazer (tempo): singular. 9) Meio (= um pouco): invariável. 10) Anexo, incluso, quite, obrigado, mesmo e próprio variam com o termo a que se referem.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Concordância verbal e nominal', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Fenômenos da natureza, quite, obrigado, haver, bastante e verbos auxiliares.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: frações, haja vista, milhão e mil, possível, haver com auxiliar, tudo + ser, ou, nem, SE e quem.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Ajustes, plano de revisão, checklist e próximo módulo', 8, $$AJUSTES NO MATERIAL ORIGINAL
Questão 5: a alternativa A ("A maioria dos candidatos compareceram à prova") também era admitida pela concordância com o termo plural; foi reescrita para que só a B fique correta. Questão 14: a alternativa A (verbo no singular depois de "um dos candidatos que") foi reescrita para evitar duas respostas defensáveis. Seção de concordância nominal: os exemplos de adjetivo com dois substantivos foram corrigidos e simplificados. Os erros entram automaticamente no caderno de erros do app.

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: sujeito simples, composto e partitivas. Dia 2: porcentagens, frações, pronomes relativos e coletivos. Dia 3: pronome SE e verbos impessoais. Dia 4: concordância nominal e expressões especiais. Dia 5: refazer as 20 questões e revisar os erros.

CHECKLIST
Identifico o núcleo do sujeito; resolvo sujeito composto; diferencio partícula apassivadora de índice de indeterminação; aplico haver e fazer; resolvo porcentagens e frações; concordo com que e quem; aplico anexo, incluso e quite; diferencio meio, bastante e muito; resolvo "é proibido" × "é proibida"; identifico erros de concordância em textos administrativos.

PRÓXIMO MÓDULO
Módulo 20 — regência verbal e nominal, crase e relações entre regência e sentido (aprofundamento do Módulo 7).
Marque este bloco como concluído para fechar o Módulo 19.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância verbal está correta.',
   '{"A":"Haviam muitos candidatos aguardando atendimento.","B":"Fazem três anos que o servidor trabalha no tribunal.","C":"Existem documentos pendentes de análise.","D":"Deve haverem novas oportunidades.","E":"Houveram problemas durante a audiência."}'::jsonb,
   'C', '"Existir" concorda com o sujeito. "Haver" (existir) e "fazer" (tempo) são impessoais, e o auxiliar de haver impessoal também fica no singular.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância com o pronome SE.',
   '{"A":"Vendem-se uma casa no bairro.","B":"Precisa-se de novos servidores.","C":"Tratam-se de questões administrativas.","D":"Aluga-se salas comerciais.","E":"Necessitam-se de funcionários."}'::jsonb,
   'B', '"Precisar de" pede singular (índice de indeterminação). A: "vende-se uma casa"; C: "trata-se"; D: "alugam-se"; E: "necessita-se".'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A frase que apresenta concordância correta é:',
   '{"A":"Segue anexo as certidões solicitadas.","B":"Seguem anexas as certidões solicitadas.","C":"Segue anexas as certidões solicitadas.","D":"Seguem anexo as certidões solicitadas.","E":"Segue anexos as certidões solicitadas."}'::jsonb,
   'B', '"Seguem" e "anexas" concordam com "as certidões".'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"As candidatas estavam meias preocupadas.","B":"Os servidores estavam bastantes cansados.","C":"As funcionárias ficaram meio nervosas.","D":"Havia menas pessoas na sala.","E":"As servidoras estavam bastante preocupadas e bastantes nervosas."}'::jsonb,
   'C', '"Meio" (= um pouco) é advérbio e invariável. "Bastante" advérbio também não varia; "menos" é invariável.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'A alternativa em que a concordância verbal está correta é:',
   '{"A":"A maioria dos candidato compareceram à prova.","B":"A maioria dos candidatos compareceu à prova.","C":"A maioria dos candidato compareceu à prova.","D":"A maioria dos candidatos compareceu e compareceram à prova.","E":"A maioria dos candidatos comparecestes à prova."}'::jsonb,
   'B', 'Expressão partitiva: verbo no singular, concordando com "maioria" (o plural também seria admitido, mas aparece aqui com erros nas demais). (Alternativa A reescrita em relação ao material original.)'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância com porcentagem.',
   '{"A":"30% da turma foram aprovada.","B":"30% dos candidatos foi aprovado.","C":"30% da turma foi aprovada.","D":"30% das candidatas foi aprovados.","E":"30% do grupo foram aprovado."}'::jsonb,
   'C', '"Da turma" é singular: o verbo concorda com o especificador ("foi aprovada").'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância com o pronome relativo QUE está correta.',
   '{"A":"Fui eu que organizou os documentos.","B":"Fomos nós que organizou os documentos.","C":"Foram os servidores que organizaram os processos.","D":"Foram eles que resolveu a questão.","E":"Foi nós que elaboramos o relatório."}'::jsonb,
   'C', 'O verbo concorda com o antecedente: "os servidores... organizaram".'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'A frase correta é:',
   '{"A":"Nem o juiz nem os servidores compareceu.","B":"Nem o juiz nem os servidores compareceram.","C":"Nem o juiz nem os servidores comparecestes.","D":"Nem o juiz nem os servidores compareceria.","E":"Nem o juiz nem os servidores comparecera."}'::jsonb,
   'B', 'Com "nem... nem", o verbo normalmente vai ao plural.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância nominal.',
   '{"A":"É proibida entrada de pessoas não autorizadas.","B":"É proibido a entrada de pessoas não autorizadas.","C":"É proibida a entrada de pessoas não autorizadas.","D":"É proibidos a entrada de pessoas não autorizadas.","E":"É proibido as entradas de pessoas não autorizadas."}'::jsonb,
   'C', 'Com artigo ("a entrada"), concorda com o substantivo.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Os documentos seguem incluso no processo.","B":"As certidões seguem inclusos no processo.","C":"Os documentos seguem inclusos no processo.","D":"As certidões segue inclusa no processo.","E":"Os documentos segue inclusos no processo."}'::jsonb,
   'C', '"Inclusos" concorda com "os documentos".'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'A alternativa em que o verbo está corretamente empregado é:',
   '{"A":"Choveram muito durante a madrugada.","B":"Choveram críticas sobre a administração.","C":"Choveu reclamações dos servidores.","D":"Trovejaram muito ontem.","E":"Nevaram durante toda a noite."}'::jsonb,
   'B', 'Em sentido figurado, "críticas" é sujeito e o verbo vai ao plural. Em sentido literal, os verbos de fenômeno são impessoais (choveu, trovejou, nevou).'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"Os servidores estavam quite com suas obrigações.","B":"As servidoras estavam quites com suas obrigações.","C":"As servidoras estava quites com suas obrigações.","D":"Os servidores estava quite com suas obrigações.","E":"As servidoras estavam quite com suas obrigações."}'::jsonb,
   'B', '"Quite" varia em número: "quites".'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego de “obrigado”.',
   '{"A":"A servidora agradeceu: obrigado.","B":"Os servidores agradeceram: obrigada.","C":"A servidora agradeceu: obrigada.","D":"As servidoras agradeceram: obrigado.","E":"A servidora agradeceu: obrigados."}'::jsonb,
   'C', '"Obrigado" concorda com quem agradece.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'A concordância verbal está correta em:',
   '{"A":"Um dos candidatos que mais estuda foram aprovados.","B":"Um dos candidatos que mais estudam foi aprovado.","C":"Um dos candidatos que mais estudamos foi aprovado.","D":"Um dos candidatos que mais estudas foi aprovado.","E":"Um dos candidatos que mais estudou foram aprovado."}'::jsonb,
   'B', '"Que mais estudam" concorda com "candidatos"; "foi aprovado" concorda com "um". (Alternativa A reescrita em relação ao material original.)'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"São uma hora da tarde.","B":"É duas horas da tarde.","C":"São duas horas da tarde.","D":"É dez horas da manhã.","E":"São uma hora e meia da tarde."}'::jsonb,
   'C', 'O verbo ser concorda com o número de horas: "são duas horas"; "é uma hora".'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância nominal.',
   '{"A":"Ela própria organizou os documentos.","B":"Ela próprio organizou os documentos.","C":"Eles própria organizaram os documentos.","D":"Elas próprio organizaram os documentos.","E":"Eles mesmas organizaram os documentos."}'::jsonb,
   'A', '"Próprio" concorda com o pronome a que se refere: "ela própria".'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'A alternativa em que o verbo haver está corretamente empregado é:',
   '{"A":"Haviam ocorrido várias reuniões.","B":"Houveram muitas reclamações.","C":"Havia ocorrido várias reuniões.","D":"Hão muitos processos pendentes.","E":"Haviam documentos na mesa."}'::jsonb,
   'A', 'Em "haviam ocorrido", "haver" é auxiliar do tempo composto de "ocorrer" e concorda com "reuniões". Haver existencial é impessoal (B, D, E erradas).'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância está correta.',
   '{"A":"O juiz e a servidora estavam atentos.","B":"O juiz e a servidora estava atento.","C":"O juiz e a servidora estavam atenta.","D":"O juiz e a servidora estava atentas.","E":"O juiz e a servidora estavam atentas."}'::jsonb,
   'A', 'Sujeito composto de gêneros diferentes: verbo no plural e predicativo no masculino plural.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego de “bastante” está correto.',
   '{"A":"Havia bastante candidatos na sala.","B":"As servidoras trabalharam bastantes.","C":"Os candidatos estavam bastantes preparados.","D":"Havia bastantes documentos para analisar.","E":"As candidatas estavam bastantes cansadas."}'::jsonb,
   'D', '"Bastantes" (= muitos) acompanha o substantivo e varia. Como advérbio ("trabalharam bastante", "bastante preparados"), é invariável.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à concordância verbal.',
   '{"A":"Devem haver novas vagas no tribunal.","B":"Pode haver novas vagas no tribunal.","C":"Podem haver novas vagas no tribunal.","D":"Houveram novas vagas no tribunal.","E":"Haviam de existir novas vagas e pode haverem oportunidades."}'::jsonb,
   'B', 'Haver impessoal: o auxiliar fica no singular ("pode haver").'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Complete: “Dois terços dos candidatos ________ aprovados.”',
   '{"A":"foi","B":"foram","C":"será","D":"estava","E":"sendo"}'::jsonb,
   'B', 'O verbo concorda com o numerador (dois): plural.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Complete: “Um terço dos documentos ________ analisado.”',
   '{"A":"foram","B":"foi","C":"eram","D":"forem","E":"fossem"}'::jsonb,
   'B', 'Numerador "um": verbo no singular.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa em que “haja vista” está empregado na forma tradicionalmente mais segura.',
   '{"A":"Haja vista os resultados.","B":"Haver vista os resultados.","C":"Hão vista os resultados.","D":"Houve vista os resultados.","E":"Há vista os resultados."}'::jsonb,
   'A', '"Haja vista" (verbo no singular) é a forma mais segura; "hajam vista" também aparece, mas é menos indicada.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Duas milhões de pessoas.","B":"Dois milhões de pessoas.","C":"Dois milhão de pessoas.","D":"Duas milhão de pessoas.","E":"Dois milhões pessoas."}'::jsonb,
   'B', '"Milhão" é substantivo masculino: "dois milhões de pessoas".'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Dois mil candidatas.","B":"Duas mil candidatas.","C":"Dois milhões candidatas.","D":"Duas milhas candidatas.","E":"Duas mil candidata."}'::jsonb,
   'B', '"Mil" é numeral e concorda em gênero com o substantivo: "duas mil candidatas".'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Quero as respostas mais claras possível.","B":"Quero as respostas mais claras possíveis.","C":"Quero as respostas mais clara possíveis.","D":"Quero as resposta mais claras possíveis.","E":"Quero as respostas mais clara possível."}'::jsonb,
   'B', 'Com expressão plural ("as respostas mais claras"), "possível" concorda: "possíveis".'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Devem haver problemas.","B":"Deve haver problemas.","C":"Deviam haver problemas.","D":"Devem haverem problemas.","E":"Podem haver problemas."}'::jsonb,
   'B', 'Haver impessoal: o auxiliar fica no singular.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “Nem tudo são flores”, o verbo “ser” concorda com:',
   '{"A":"O sujeito “tudo”.","B":"O predicativo “flores”.","C":"O verbo “ser”.","D":"O adjunto adverbial.","E":"Nenhum termo."}'::jsonb,
   'B', 'Com sujeito "tudo/isso/aquilo" e predicativo plural, o verbo ser pode concordar com o predicativo.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Complete: “Maria ou Ana ________ nomeada para o cargo único.”',
   '{"A":"serão","B":"será","C":"foram","D":"são","E":"seriam"}'::jsonb,
   'B', '"Ou" com ideia de exclusão (cargo único): singular.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Complete: “Nem a diretora nem os funcionários ________ a proposta.”',
   '{"A":"aceitou","B":"aceitaram","C":"aceitara","D":"aceitaria","E":"aceitando"}'::jsonb,
   'B', '"Nem... nem" com sujeito composto: plural.'),
  ((select id from b_x3), 31, 'Língua Portuguesa',
   'Assinale a alternativa em que o “se” é índice de indeterminação do sujeito.',
   '{"A":"Vendem-se casas.","B":"Alugam-se salas.","C":"Trata-se de assuntos importantes.","D":"Publicaram-se os editais.","E":"Analisam-se os recursos."}'::jsonb,
   'C', '"Tratar-se de" é transitivo indireto: sujeito indeterminado e verbo no singular. As demais são voz passiva sintética.'),
  ((select id from b_x3), 32, 'Língua Portuguesa',
   'Complete, com o verbo na 3ª pessoa do singular: “Fui eu quem ________ o relatório.”',
   '{"A":"organizaram","B":"organizou","C":"organizamos","D":"organizaste","E":"organizarão"}'::jsonb,
   'B', 'Com "quem" sujeito, o verbo pode ficar na 3ª pessoa do singular ("organizou") ou concordar com o antecedente ("organizei").')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
