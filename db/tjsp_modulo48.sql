-- TJSP — Bloco I (Língua Portuguesa) — Módulo 48: revisão geral de sintaxe, funções sintáticas e análise de períodos.
-- O texto original não trazia gabarito; as respostas das 25 questões foram conferidas, a questão 21 foi ajustada e foram acrescentadas 12 complementares (26 a 37).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 48 (Módulo 48).
delete from days where track = 'tjsp' and week = 101 and day_number = 48;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 48, 'Revisão geral de sintaxe, funções sintáticas e análise de períodos')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Fundamentos da análise sintática: frase, oração e período', 20, $$POR QUE ESTE MÓDULO IMPORTA
A sintaxe é uma das partes mais importantes da prova: a banca cobra identificação de funções sintáticas, relações entre termos, classificação de orações e reescrita de frases. O objetivo é analisar uma frase inteira, identificando a função de cada elemento e entendendo como a alteração da estrutura modifica o sentido.

O QUE É SINTAXE
Estuda a organização das palavras dentro da oração e as relações entre os termos. "O servidor analisou cuidadosamente o processo." — morfologia: o (artigo), servidor (substantivo), analisou (verbo), cuidadosamente (advérbio), o (artigo), processo (substantivo). Sintaxe: "O servidor" (sujeito); "analisou cuidadosamente o processo" (predicado); "cuidadosamente" (adjunto adverbial); "o processo" (objeto direto). Não confunda classe gramatical com função sintática.

FRASE, ORAÇÃO E PERÍODO
Frase: enunciado com sentido completo, com ou sem verbo ("Silêncio!" "Que excelente notícia!" "O processo foi arquivado." "Atenção, candidatos!"). Oração: estrutura em torno de verbo ou locução verbal ("O candidato estudou." uma oração; "O candidato estudou e foi aprovado." duas). Período: frase com uma ou mais orações. Simples: uma oração ("O servidor trabalha."); composto: duas ou mais ("O servidor trabalha e estuda."). Pegadinha: o número de orações não depende da quantidade de palavras, mas da estrutura verbal; em locuções verbais, os verbos podem formar uma única unidade.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Termos essenciais: sujeito e predicado', 35, $$SUJEITO
Termo sobre o qual se declara algo ("O servidor analisou o documento." — quem analisou? o servidor).
Simples: um núcleo ("O candidato estudou durante a noite."; "Os documentos foram arquivados."; "A decisão judicial foi publicada."; "O servidor responsável compareceu."). Composto: dois ou mais núcleos ("O juiz e o escrevente analisaram o processo."; "O diretor e os servidores participaram da reunião."; "A prova e o gabarito foram publicados."; "Maria e João chegaram cedo."). Oculto, elíptico ou desinencial: identificado pela terminação verbal ou pelo contexto ("Estudamos durante toda a manhã." (nós); "Cheguei cedo ao fórum." (eu)).
Indeterminado: não se identifica ou não se pretende identificar quem pratica a ação. A) Verbo na 3ª pessoa do plural, sem sujeito expresso ou recuperável ("Disseram que o concurso será prorrogado."). B) Verbo na 3ª pessoa do singular com índice de indeterminação SE ("Precisa-se de servidores experientes." — "de servidores experientes" é complemento verbal, não sujeito; "Vive-se bem naquela cidade."; "Trabalha-se muito naquele setor."; "Necessita-se de autorização.").
Oração sem sujeito (verbo impessoal): haver com sentido de existir ("Havia muitos documentos na sala."; × "Existiam muitos candidatos na sala.", em que existir tem sujeito e vai ao plural); fazer indicando tempo decorrido ou clima ("Faz três anos que o servidor trabalha no tribunal." "Faz muito frio nesta região."); fenômenos da natureza em sentido literal ("Choveu durante a madrugada." "Nevou na região." "Trovejou durante a tempestade."); ser indicando tempo ("São dez horas." "É uma hora.").
Quadro: simples — "O servidor chegou."; composto — "O servidor e o diretor chegaram."; oculto — "Chegamos cedo."; indeterminado — "Disseram que haverá prova."; sem sujeito — "Há muitos candidatos."

PREDICADO
O que se declara a respeito do sujeito. Verbal: núcleo é verbo significativo ("O candidato estudou bastante."; "O juiz publicou a sentença."; "O servidor protocolou o documento."; "Os candidatos chegaram cedo."). Nominal: núcleo é o predicativo do sujeito, com verbo de ligação ("O candidato estava preparado."); verbos de ligação: ser, estar, parecer, permanecer, continuar, ficar, tornar-se, andar (em certos contextos) ("O servidor permanece tranquilo." "A situação ficou complicada." "O candidato parece confiante."). Verbo-nominal: dois núcleos, verbo significativo e predicativo ("O candidato chegou cansado." "O juiz considerou o argumento insuficiente." — predicativo do objeto). Comparação: verbal — "O servidor trabalhou." (trabalhou); nominal — "O servidor estava cansado." (cansado); verbo-nominal — "O servidor chegou cansado." (chegou e cansado).$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Termos integrantes: objetos, complemento nominal e agente da passiva', 40, $$OBJETO DIRETO
Complemento de verbo transitivo direto, normalmente sem preposição obrigatória. "O servidor analisou o processo." (analisou o quê?). "O candidato apresentou o recurso." "O juiz publicou a decisão." "A comissão examinou os documentos." Objeto direto preposicionado: "O servidor respeitava a todos." "O candidato amava a Deus." — a preposição aparece por razão expressiva ou estrutural, sem tornar o objeto indireto.

OBJETO INDIRETO
Complemento de verbo transitivo indireto, com preposição exigida pela regência. "O candidato precisa de orientação." "O servidor obedeceu ao regulamento." Verbos cobrados: gostar de; precisar de; obedecer a; assistir (ver) a; aspirar (desejar) a; confiar em. A preposição não basta: verifique a relação entre verbo e complemento.
Os dois objetos: "O servidor entregou o documento ao diretor." (entregou o quê? o documento — OD; a quem? ao diretor — OI). "A professora explicou a matéria aos alunos."

COMPLEMENTO NOMINAL
Completa substantivo abstrato, adjetivo ou advérbio, normalmente com preposição. "O candidato tinha necessidade de orientação." "O servidor estava consciente da responsabilidade." "O documento era favorável ao candidato." Complemento nominal × objeto indireto: "O candidato necessita de orientação." (completa o verbo: objeto indireto) × "O candidato tem necessidade de orientação." (completa o substantivo: complemento nominal).

AGENTE DA PASSIVA
Quem pratica a ação na voz passiva. "A decisão foi publicada pelo juiz." (sujeito paciente: a decisão; agente: pelo juiz). "Os documentos foram analisados pela comissão." Em geral introduzido por "por" ou "de", mas nem todo termo com essas preposições é agente da passiva.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Termos acessórios, aposto, vocativo e predicativos', 35, $$ADJUNTO ADNOMINAL
Acompanha o substantivo, caracterizando, determinando ou especificando: artigo, adjetivo, locução adjetiva, pronome adjetivo, numeral. "Os dois servidores experientes analisaram o processo administrativo." (os, dois, experientes, o, administrativo).
Adjunto adnominal × complemento nominal: "A crítica do servidor foi publicada." (quem fez: adjunto adnominal) × "A crítica ao servidor foi publicada." (quem recebeu: complemento nominal). "A construção do engenheiro foi elogiada." (autor: adjunto adnominal) × "A construção da ponte foi concluída." (o que foi construído: complemento nominal). Regra prática: agente ou possuidor — frequentemente adjunto adnominal; alvo ou paciente — frequentemente complemento nominal. Analise sentido e estrutura, não só a preposição.

ADJUNTO ADVERBIAL
Circunstância relacionada ao verbo, ao adjetivo ou à oração: tempo (chegou ontem), lugar (permaneceu aqui), modo (foi cuidadosamente analisado), causa (faltou por doença), finalidade (estudou para a aprovação), intensidade (estudou muito), companhia (compareceu com o colega), instrumento (escreveu com caneta), negação (não compareceu), afirmação (certamente será aprovado), dúvida (talvez consiga a vaga). "Durante a manhã, o servidor analisou cuidadosamente o processo." (tempo e modo).

APOSTO
Explica, identifica, resume ou especifica outro termo. "O TJSP, Tribunal de Justiça de São Paulo, possui diversas unidades." Explicativo: "Machado de Assis, grande escritor brasileiro, nasceu no Rio de Janeiro." Enumerativo: "O candidato estudou três matérias: Português, Matemática e Direito." Especificativo: "O escritor Machado de Assis é reconhecido internacionalmente." Resumitivo: "Livros, documentos, provas, tudo foi organizado."

VOCATIVO
Chama, invoca ou interpela: "Candidatos, atenção ao edital!" "Senhor juiz, solicito a palavra." "Estude, meu amigo, com dedicação." Não é sujeito nem complemento; separa-se por vírgula e não interfere na estrutura de sujeito e predicado.

PREDICATIVOS
Do sujeito: característica, estado ou condição do sujeito ("O servidor está preocupado." "Os candidatos chegaram confiantes."), com verbo de ligação ou significativo. Do objeto: característica do objeto direto ou indireto ("O juiz considerou o recurso improcedente." "A comissão julgou os candidatos aptos."). Comparação: "O candidato estava preparado." (do sujeito) × "O juiz considerou o candidato preparado." (do objeto).$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Análise de períodos, análise completa e pegadinhas', 35, $$PERÍODO SIMPLES E COMPOSTO
Simples: uma oração, ainda que com muitos termos ("O servidor analisou o documento."). Composto: duas ou mais ("O servidor analisou o documento e encaminhou o processo.").
Coordenação: orações sintaticamente independentes ("O candidato estudou, mas não foi aprovado." — a primeira é coordenada assindética em relação à seguinte; a segunda, sindética adversativa). Relações: aditiva (e, nem); adversativa (mas, porém, contudo); alternativa (ou, ora... ora); conclusiva (portanto, logo, por isso); explicativa (porque, pois, que).
Subordinação: uma oração exerce função em relação à outra. Substantiva: "O candidato espera que o resultado seja publicado." (objetiva direta de "espera"). Adjetiva: "O candidato que estudou foi aprovado." (restritiva) × "O candidato, que estudou bastante, foi aprovado." (explicativa): a pontuação altera o sentido. Adverbiais: "O candidato foi aprovado porque estudou." (causal); "Embora estivesse cansado, continuou estudando." (concessiva); "Se estudar, terá melhores resultados." (condicional); "Quando chegou, iniciou a prova." (temporal); "Estudou para que fosse aprovado." (final).

ANÁLISE COMPLETA
1) "Os servidores experientes analisaram cuidadosamente os documentos oficiais durante a reunião." — os (adjunto adnominal), servidores (núcleo do sujeito), experientes (adjunto adnominal), analisaram (núcleo verbal), cuidadosamente (adjunto adverbial de modo), os (adjunto adnominal), documentos (núcleo do objeto direto), oficiais (adjunto adnominal), durante a reunião (adjunto adverbial de tempo). Sujeito simples; predicado verbal; verbo transitivo direto.
2) "O juiz considerou o recurso juridicamente improcedente." — sujeito: o juiz; verbo: considerou; objeto direto: o recurso; predicativo do objeto: juridicamente improcedente; predicado verbo-nominal.
3) "O servidor informou ao diretor que o processo havia sido concluído." — orações: "O servidor informou ao diretor" e "que o processo havia sido concluído" (subordinada substantiva objetiva direta de "informou"); na principal: sujeito o servidor; objeto indireto ao diretor.

DEZ ARMADILHAS
1) Nem toda frase com verbo tem sujeito ("Há muitos candidatos."). 2) O sujeito pode vir depois do verbo ("Chegaram os documentos."). 3) Haver (existir) é impessoal ("Havia muitos processos"; nunca "haviam"). 4) Existir concorda com o sujeito ("Existiam muitos processos."). 5) Nem todo termo preposicionado é objeto indireto ("O servidor trabalha com dedicação." — adjunto adverbial de modo). 6) Predicativo não é adjunto adnominal ("O servidor chegou cansado."). 7) Aposto × vocativo ("João, o diretor, chegou." × "João, venha aqui!"). 8) Complemento nominal × adjunto adnominal ("Amor de mãe" × "Amor à mãe"). 9) O objeto direto pode ser preposicionado. 10) A oração subordinada pode ter função sintática ("É necessário que todos compareçam." — subordinada substantiva subjetiva).$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Funções sintáticas', 10, $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 10, $$Vocativo, aposto, complemento nominal, predicados e classificação de orações.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 25 — Fechamento do simulado', 5, $$Haver impessoal, predicativo do objeto, voz passiva, predicado verbo-nominal e sujeito oracional.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 26 a 37 — Complementares', 12, $$Doze questões extras: tipos de sujeito, predicados, objeto direto, complemento nominal, apostos, causa, finalidade e orações substantivas.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'revisao', 'Checklist, ajustes e próximo módulo', 8, $$CHECKLIST
Identifico sujeito simples, composto, oculto e indeterminado; reconheço oração sem sujeito; diferencio predicado verbal, nominal e verbo-nominal; identifico objeto direto e indireto; diferencio complemento nominal e adjunto adnominal; reconheço agente da passiva; identifico adjunto adverbial; diferencio aposto e vocativo; reconheço predicativo do sujeito e do objeto; identifico período simples e composto; classifico orações coordenadas e subordinadas; analiso a estrutura de períodos completos. Os erros entram automaticamente no caderno de erros do app.

AJUSTES NO MATERIAL ORIGINAL
Questão 21: a alternativa E ("Haviam ocorrido problemas") também estava correta (aqui "haver" é auxiliar de "ocorrer" e concorda com o sujeito); foi trocada por "Haviam muitos problemas" (errada), de modo que só a C fique correta. O gabarito das 25 questões foi conferido.

PRÓXIMO MÓDULO
Módulo 49 — revisão integrada de concordância, regência, crase e colocação pronominal.
Marque este bloco como concluído para fechar o Módulo 48.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na oração “Os documentos foram analisados pela comissão”, o termo “pela comissão” exerce a função de:',
   '{"A":"Objeto indireto.","B":"Adjunto adverbial.","C":"Agente da passiva.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'C', 'Indica quem pratica a ação na voz passiva.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Em “Chegaram ontem os novos servidores”, o sujeito é:',
   '{"A":"Oculto.","B":"Indeterminado.","C":"Os novos servidores.","D":"Ontem.","E":"Inexistente."}'::jsonb,
   'C', 'O sujeito vem depois do verbo, que concorda com ele (plural).'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que ocorre oração sem sujeito.',
   '{"A":"Os candidatos chegaram cedo.","B":"Havia muitos processos pendentes.","C":"Os servidores analisaram os documentos.","D":"Disseram que a prova seria difícil.","E":"Os documentos foram arquivados."}'::jsonb,
   'B', '"Haver" (existir) é impessoal.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Na frase “O servidor necessita de autorização”, “de autorização” é:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Adjunto adnominal.","D":"Predicativo do sujeito.","E":"Agente da passiva."}'::jsonb,
   'B', '"Necessitar" exige "de": objeto indireto.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “A decisão foi considerada injusta pelo candidato”, “injusta” exerce a função de:',
   '{"A":"Adjunto adnominal.","B":"Predicativo do objeto.","C":"Predicativo do sujeito.","D":"Objeto direto.","E":"Complemento nominal."}'::jsonb,
   'C', 'Na voz passiva, o objeto da ativa vira sujeito: "injusta" caracteriza "a decisão" (sujeito).'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Na oração “O juiz julgou o recurso improcedente”, o termo “improcedente” é:',
   '{"A":"Objeto indireto.","B":"Adjunto adverbial.","C":"Predicativo do objeto.","D":"Predicativo do sujeito.","E":"Aposto."}'::jsonb,
   'C', 'Caracteriza o objeto direto "o recurso".'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que há sujeito indeterminado.',
   '{"A":"Choveu durante a noite.","B":"Precisa-se de servidores experientes.","C":"Existem muitos documentos.","D":"Os candidatos estudaram.","E":"O processo foi arquivado."}'::jsonb,
   'B', '"Precisar de" + SE: índice de indeterminação.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O candidato entregou o documento ao servidor”, o termo “ao servidor” é:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Adjunto adnominal.","D":"Complemento nominal.","E":"Agente da passiva."}'::jsonb,
   'B', 'Entregar algo a alguém.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Na frase “O servidor dedicado analisou o processo”, “dedicado” é:',
   '{"A":"Predicativo do sujeito.","B":"Adjunto adnominal.","C":"Objeto direto.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'B', 'Caracteriza "servidor" dentro do grupo nominal.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Em “O servidor chegou cansado”, “cansado” é:',
   '{"A":"Adjunto adnominal.","B":"Predicativo do sujeito.","C":"Objeto direto.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'B', 'Verbo significativo + predicativo do sujeito.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um vocativo.',
   '{"A":"O diretor, responsável pelo setor, chegou.","B":"O servidor, João, apresentou o relatório.","C":"Senhores candidatos, aguardem a convocação.","D":"O candidato aprovado recebeu o documento.","E":"A decisão, publicada ontem, foi divulgada."}'::jsonb,
   'C', 'Chama os interlocutores.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Em “Machado de Assis, importante escritor brasileiro, nasceu no Rio de Janeiro”, o trecho destacado exerce função de:',
   '{"A":"Vocativo.","B":"Objeto direto.","C":"Aposto explicativo.","D":"Adjunto adverbial.","E":"Predicativo do objeto."}'::jsonb,
   'C', 'Explica quem é Machado de Assis.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que o termo destacado é complemento nominal.',
   '{"A":"A crítica do servidor foi publicada.","B":"A decisão do juiz foi divulgada.","C":"O amor à justiça deve orientar a atuação pública.","D":"A construção do engenheiro foi elogiada.","E":"A opinião do candidato foi registrada."}'::jsonb,
   'C', '"À justiça" é o alvo do amor. As demais indicam autor ou possuidor.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Na oração “O servidor trabalha com atenção”, a expressão “com atenção” é:',
   '{"A":"Objeto indireto.","B":"Complemento nominal.","C":"Adjunto adverbial de modo.","D":"Agente da passiva.","E":"Adjunto adnominal."}'::jsonb,
   'C', '"Trabalhar" não exige "com": indica o modo.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que o predicado é nominal.',
   '{"A":"O candidato estudou bastante.","B":"O servidor protocolou o documento.","C":"O processo permanece pendente.","D":"O juiz publicou a decisão.","E":"Os candidatos chegaram cedo."}'::jsonb,
   'C', '"Permanece" é verbo de ligação; o núcleo é "pendente".'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Na frase “O servidor e o diretor participaram da reunião”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'B', 'Dois núcleos: servidor e diretor.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que há período composto.',
   '{"A":"O servidor analisou o processo.","B":"A decisão foi publicada ontem.","C":"O candidato estudou e realizou a prova.","D":"O documento estava incompleto.","E":"A reunião terminou cedo."}'::jsonb,
   'C', 'Dois verbos independentes: estudou; realizou.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Em “O candidato espera que o resultado seja publicado”, a oração “que o resultado seja publicado” é:',
   '{"A":"Subordinada substantiva objetiva direta.","B":"Subordinada adjetiva restritiva.","C":"Coordenada adversativa.","D":"Subordinada adverbial causal.","E":"Subordinada substantiva subjetiva."}'::jsonb,
   'A', 'Completa o verbo "espera".'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “Os candidatos que estudaram foram aprovados”, a oração “que estudaram” é:',
   '{"A":"Subordinada adjetiva explicativa.","B":"Subordinada adjetiva restritiva.","C":"Subordinada substantiva objetiva direta.","D":"Coordenada conclusiva.","E":"Subordinada adverbial temporal."}'::jsonb,
   'B', 'Sem vírgulas, delimita quais candidatos foram aprovados.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “Embora estivesse cansado, o servidor concluiu o trabalho”, a oração inicial é:',
   '{"A":"Subordinada adverbial causal.","B":"Subordinada adverbial concessiva.","C":"Subordinada adverbial condicional.","D":"Coordenada explicativa.","E":"Subordinada adverbial final."}'::jsonb,
   'B', '"Embora" introduz concessão.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo haver está corretamente empregado.',
   '{"A":"Haviam muitos candidatos na sala.","B":"Houveram diversos problemas no sistema.","C":"Havia muitos documentos pendentes.","D":"Hão muitos servidores no setor.","E":"Haviam muitos problemas."}'::jsonb,
   'C', 'Haver (existir) é impessoal e fica no singular. (Alternativa E reescrita em relação ao material original.)'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Na oração “A comissão julgou os candidatos aptos”, o termo “os candidatos” é:',
   '{"A":"Sujeito.","B":"Objeto direto.","C":"Objeto indireto.","D":"Predicativo do sujeito.","E":"Agente da passiva."}'::jsonb,
   'B', '"Aptos" é predicativo do objeto "os candidatos".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “O documento foi entregue ao diretor pelo servidor”, o termo “ao diretor” exerce a função de:',
   '{"A":"Objeto direto.","B":"Objeto indireto, correspondente ao destinatário.","C":"Agente da passiva.","D":"Predicativo do sujeito.","E":"Aposto."}'::jsonb,
   'B', 'Entregar algo a alguém: o OI permanece na voz passiva.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta predicado verbo-nominal.',
   '{"A":"O servidor estava tranquilo.","B":"O candidato permaneceu confiante.","C":"O juiz considerou o recurso improcedente.","D":"O processo foi arquivado.","E":"A decisão parece correta."}'::jsonb,
   'C', 'Verbo significativo (considerou) + predicativo do objeto.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Na frase “É fundamental que os candidatos leiam o edital”, a oração “que os candidatos leiam o edital” exerce função de:',
   '{"A":"Objeto direto.","B":"Sujeito oracional.","C":"Aposto.","D":"Adjunto adverbial.","E":"Predicativo do objeto."}'::jsonb,
   'B', '"Isso é fundamental": a oração é o sujeito.'),

  ((select id from b_x4), 26, 'Língua Portuguesa',
   'Em “O juiz e o escrevente analisaram o processo”, o sujeito é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'B', 'Núcleos: juiz e escrevente.'),
  ((select id from b_x4), 27, 'Língua Portuguesa',
   'Em “Cheguei cedo ao fórum”, o sujeito é:',
   '{"A":"Oculto (eu).","B":"Indeterminado.","C":"Composto.","D":"Inexistente.","E":"Simples (cedo)."}'::jsonb,
   'A', 'Identificado pela terminação verbal.'),
  ((select id from b_x4), 28, 'Língua Portuguesa',
   'Em “Disseram que o concurso será prorrogado”, o sujeito de “Disseram” é:',
   '{"A":"Simples.","B":"Composto.","C":"Oculto.","D":"Indeterminado.","E":"Inexistente."}'::jsonb,
   'D', '3ª pessoa do plural sem referência a quem disse.'),
  ((select id from b_x4), 29, 'Língua Portuguesa',
   'Em “O candidato chegou cansado”, o predicado é:',
   '{"A":"Verbal.","B":"Nominal.","C":"Verbo-nominal.","D":"Sem predicado.","E":"Inexistente."}'::jsonb,
   'C', 'Verbo significativo + predicativo do sujeito.'),
  ((select id from b_x4), 30, 'Língua Portuguesa',
   'Em “O candidato apresentou o recurso”, “o recurso” é:',
   '{"A":"Objeto direto.","B":"Objeto indireto.","C":"Complemento nominal.","D":"Agente da passiva.","E":"Aposto."}'::jsonb,
   'A', 'Apresentou o quê? O recurso.'),
  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “O candidato tem necessidade de orientação”, “de orientação” é:',
   '{"A":"Objeto indireto.","B":"Complemento nominal.","C":"Objeto direto.","D":"Agente da passiva.","E":"Adjunto adverbial."}'::jsonb,
   'B', 'Completa o substantivo "necessidade".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “O candidato estudou três matérias: Português, Matemática e Direito”, o trecho após os dois-pontos é:',
   '{"A":"Aposto enumerativo.","B":"Vocativo.","C":"Objeto indireto.","D":"Predicativo do sujeito.","E":"Adjunto adverbial."}'::jsonb,
   'A', 'Enumera as matérias.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Em “Faltou por doença”, “por doença” é:',
   '{"A":"Adjunto adverbial de causa.","B":"Objeto indireto.","C":"Agente da passiva.","D":"Complemento nominal.","E":"Aposto."}'::jsonb,
   'A', 'Indica o motivo da falta.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Em “João, o diretor, chegou”, “o diretor” é:',
   '{"A":"Vocativo.","B":"Aposto.","C":"Sujeito.","D":"Objeto direto.","E":"Predicativo."}'::jsonb,
   'B', 'Explica quem é João.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Em “Estudou para que fosse aprovado”, a oração “para que fosse aprovado” é:',
   '{"A":"Subordinada adverbial final.","B":"Subordinada adverbial causal.","C":"Coordenada aditiva.","D":"Subordinada adjetiva.","E":"Subordinada substantiva subjetiva."}'::jsonb,
   'A', '"Para que" indica finalidade.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Em “Existiam muitos candidatos na sala”, o sujeito é:',
   '{"A":"Muitos candidatos.","B":"Inexistente.","C":"Indeterminado.","D":"Oculto.","E":"Na sala."}'::jsonb,
   'A', '"Existir" é pessoal: concorda com o sujeito.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O servidor informou ao diretor que o processo havia sido concluído”, a oração “que o processo havia sido concluído” é:',
   '{"A":"Subordinada substantiva objetiva direta.","B":"Subordinada adjetiva restritiva.","C":"Coordenada adversativa.","D":"Subordinada adverbial temporal.","E":"Subordinada substantiva subjetiva."}'::jsonb,
   'A', 'Completa o sentido de "informou" (objeto direto).')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
