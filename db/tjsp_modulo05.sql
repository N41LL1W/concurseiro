-- TJSP — Bloco I (Língua Portuguesa) — Módulo 5: classes de palavras (parte 2): verbos e advérbios.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 5 (Módulo 5).
-- Inclui as 40 questões do módulo + a revisão de 20 questões (revisão do dia seguinte).
delete from days where track = 'tjsp' and week = 101 and day_number = 5;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 5, 'Classes de palavras (parte 2): verbos, modos e tempos, vozes, o SE e advérbios')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Verbos I: conceito, estrutura, flexões e modo indicativo', 35, $$POR QUE ESTE MÓDULO IMPORTA
Os verbos são fundamentais para compreender o sentido das frases, o tempo em que os fatos acontecem, a intenção do autor, a certeza, dúvida ou possibilidade, a concordância verbal, a voz ativa e passiva, a reescrita de frases e a relação entre as orações. A banca cobra verbos de modo contextualizado, por meio de alterações de tempo, modo, voz, pessoa e sentido.

O QUE É VERBO
Palavra que pode expressar ação (estudar, correr), estado (permanecer, ser), fenômeno da natureza (chover), ocorrência (acontecer), mudança (envelhecer), existência (existir) ou processo (crescer). "O servidor analisou o processo." (ação). "O servidor estava cansado." (estado). "Choveu durante a manhã." (fenômeno). "O problema ocorreu ontem." (acontecimento).

ESTRUTURA DOS VERBOS
Radical: concentra o significado básico (cant-, vend-, part-, estud-, escrev-); em "cant-o, cant-as, cant-amos, cant-ar" o radical permanece. Vogal temática: indica a conjugação — 1ª conjugação (-ar: cantar, estudar, trabalhar, analisar; vogal temática a); 2ª (-er: vender, escrever, correr, aprender; vogal e); 3ª (-ir: partir, assistir, decidir, cumprir; vogal i). O verbo pôr e seus derivados (compor, repor, dispor, propor) são tradicionalmente associados à 2ª conjugação.

FLEXÕES VERBAIS
Pessoa, número, tempo, modo e voz. 1ª pessoa: quem fala (eu, nós); 2ª: com quem se fala (tu, vós); 3ª: de quem se fala (ele, ela, eles, elas). Singular: eu estudo, tu estudas, ele estuda. Plural: nós estudamos, vós estudais, eles estudam.

MODOS VERBAIS
Expressam a maneira como o falante apresenta a ação: indicativo, subjuntivo e imperativo.

MODO INDICATIVO
Expressa fatos apresentados como reais, certos ou objetivos pelo falante: "O servidor analisou o documento." "O tribunal publicará a decisão." "A candidata estuda diariamente." Não significa necessariamente que o fato seja verdadeiro no mundo real — significa que o falante o apresenta como afirmação.

PRESENTE DO INDICATIVO
Indica ação atual ("O servidor analisa o processo."), hábito ("A candidata estuda diariamente."), verdade geral ("A água ferve em determinadas condições de temperatura.") e presente histórico, que narra fatos passados com vivacidade ("Em 1889, o Brasil proclama a República."). Pegadinha: o presente não indica obrigatoriamente algo que acontece neste exato momento.

PRETÉRITO PERFEITO
Ação concluída no passado: "O servidor analisou o documento." "A candidata realizou a prova." "O juiz proferiu a sentença." Formas de analisar: analisei, analisaste, analisou, analisamos, analisastes, analisaram.

PRETÉRITO IMPERFEITO
Ação habitual no passado, contínua, situação não delimitada ou ação em andamento quando outra aconteceu: "O servidor analisava os processos diariamente." (hábito). "O servidor analisava o documento quando o telefone tocou." (ação interrompida). "A candidata estudava quando recebeu a notícia."
Comparação fundamental: "O servidor analisou o processo." (concluída) × "O servidor analisava o processo." (em andamento, habitual ou não apresentada como concluída).

PRETÉRITO MAIS-QUE-PERFEITO
Ação passada anterior a outra também passada: "Quando o juiz chegou, o servidor já havia concluído o trabalho." (ordem: 1º o servidor concluiu; 2º o juiz chegou). Forma simples: "O servidor já concluíra o trabalho quando o juiz chegou." Forma composta: "havia concluído" — muito mais comum.

FUTURO DO PRESENTE
Ação posterior ao momento da fala: "O tribunal publicará o edital." "A candidata realizará a prova." Também promessa, previsão, ordem ("Você resolverá essa questão!") ou probabilidade.

FUTURO DO PRETÉRITO
Ação futura em relação a um momento passado ("O servidor afirmou que analisaria o documento."), hipótese ("Eu estudaria mais se tivesse tempo."), polidez ("Você poderia me ajudar?") e condição ("O candidato seria aprovado se tivesse acertado mais questões.").$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Verbos II: subjuntivo, imperativo e quadro comparativo dos tempos', 25, $$MODO SUBJUNTIVO
Apresenta situações ligadas a dúvida, possibilidade, desejo, hipótese, condição, incerteza e expectativa. "Espero que o candidato seja aprovado." (a aprovação não é afirmada como já ocorrida). "Talvez o servidor compareça." (possibilidade). "Se ele estudasse, teria melhores resultados." (hipótese).

PRESENTE DO SUBJUNTIVO
Frequente depois de: espero que, desejo que, quero que, é necessário que, talvez, embora, caso. "Espero que ele estude." "É necessário que o servidor compareça." "Talvez a candidata seja aprovada." "Embora ele tenha experiência, precisa estudar." Formação prática: parte-se da 1ª pessoa do presente do indicativo, retira-se o -o e acrescentam-se as terminações do subjuntivo — estudo → estude, estudes, estude, estudemos, estudeis, estudem.

PRETÉRITO IMPERFEITO DO SUBJUNTIVO
Muito usado em condições hipotéticas; termina em -sse, -sses, -ssem (estudasse, analisasse, comparecesse, tivesse, fosse, pudesse). "Se o candidato estudasse, seria aprovado." "Caso o servidor comparecesse, a reunião ocorreria." "Se eu pudesse, ajudaria."

FUTURO DO SUBJUNTIVO
Possibilidade futura, geralmente condicionada: "Quando o candidato estudar, terá melhores resultados." "Se o servidor comparecer, será atendido." "Caso a candidata seja convocada, deverá apresentar documentos." Formação: muitos verbos formam o futuro do subjuntivo a partir do pretérito perfeito do indicativo, retirando a terminação da 3ª pessoa do plural: fizeram → fizer, fizeres, fizer, fizermos, fizerdes, fizerem.

IMPERATIVO
Ordem, pedido, conselho, orientação, instrução: "Estude para a prova." "Leia o edital." "Compareça ao atendimento." "Não desista." Afirmativo: estude, leia, faça, compareça, analise, resolva. Negativo: normalmente usa formas do presente do subjuntivo — não estudes, não estude, não estudemos, não estudeis, não estudem. No cotidiano brasileiro, "tu" e "vós" são menos usados, mas podem aparecer em questões de gramática.

QUADRO COMPARATIVO (VERBO ESTUDAR)
Presente: eu estudo — atualidade ou hábito. Pretérito perfeito: eu estudei — ação concluída. Pretérito imperfeito: eu estudava — hábito ou continuidade passada. Mais-que-perfeito: eu estudara — ação anterior a outra passada. Futuro do presente: eu estudarei — ação futura. Futuro do pretérito: eu estudaria — hipótese ou futuro do passado. Presente do subjuntivo: espero que eu estude — desejo, possibilidade. Imperfeito do subjuntivo: se eu estudasse — hipótese. Futuro do subjuntivo: quando eu estudar — possibilidade futura.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Verbos III: conjugação — regulares, irregulares, derivados, defectivos e abundantes', 30, $$VERBOS REGULARES
Mantêm o radical e seguem o modelo de conjugação. Cantar (1ª): canto, cantei, cantava, cantarei, cantaria. Vender (2ª): vendo, vendi, vendia, venderei, venderia. Partir (3ª): parto, parti, partia, partirei, partiria.

VERBOS IRREGULARES
Apresentam alterações no radical ou nas terminações: fazer, dizer, trazer, ter, vir, ser, estar, ir, pôr, saber, poder.
Fazer: faço, fiz, fazia, farei, faria; subjuntivo: faça, fizesse, fizer. Dizer: digo, disse, dizia, direi, diria; subjuntivo: diga, dissesse, disser. Trazer: trago, trouxe, trazia, trarei, traria; subjuntivo: traga, trouxesse, trouxer.

VERBOS DERIVADOS
Pegadinha: achar que o derivado se conjuga de modo diferente do primitivo. Na maioria das vezes, a conjugação acompanha o verbo primitivo. Ter: tenho, tinha, tive, terei. Manter: mantenho, mantinha, mantive, manterei. Conter: contenho, continha, contive, conterei. Vir: venho, vinha, vim, virei. Intervir: intervenho, intervinha, intervim, intervirei.
"Se ele intervier no processo, haverá mudanças." — "intervier" é futuro do subjuntivo de intervir (deriva de vir: se ele vier → se ele intervier). Errado: "Se ele intervirá"; certo: "Se ele intervier".
Macete: ter → manter, conter, deter; vir → intervir, advir, convir; pôr → propor, compor, repor; ver → prever, rever.

VERBOS DEFECTIVOS
Não apresentam todas as formas de conjugação ou têm formas pouco usadas: abolir, falir, reaver, precaver-se. Reaver (recuperar): presente — nós reavemos; pretérito perfeito — nós reavemos; futuro — nós reaveremos; futuro do subjuntivo — se nós reavermos. Errado: "O candidato reaveu o documento." Correto: "O candidato reouve o documento." e "Se ele reouver o documento, poderá continuar."

VERBOS ABUNDANTES
Têm mais de uma forma para certas flexões, especialmente particípios. Aceitar: aceitado/aceito. Entregar: entregado/entregue. Pagar: pagado/pago. Salvar: salvado/salvo. Imprimir: imprimido/impresso. Prender: prendido/preso. Eleger: elegido/eleito. Expulsar: expulsado/expulso.
Uso tradicional: o particípio regular com ter ou haver ("O candidato havia aceitado a proposta."); o irregular com ser ou estar ("A proposta foi aceita."; "O documento está impresso."). O uso contemporâneo admite construções que não seguem rigidamente essa divisão; para prova, reconheça as formas tradicionais e as consagradas pela norma-padrão.

PRINCIPAIS VERBOS NO FUTURO DO SUBJUNTIVO
Ver — quando eu vir. Vir — quando eu vier. Ter — quando eu tiver. Manter — quando eu mantiver. Intervir — quando eu intervier. Fazer — quando eu fizer. Dizer — quando eu disser. Trazer — quando eu trouxer. Pôr — quando eu puser. Propor — quando eu propuser. Reaver — quando eu reouver.
Cuidado: "Quando ele vir o documento, avisará." (verbo ver) × "Quando ele vier, avisará." (verbo vir). Formas de ver: vejo (presente), vi (pretérito perfeito), vir (futuro do subjuntivo).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Verbos IV: formas nominais, locuções verbais, vozes e as funções do SE', 35, $$FORMAS NOMINAIS
Infinitivo: apresenta a ação de modo geral (estudar, trabalhar, vender, partir). Impessoal: sem flexão de pessoa ("É importante estudar."; "Convém comparecer."). Pessoal: flexionado ("É importante estudarmos."; "Para eles resolverem o problema.").
Gerúndio: termina em -ando, -endo, -indo; indica ação em andamento, continuidade ou circunstância ("O servidor está analisando o documento."; "A candidata entrou na sala sorrindo.").
Particípio: frequentemente ação concluída ou resultado (estudado, vendido, escrito, feito, entregue): "O documento foi entregue."; "A decisão havia sido publicada."

LOCUÇÕES VERBAIS
Combinação de dois ou mais verbos que funcionam como unidade: um verbo auxiliar e um principal. "O candidato está estudando." "O servidor havia analisado o processo." "A decisão será publicada." "O documento deve ser entregue." Auxiliares: ser (será convocado), estar (está estudando), ter (tinha analisado), haver (havia concluído), ir (vai estudar), poder (pode comparecer), dever (deve apresentar), querer (quer estudar). Em "O servidor estava analisando o processo", "estava" é auxiliar e "analisando" é principal: ação em andamento no passado. "Havia concluído" é tempo composto que expressa anterioridade a outro fato passado.

VOZES VERBAIS
Indicam a relação entre o sujeito e a ação: ativa, passiva e reflexiva.
Voz ativa: o sujeito pratica a ação — "O servidor analisou o processo."
Voz passiva: o sujeito recebe ou sofre a ação — "O processo foi analisado pelo servidor." (sujeito paciente: o processo; agente da passiva: pelo servidor).
Transformação: "O juiz proferiu a sentença." (sujeito agente + verbo + objeto direto) → "A sentença foi proferida pelo juiz." (objeto direto vira sujeito paciente + verbo SER + particípio + agente da passiva opcional). Exemplos: "A comissão publicou o edital." → "O edital foi publicado pela comissão."; "O juiz julgou a ação." → "A ação foi julgada pelo juiz."; "A equipe concluiu o trabalho." → "O trabalho foi concluído pela equipe." O particípio concorda com o sujeito paciente: o documento foi analisado; a petição foi analisada; os documentos foram analisados; as petições foram analisadas.
Voz passiva sintética: verbo + pronome apassivador SE — "Vendem-se casas."; "Publicam-se editais."; "Analisam-se processos." O sujeito é paciente e o verbo concorda com ele: vende-se casa / vendem-se casas; publica-se edital / publicam-se editais. Pegadinha: "Vende-se casas" é incorreto quando "casas" é sujeito paciente; o correto é "Vendem-se casas".
Voz reflexiva: o sujeito pratica e recebe a ação — "O candidato se preparou." (preparou a si mesmo); "A servidora se machucou."
Voz recíproca: sujeitos praticam a ação uns sobre os outros — "João e Pedro se abraçaram."; "Os candidatos se cumprimentaram."

O SE — PRINCIPAIS FUNÇÕES (MUITO COBRADO)
Pronome reflexivo: "Ele se machucou." Pronome recíproco: "Eles se abraçaram." Pronome apassivador: "Vendem-se casas." Índice de indeterminação do sujeito: "Precisa-se de funcionários." Parte integrante do verbo: "Ele se arrependeu." Conjunção condicional: "Se estudar, será aprovado." Conjunção integrante: "Não sei se ele virá."
Apassivador: "Vendem-se casas." — "casas" é sujeito paciente; o verbo concorda: vende-se uma casa, vendem-se duas casas. Indeterminação: "Precisa-se de funcionários." — não sabemos quem precisa; o verbo fica na 3ª pessoa do singular. Outros: "Vive-se bem nesta cidade."; "Trabalha-se muito."; "Trata-se de assuntos importantes." Diferença fundamental: "Vendem-se casas." (sujeito paciente → verbo plural) × "Precisa-se de casas." (sujeito indeterminado → verbo singular).
Parte integrante do verbo (verbos pronominais): arrepender-se, queixar-se, suicidar-se, esforçar-se, comportar-se. "O candidato se arrependeu." — o "se" faz parte da estrutura do verbo.
Método na prova: identifique o verbo; veja se exige preposição; procure o possível sujeito paciente; tente transformar em passiva analítica; observe a concordância. Verbo transitivo direto + objeto sem preposição → pode ocorrer partícula apassivadora; verbo transitivo indireto, intransitivo ou de ligação → frequentemente índice de indeterminação.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Advérbios: classificação, locuções, adjetivo × advérbio e palavras invariáveis', 30, $$O QUE É ADVÉRBIO
Palavra que modifica ou acrescenta circunstâncias a verbo, adjetivo, outro advérbio ou, em alguns casos, uma oração inteira. "O servidor trabalha rapidamente." (modifica o verbo). "A prova estava muito difícil." (modifica o adjetivo). "O candidato chegou extremamente cedo." ("extremamente" modifica "cedo", que modifica o verbo).

CLASSIFICAÇÃO
Lugar: aqui, ali, lá, perto, longe, dentro, fora, acima, abaixo, atrás, diante, onde. "O documento está aqui." Tempo: hoje, ontem, amanhã, agora, depois, antes, sempre, nunca, frequentemente, raramente, imediatamente, recentemente. "O servidor comparecerá amanhã." Modo: bem, mal, rapidamente, lentamente, cuidadosamente, calmamente, corretamente, claramente; muitos formados com -mente (feliz → felizmente; rápido → rapidamente). Intensidade: muito, pouco, bastante, extremamente, demasiado, tão, mais, menos, completamente, quase. "A prova estava bastante difícil." Afirmação: sim, certamente, realmente, efetivamente, indubitavelmente, com certeza. Negação: não, nunca, jamais, tampouco. Dúvida: talvez, possivelmente, provavelmente, acaso, eventualmente.
Advérbios interrogativos: onde (lugar), quando (tempo), como (modo), por que (causa), quanto (quantidade ou intensidade). "Onde você trabalha?" "Quando será a prova?" "Como o documento foi enviado?" "Por que o candidato faltou?"

LOCUÇÕES ADVERBIAIS
Expressão de duas ou mais palavras com função de advérbio: às vezes (tempo), de repente (tempo/modo), com certeza (afirmação), em silêncio (modo), à direita e à esquerda (lugar), de manhã e à noite (tempo), por acaso (dúvida/circunstância), com cuidado (modo), em breve (tempo), de modo algum (negação), em excesso (intensidade), sem dúvida (afirmação).

ADJETIVO × ADVÉRBIO
Adjetivo caracteriza um substantivo ("O servidor é rápido."); advérbio modifica um verbo ("O servidor trabalha rapidamente."). "A menina é bonita." (adjetivo) × "A menina canta bonito." (advérbio, uso coloquial consagrado). "O candidato é inteligente." (adjetivo) × "O candidato estudou bastante." (advérbio). "Os candidatos são estudiosos." (adjetivo) × "Os candidatos estudam muito." (advérbio).

MEIO, BASTANTE, MENOS, ALERTA, SÓ
Meio: numeral (metade) varia — "meia garrafa", "meio período"; advérbio ("um pouco") não varia — "Ela estava meio cansada." (errado: meia cansada).
Bastante: advérbio não varia ("Estudaram bastante."; "A prova estava bastante difícil."); pronome/determinante varia com o substantivo ("Havia bastantes candidatos."). "Os candidatos estão bastante preparados." — "preparados" é adjetivo; "bastante" é advérbio e não varia.
Menos: invariável — "menos candidatos", "menos candidatas"; não existe "menas".
Alerta: em determinadas construções é advérbio invariável — "Os servidores permaneceram alerta." (pode ser substantivo ou adjetivo em outras construções).
Só: advérbio (somente) — "Ele só estudou Português."; adjetivo (sozinho) — "Ele ficou só.", "Eles ficaram sós."

POSIÇÃO DO ADVÉRBIO E SENTIDO
"Somente João apresentou o documento." (exclusividade do sujeito). "João apresentou somente o documento." (exclusividade do objeto). "João somente apresentou o documento." (apenas apresentou, sem outras ações). Quando o advérbio muda de posição, verifique qual palavra ele modifica. Palavras como apenas, somente, inclusive, até, ainda e já podem alterar muito o sentido conforme a posição.

PALAVRAS QUE MUDAM DE CLASSE
Muito: "Muito trabalho." (pronome/determinante) × "Trabalhei muito." (advérbio). Melhor: "Esta é a melhor decisão." (adjetivo) × "Ele trabalha melhor." (advérbio). Pior: "A situação é pior." (adjetivo) × "Ele se comportou pior." (advérbio). Alto: "O prédio é alto." (adjetivo) × "Ele falou alto." (advérbio). Bastante: "Bastantes candidatos compareceram." (determinante) × "Eles compareceram bastante." (advérbio).$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Valores semânticos, resumo de alta incidência e prioridades', 15, $$O VERBO MUDA A CERTEZA DA FRASE
"O candidato será aprovado." (previsão mais direta). "O candidato talvez seja aprovado." (possibilidade ou dúvida). "O candidato seria aprovado, se estudasse." (condição). "O candidato foi aprovado." (fato concluído). A troca de verbo, modo ou tempo altera a intenção comunicativa.

SE × QUANDO
Se: condição ou hipótese — "Se o candidato estudar, será aprovado." (a aprovação depende da condição). Quando: expectativa temporal — "Quando o candidato estudar, estará preparado." (o estudo é apresentado como ocorrência esperada). Futuro do subjuntivo: se ele estudar; quando ele estudar; caso ele estude.

EMBORA × SE
Embora: concessão — "Embora estivesse cansado, continuou estudando." (o cansaço poderia impedir o estudo, mas isso não aconteceu). Se: condição — "Se estivesse cansado, descansaria." (o descanso dependeria da condição).

RESUMO DE ALTA INCIDÊNCIA
Indicativo: fato apresentado como real. Subjuntivo: dúvida, hipótese, desejo, possibilidade. Imperativo: ordem, pedido, conselho. Pretérito perfeito: ação concluída. Imperfeito: hábito ou continuidade passada. Mais-que-perfeito: ação anterior a outra passada. Futuro do presente: ação futura. Futuro do pretérito: hipótese, condição, polidez. Gerúndio: ação em andamento. Particípio: resultado ou ação concluída. Voz ativa: sujeito pratica; passiva: sujeito sofre ou recebe; reflexiva: ação recai sobre o sujeito. SE apassivador: verbo concorda com o sujeito paciente. SE indeterminador: verbo na 3ª pessoa do singular. Advérbio: modifica verbo, adjetivo ou advérbio. Meio e menos: invariáveis (meio, quando "um pouco"). Bastante: varia conforme a função. Talvez: normalmente exige subjuntivo. Se/quando: frequentemente acompanham futuro do subjuntivo.

O QUE MAIS TEM CHANCE DE CAIR (PRIORIDADES)
1) Tempos e modos verbais (muito importante): identificar pretérito perfeito e imperfeito, futuro do subjuntivo, presente do subjuntivo e futuro do pretérito. 2) Voz ativa e passiva (muito importante): transformações, concordância, identificação do sujeito paciente. 3) Emprego do SE (muito importante): apassivador, indeterminação, reflexivo e recíproco. 4) Advérbios e valores semânticos (muito importante). 5) Verbos irregulares (importante): fazer, dizer, trazer, ter, vir, manter, intervir, ver, reaver e pôr.
Recomendação: não decore todas as conjugações; domine os principais irregulares e o funcionamento dos tempos dentro das frases. A banca costuma apresentar uma frase e pedir uma substituição: verifique se a alteração mantém o sentido, modifica o tempo, a certeza, a hipótese, a concordância, a voz ou o agente e o paciente.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Tempos e modos verbais', 12,
    $$Resolva sem consultar a teoria.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Formas nominais, vozes e o SE', 12,
    $$Atenção à transformação ativa/passiva e às funções do SE.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Advérbios', 12,
    $$Nas questões em que há palavra a classificar, ela aparece entre colchetes.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Simulado estilo VUNESP — Questões 31 a 40', 15,
    $$Dez questões misturando verbos e advérbios.$$
  from d returning id
),
b_rev as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'exercicios', 'Revisão — 20 questões de verbos e advérbios (dificuldade progressiva)', 25,
    $$Revisão no estilo VUNESP, para fazer no dia seguinte ao estudo. As questões começam em nível intermediário e avançam. Os verbos ou palavras a analisar aparecem entre colchetes. Meta: 16 a 20 acertos indicam boa base; abaixo de 15, refaça a teoria dos assuntos em que errou.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 12, 'Língua Portuguesa', 'revisao', 'Plano de estudo, revisão de 24 horas e checklist do Módulo 5', 8, $$COMO INTERPRETAR O RESULTADO
Se acertar 36 ou mais das 40 questões, excelente domínio; de 32 a 35, muito bom; de 28 a 31, bom, com revisão; abaixo disso, releia os blocos de teoria dos assuntos em que errou. Os erros entram automaticamente no caderno de erros do app.

PLANO DE ESTUDO EM 5 DIAS
Dia 1 (1h30): tempos e modos verbais; questões 1 a 10. Dia 2 (1h): verbos regulares, irregulares, derivados, defectivos e abundantes. Dia 3 (1h30): formas nominais, vozes verbais, reflexiva e recíproca; exercícios. Dia 4 (1h): classificação dos advérbios, locuções, advérbio × adjetivo e palavras que mudam de classe. Dia 5 (1h30): as 40 questões, correção dos erros e revisão das tabelas e dos verbos irregulares.

REVISÃO DE 24 HORAS — RESPONDA SEM CONSULTAR
Verbos: diferença entre pretérito perfeito e imperfeito; o que indica o mais-que-perfeito; diferença entre futuro do presente e futuro do pretérito; o que caracteriza o subjuntivo; quando se usa o futuro do subjuntivo; diferença entre verbo regular e irregular; o que é verbo defectivo e abundante; as três formas nominais; o que é locução verbal; diferença entre voz ativa e passiva; o que é voz reflexiva; diferença entre pronome apassivador e índice de indeterminação; concordância na passiva sintética. Advérbios: o que é advérbio e suas classificações; locução adverbial; diferença entre adjetivo e advérbio; quando meio e bastante variam; se "menos" varia; como a posição do advérbio altera o sentido; valor de "talvez" e de "imediatamente".

REVISÃO DE 30 MINUTOS
10 min — tempos verbais e subjuntivo; 5 min — conjugação dos derivados; 5 min — usos do SE; 5 min — advérbios e palavras invariáveis; 5 min — refazer as questões que errou.

CHECKLIST DE DOMÍNIO
Diferencio pretérito perfeito, imperfeito e mais-que-perfeito; reconheço futuro do presente e do pretérito e o modo subjuntivo (presente, imperfeito e futuro); domino o futuro do subjuntivo de ver, vir, ter, fazer, pôr e derivados; conjugo derivados de ter e vir; reconheço formas de reaver; identifico verbos defectivos e abundantes; reconheço infinitivo, gerúndio e particípio e as locuções verbais; transformo voz ativa em passiva; diferencio apassivador de indeterminação; reconheço verbos pronominais, reflexivos e recíprocos; classifico advérbios e locuções adverbiais; diferencio adjetivo de advérbio; sei quando meio, bastante e só são invariáveis; entendo como a posição do advérbio altera o sentido.

PRÓXIMO MÓDULO
Módulo 6 — classes de palavras, parte 3: preposições, conjunções e interjeições. Será especialmente importante para relações de sentido (causa, consequência, condição, concessão, finalidade, oposição, comparação, explicação, conclusão), coesão textual, interpretação de conectivos e reescrita de frases.
Marque este bloco como concluído para fechar o Módulo 5.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “O servidor analisou cuidadosamente o documento”, o verbo “analisou” expressa:',
   '{"A":"Ação concluída no passado.","B":"Ação habitual no presente.","C":"Possibilidade futura.","D":"Hipótese.","E":"Ordem."}'::jsonb,
   'A', 'Pretérito perfeito: ação concluída.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está no pretérito imperfeito do indicativo.',
   '{"A":"O servidor analisou o processo.","B":"O servidor analisava o processo.","C":"O servidor analisará o processo.","D":"O servidor analisaria o processo.","E":"O servidor analise o processo."}'::jsonb,
   'B', '"Analisava" é pretérito imperfeito.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Em “Quando o juiz chegou, o servidor já havia concluído o trabalho”, a locução “havia concluído” indica:',
   '{"A":"Ação simultânea à chegada do juiz.","B":"Ação futura.","C":"Ação anterior a outra ação passada.","D":"Ordem.","E":"Dúvida."}'::jsonb,
   'C', '"Havia concluído" (mais-que-perfeito composto) indica anterioridade a outra ação passada.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está no futuro do pretérito.',
   '{"A":"O candidato estudará.","B":"O candidato estudava.","C":"O candidato estudou.","D":"O candidato estudaria.","E":"O candidato estuda."}'::jsonb,
   'D', '"Estudaria" é futuro do pretérito.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Em “Talvez o candidato seja aprovado”, o verbo “seja” está no:',
   '{"A":"Presente do indicativo.","B":"Pretérito perfeito.","C":"Presente do subjuntivo.","D":"Futuro do subjuntivo.","E":"Imperativo."}'::jsonb,
   'C', '"Talvez" favorece o subjuntivo; "seja" é presente do subjuntivo.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está corretamente empregado no futuro do subjuntivo.',
   '{"A":"Se ele estudar, será aprovado.","B":"Se ele estudará, será aprovado.","C":"Quando ele estudasse, será aprovado.","D":"Caso ele estudará, será aprovado.","E":"Se ele estudou, será aprovado, necessariamente."}'::jsonb,
   'A', '"Se ele estudar" é futuro do subjuntivo.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está no imperativo.',
   '{"A":"O candidato estudou.","B":"O candidato estudará.","C":"Estude para a prova.","D":"O candidato estudaria.","E":"O candidato estudava."}'::jsonb,
   'C', '"Estude" expressa ordem ou conselho.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “Se eu pudesse, ajudaria”, o verbo “pudesse” está no:',
   '{"A":"Presente do indicativo.","B":"Pretérito imperfeito do subjuntivo.","C":"Pretérito perfeito do indicativo.","D":"Futuro do subjuntivo.","E":"Imperativo afirmativo."}'::jsonb,
   'B', '"Pudesse" é pretérito imperfeito do subjuntivo, em condição hipotética.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “intervir” está corretamente conjugado.',
   '{"A":"Se ele intervirá, haverá mudanças.","B":"Se ele intervesse, haverá mudanças.","C":"Se ele intervém, haverá mudanças, necessariamente.","D":"Se ele intervier, haverá mudanças.","E":"Se ele interviria, haverá mudanças."}'::jsonb,
   'D', '"Intervier" é futuro do subjuntivo de intervir (deriva de vir: se ele vier → se ele intervier).'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo “reaver” está corretamente empregado.',
   '{"A":"Ele reaveu o documento.","B":"Ele reaviu o documento.","C":"Ele reouve o documento.","D":"Ele reavê o documento ontem.","E":"Ele reaverá o documento ontem."}'::jsonb,
   'C', '"Reouve" é forma correta do pretérito perfeito de reaver; o verbo não segue integralmente a conjugação de haver.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na frase “O candidato está estudando”, temos:',
   '{"A":"Voz passiva.","B":"Locução verbal.","C":"Verbo no pretérito perfeito.","D":"Verbo no imperativo.","E":"Voz reflexiva."}'::jsonb,
   'B', '"Está estudando": verbo auxiliar + verbo principal no gerúndio — locução verbal.'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o particípio está corretamente empregado na construção tradicional.',
   '{"A":"O documento foi imprimido pelo servidor.","B":"O documento foi impresso pelo servidor.","C":"O documento foi imprimindo pelo servidor.","D":"O documento foi imprime pelo servidor.","E":"O documento foi imprimido-se."}'::jsonb,
   'B', '"Impresso" é o particípio irregular, tradicionalmente usado com ser.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “O servidor havia entregado os documentos”, a forma “entregado” é:',
   '{"A":"Infinitivo.","B":"Gerúndio.","C":"Particípio regular.","D":"Particípio irregular.","E":"Imperativo."}'::jsonb,
   'C', '"Entregado" é o particípio regular de entregar (o irregular é "entregue").'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está na voz passiva.',
   '{"A":"O servidor analisou o processo.","B":"O servidor está analisando o processo.","C":"O processo foi analisado pelo servidor.","D":"O servidor analisaria o processo.","E":"O servidor analisa o processo."}'::jsonb,
   'C', 'O processo (sujeito paciente) recebe a ação.'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a transformação correta da voz ativa para a passiva: “A comissão publicou o edital.”',
   '{"A":"O edital publicou a comissão.","B":"A comissão foi publicada pelo edital.","C":"O edital foi publicado pela comissão.","D":"Publicou-se a comissão pelo edital.","E":"O edital publicou-se pela comissão."}'::jsonb,
   'C', 'O objeto direto passa a sujeito paciente; verbo SER + particípio; o sujeito agente vira agente da passiva.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a concordância da voz passiva sintética está correta.',
   '{"A":"Publica-se editais.","B":"Publicam-se editais.","C":"Publicam-se edital.","D":"Publicado-se editais.","E":"Publicou-se editais."}'::jsonb,
   'B', '"Editais" é sujeito paciente plural: o verbo vai ao plural.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Em “Precisa-se de funcionários”, o “se” funciona como:',
   '{"A":"Pronome reflexivo.","B":"Pronome apassivador.","C":"Índice de indeterminação do sujeito.","D":"Conjunção integrante.","E":"Pronome recíproco."}'::jsonb,
   'C', '"Precisar de" exige preposição: sujeito indeterminado, verbo no singular.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que “se” é pronome apassivador.',
   '{"A":"Precisa-se de candidatos.","B":"Vive-se bem.","C":"Trata-se de assuntos importantes.","D":"Vendem-se casas.","E":"O candidato se arrependeu."}'::jsonb,
   'D', '"Vendem-se casas" = "Casas são vendidas": passiva sintética.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Em “Os candidatos se cumprimentaram”, o pronome “se” indica:',
   '{"A":"Condição.","B":"Indeterminação.","C":"Passividade.","D":"Reciprocidade.","E":"Conjunção."}'::jsonb,
   'D', 'Um candidato cumprimentou o outro: valor recíproco.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Em “O candidato se preparou”, o pronome “se” apresenta valor:',
   '{"A":"Reflexivo.","B":"Apassivador.","C":"Condicional.","D":"Integrante.","E":"Indeterminador."}'::jsonb,
   'A', 'O sujeito pratica e recebe a ação: valor reflexivo.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Na frase “O candidato estudou [bastante]”, a palavra entre colchetes é:',
   '{"A":"Adjetivo.","B":"Pronome pessoal.","C":"Advérbio de intensidade.","D":"Artigo.","E":"Numeral ordinal."}'::jsonb,
   'C', '"Bastante" modifica o verbo "estudou": advérbio de intensidade.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que “meio” está empregado corretamente.',
   '{"A":"A candidata estava meia cansada.","B":"A candidata estava meio cansada.","C":"A candidata estava meios cansada.","D":"A candidata estava meia preocupada, sendo “meia” advérbio.","E":"A candidata estava meios preocupada."}'::jsonb,
   'B', '"Meio" (um pouco) é advérbio e invariável.'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “Os servidores trabalharam [cuidadosamente]”, o advérbio indica:',
   '{"A":"Lugar.","B":"Tempo.","C":"Intensidade.","D":"Modo.","E":"Negação."}'::jsonb,
   'D', '"Cuidadosamente" indica como os servidores trabalharam: modo.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que há advérbio de dúvida.',
   '{"A":"Certamente ele será aprovado.","B":"Nunca desistirei.","C":"Talvez ele compareça.","D":"O servidor trabalha bem.","E":"O candidato chegou ontem."}'::jsonb,
   'C', '"Talvez" expressa dúvida ou possibilidade.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Na frase “O servidor chegou [ontem]”, o advérbio indica:',
   '{"A":"Lugar.","B":"Tempo.","C":"Modo.","D":"Intensidade.","E":"Afirmação."}'::jsonb,
   'B', '"Ontem" indica quando ocorreu a ação: tempo.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que “muito” é advérbio.',
   '{"A":"Muitos candidatos compareceram.","B":"Muitas questões foram resolvidas.","C":"O servidor trabalhou muito.","D":"Muitos documentos foram entregues.","E":"Muitas pessoas chegaram."}'::jsonb,
   'C', 'Em "trabalhou muito", a palavra modifica o verbo: advérbio. Nas demais, acompanha substantivos.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que o advérbio modifica um adjetivo.',
   '{"A":"O candidato estudou diariamente.","B":"O servidor respondeu rapidamente.","C":"A prova estava extremamente difícil.","D":"O juiz chegou ontem.","E":"O documento está aqui."}'::jsonb,
   'C', '"Extremamente" intensifica o adjetivo "difícil".'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “O servidor permaneceu [alerta]”, a palavra entre colchetes é empregada:',
   '{"A":"Necessariamente no plural.","B":"Como advérbio invariável.","C":"Como numeral.","D":"Como artigo.","E":"Como pronome relativo."}'::jsonb,
   'B', 'Nesse emprego adverbial, "alerta" é invariável ("os servidores permaneceram alerta").'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa em que “só” funciona como advérbio, com sentido de “somente”.',
   '{"A":"Os candidatos ficaram [sós].","B":"O servidor estava [só].","C":"[Só] o servidor apresentou o documento.","D":"As candidatas ficaram [sós] na sala.","E":"O candidato estava sozinho."}'::jsonb,
   'C', '"Só o servidor" equivale a "somente o servidor": advérbio. Nas demais, "só/sós" é adjetivo (sozinho/sozinhos).'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que a locução adverbial indica modo.',
   '{"A":"De manhã.","B":"À noite.","C":"À direita.","D":"Com cuidado.","E":"Em breve."}'::jsonb,
   'D', '"Com cuidado" indica a maneira como a ação é realizada.'),

  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Em “Embora estivesse cansado, o servidor continuou trabalhando”, o verbo “estivesse” está no subjuntivo porque:',
   '{"A":"Expressa uma ordem.","B":"Apresenta uma concessão e uma circunstância não afirmada como fato central.","C":"Indica futuro certo.","D":"Expressa ação concluída.","E":"Indica afirmação categórica."}'::jsonb,
   'B', '"Embora" é conjunção concessiva e normalmente exige subjuntivo.'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Assinale a alternativa em que a forma verbal está correta.',
   '{"A":"Quando ele vir o documento, avisará.","B":"Quando ele ver o documento, avisará.","C":"Quando ele viu o documento, avisará.","D":"Quando ele verá o documento, avisará.","E":"Quando ele visse o documento, avisará."}'::jsonb,
   'A', 'Futuro do subjuntivo de ver: vir. (Não confundir com "quando ele vier", do verbo vir.)'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo apresenta ideia de hábito no passado.',
   '{"A":"O servidor analisou o processo.","B":"O servidor analisava os processos diariamente.","C":"O servidor analisará os processos.","D":"O servidor analisaria os processos.","E":"O servidor analise os processos."}'::jsonb,
   'B', '"Analisava ... diariamente": pretérito imperfeito com valor habitual.'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a alternativa em que a voz passiva sintética foi corretamente transformada em passiva analítica: “Analisam-se os documentos.”',
   '{"A":"Os documentos analisam-se.","B":"Os documentos são analisados.","C":"Os documentos analisaram.","D":"Analisam os documentos.","E":"Os documentos analisavam-se."}'::jsonb,
   'B', '"Analisam-se os documentos" = "Os documentos são analisados".'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Assinale a alternativa em que o “se” funciona como conjunção condicional.',
   '{"A":"Vendem-se imóveis.","B":"Precisa-se de servidores.","C":"O candidato se preparou.","D":"Se estudar, será aprovado.","E":"Trata-se de um assunto importante."}'::jsonb,
   'D', '"Se estudar, será aprovado" apresenta condição.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do advérbio está correto.',
   '{"A":"Havia menas pessoas.","B":"Os candidatos estavam meias cansados.","C":"As candidatas estavam meio preocupadas.","D":"Os servidores estavam bastantes preparados, sendo “bastantes” advérbio.","E":"A candidata estava meia nervosa, sendo “meia” advérbio."}'::jsonb,
   'C', '"Meio" (um pouco) é advérbio invariável. "Menas" não existe; "bastante" advérbio também é invariável.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Em “O documento será encaminhado [imediatamente]”, o advérbio indica:',
   '{"A":"Negação.","B":"Lugar.","C":"Modo.","D":"Tempo.","E":"Dúvida."}'::jsonb,
   'D', '"Imediatamente" indica quando a ação deve ocorrer: tempo.'),
  ((select id from b_x4), 38, 'Língua Portuguesa',
   'Assinale a alternativa em que a troca do tempo verbal altera a relação temporal da frase: “O servidor [analisou/analisava/havia analisado/analisará] o documento.”',
   '{"A":"O servidor analisou o documento.","B":"O servidor analisava o documento.","C":"O servidor havia analisado o documento.","D":"O servidor analisará o documento.","E":"Todas as alternativas apresentam diferenças de sentido temporal."}'::jsonb,
   'E', 'Cada forma muda a relação temporal: analisou (concluído); analisava (continuidade ou hábito); havia analisado (anterioridade); analisará (futuro).'),
  ((select id from b_x4), 39, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego verbal.',
   '{"A":"Se ele manter a decisão, haverá recurso.","B":"Se ele mantiver a decisão, haverá recurso.","C":"Se ele mantevesse a decisão, haverá recurso.","D":"Se ele manteria a decisão, haverá recurso.","E":"Se ele mantêm a decisão, haverá recurso."}'::jsonb,
   'B', 'Manter deriva de ter (ter → tiver; manter → mantiver): futuro do subjuntivo.'),
  ((select id from b_x4), 40, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra entre colchetes é advérbio.',
   '{"A":"A decisão foi [correta].","B":"O candidato é [rápido].","C":"O servidor trabalha [rapidamente].","D":"O documento é [importante].","E":"O funcionário é [competente]."}'::jsonb,
   'C', '"Rapidamente" modifica o verbo "trabalha" e indica modo. As demais caracterizam substantivos (adjetivos).'),

  ((select id from b_rev), 41, 'Língua Portuguesa',
   'Leia: “Os servidores [analisaram] os documentos e [encaminharam] o processo ao magistrado.” O emprego dos verbos entre colchetes indica ações:',
   '{"A":"Habituais e contínuas no presente.","B":"Futuras e condicionadas a uma situação.","C":"Concluídas no passado.","D":"Simultâneas e ainda não concluídas.","E":"Hipotéticas e dependentes de autorização."}'::jsonb,
   'C', 'Pretérito perfeito do indicativo: ações concluídas no passado.'),
  ((select id from b_rev), 42, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo expressa corretamente uma ação habitual no passado.',
   '{"A":"Ontem, o escrevente [protocolou] a petição.","B":"Naquela época, os funcionários [trabalhavam] até mais tarde.","C":"Amanhã, os servidores [trabalharão] em regime especial.","D":"O servidor [terá concluído] o expediente.","E":"O magistrado [decidiria] o caso, se recebesse os autos."}'::jsonb,
   'B', '"Trabalhavam" (pretérito imperfeito) com "naquela época" indica hábito no passado.'),
  ((select id from b_rev), 43, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está corretamente empregado no futuro do subjuntivo.',
   '{"A":"Se o servidor vir o documento, deverá encaminhá-lo.","B":"Quando o servidor ver o documento, deverá encaminhá-lo.","C":"Caso o servidor vê o documento, deverá encaminhá-lo.","D":"Se o servidor visse o documento, deverá encaminhá-lo.","E":"Quando o servidor vendo o documento, deverá encaminhá-lo."}'::jsonb,
   'A', 'Futuro do subjuntivo de ver: "se o servidor vir". "Ver" (infinitivo) não serve aqui.'),
  ((select id from b_rev), 44, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego do subjuntivo está de acordo com a norma-padrão.',
   '{"A":"É necessário que os documentos estão completos.","B":"Talvez o servidor comparece amanhã.","C":"Espero que a audiência seja realizada no horário.","D":"Embora o processo foi complexo, houve solução.","E":"Caso os autos foram encaminhados, haverá análise."}'::jsonb,
   'C', '"Espero que ... seja realizada": presente do subjuntivo. As demais usam o indicativo onde se exige o subjuntivo.'),
  ((select id from b_rev), 45, 'Língua Portuguesa',
   'Assinale a alternativa em que a conjugação verbal está correta.',
   '{"A":"Se o servidor manter a organização, evitará erros.","B":"Quando o juiz intervier, a situação será resolvida.","C":"Se ele propor uma solução, será analisada.","D":"Caso o funcionário reaver os documentos, deverá guardá-los.","E":"Quando o magistrado ver os autos, decidirá."}'::jsonb,
   'B', '"Intervier" é o futuro do subjuntivo de intervir (derivado de vir). As demais: mantiver, propuser, reouver e vir.'),
  ((select id from b_rev), 46, 'Língua Portuguesa',
   'Assinale a alternativa em que todos os verbos estão corretamente conjugados.',
   '{"A":"O servidor manteu os documentos e interviu no procedimento.","B":"O funcionário contia as informações e proveu o sistema.","C":"O magistrado interveio e manteve a decisão.","D":"Se ele conter os dados, resolverá o problema.","E":"Quando ela propor, o setor intervirá imediatamente."}'::jsonb,
   'C', '"Interveio" (de vir) e "manteve" (de ter) estão corretos. As demais: manteve/interveio, continha, contiver, propuser.'),
  ((select id from b_rev), 47, 'Língua Portuguesa',
   'Considere: “Após [conferir] os documentos, o servidor continuou [organizando] os processos, tendo [concluído] a tarefa ao final do expediente.” Os verbos entre colchetes estão, respectivamente, nas formas:',
   '{"A":"Gerúndio, infinitivo e particípio.","B":"Infinitivo, gerúndio e particípio.","C":"Particípio, infinitivo e gerúndio.","D":"Infinitivo, particípio e gerúndio.","E":"Gerúndio, particípio e infinitivo."}'::jsonb,
   'B', 'Conferir (infinitivo), organizando (gerúndio), concluído (particípio).'),
  ((select id from b_rev), 48, 'Língua Portuguesa',
   'Em “Os servidores [deverão encaminhar] os documentos até amanhã”, a locução verbal indica:',
   '{"A":"Ação concluída no passado.","B":"Hipótese irreal.","C":"Obrigação ou previsão relacionada ao futuro.","D":"Ação habitual no passado.","E":"Dúvida sobre uma ação presente."}'::jsonb,
   'C', '"Deverão" (auxiliar) + "encaminhar" (principal): obrigação ou previsão futura.'),
  ((select id from b_rev), 49, 'Língua Portuguesa',
   'Assinale a transformação correta da voz ativa para a passiva analítica: “A equipe revisou os documentos.”',
   '{"A":"Os documentos revisaram a equipe.","B":"A equipe foi revisada pelos documentos.","C":"Revisaram-se a equipe e os documentos.","D":"Os documentos foram revisados pela equipe.","E":"Os documentos eram revisar pela equipe."}'::jsonb,
   'D', 'Sujeito paciente + ser + particípio: "Os documentos foram revisados pela equipe".'),
  ((select id from b_rev), 50, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta voz reflexiva.',
   '{"A":"O processo foi encaminhado ao setor competente.","B":"Os documentos foram analisados pelo magistrado.","C":"O servidor se preparou para a audiência.","D":"Encaminharam-se os autos ao tribunal.","E":"O setor recebeu os documentos."}'::jsonb,
   'C', 'O servidor preparou a si mesmo: voz reflexiva. A e B são passivas analíticas; D, passiva sintética; E, ativa.'),
  ((select id from b_rev), 51, 'Língua Portuguesa',
   'Assinale a alternativa em que o “se” funciona como partícula apassivadora.',
   '{"A":"Precisa-se de servidores experientes.","B":"Vive-se bem naquela cidade.","C":"Vendem-se imóveis naquela região.","D":"O servidor arrependeu-se do erro.","E":"Trata-se de assunto complexo."}'::jsonb,
   'C', '"Vendem-se imóveis" = "Imóveis são vendidos": passiva sintética, verbo concordando com o sujeito paciente.'),
  ((select id from b_rev), 52, 'Língua Portuguesa',
   'Assinale a alternativa em que o sujeito está indeterminado por meio do pronome “se”.',
   '{"A":"Publicaram-se os editais.","B":"Alugam-se salas comerciais.","C":"Consertaram-se os equipamentos.","D":"Necessita-se de funcionários capacitados.","E":"Entregaram-se os documentos."}'::jsonb,
   'D', '"Necessitar de" exige preposição: sujeito indeterminado, verbo no singular. As demais são passivas sintéticas.'),
  ((select id from b_rev), 53, 'Língua Portuguesa',
   'Em “O servidor arrependeu[-se] de ter cometido o equívoco”, o “se” é classificado como:',
   '{"A":"Partícula apassivadora.","B":"Índice de indeterminação do sujeito.","C":"Pronome reflexivo com sentido de ação sobre si mesmo, obrigatoriamente.","D":"Parte integrante do verbo pronominal.","E":"Conjunção subordinativa condicional."}'::jsonb,
   'D', '"Arrepender-se" é verbo pronominal: o pronome faz parte da estrutura do verbo.'),
  ((select id from b_rev), 54, 'Língua Portuguesa',
   'Em “O servidor encaminhou os documentos [rapidamente] e permaneceu [aqui] durante toda a manhã”, os advérbios entre colchetes exprimem, respectivamente:',
   '{"A":"Intensidade e dúvida.","B":"Modo e lugar.","C":"Tempo e afirmação.","D":"Lugar e modo.","E":"Negação e tempo."}'::jsonb,
   'B', '"Rapidamente" é modo; "aqui" é lugar.'),
  ((select id from b_rev), 55, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra entre colchetes está corretamente classificada como advérbio.',
   '{"A":"Os servidores estavam [alertas].","B":"A servidora apresentou uma solução [rápida].","C":"O magistrado analisou [bastante] os documentos.","D":"Foram apresentadas [muitas] petições.","E":"O processo era [complexo]."}'::jsonb,
   'C', '"Bastante" modifica o verbo "analisou": advérbio de intensidade, invariável. As demais são adjetivos ou pronome.'),
  ((select id from b_rev), 56, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego da palavra “meio”.',
   '{"A":"A servidora estava meia cansada.","B":"O magistrado ficou meio preocupado.","C":"A funcionária estava meia nervosa.","D":"Os servidores estavam meios preocupados.","E":"A decisão foi meia difícil."}'::jsonb,
   'B', '"Meio" = "um pouco": advérbio invariável.'),
  ((select id from b_rev), 57, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “só” está empregada como advérbio, com sentido de “somente”.',
   '{"A":"Os servidores ficaram [sós] na sala.","B":"A funcionária estava [só], sem companhia.","C":"O magistrado [só] analisou os documentos.","D":"Os candidatos estavam [sós] durante a prova.","E":"A servidora permaneceu [só] no local."}'::jsonb,
   'C', 'Em "só analisou", equivale a "somente": advérbio. Nas demais, significa sozinho(s): adjetivo.'),
  ((select id from b_rev), 58, 'Língua Portuguesa',
   'Compare: I. Apenas o servidor encaminhou os documentos. II. O servidor encaminhou apenas os documentos. A alteração da posição de “apenas” modifica o sentido porque:',
   '{"A":"Na frase I, somente os documentos foram encaminhados; na II, somente o servidor realizou a ação.","B":"Na frase I, o foco é a exclusividade do sujeito; na II, a exclusividade recai sobre o objeto encaminhado.","C":"Nas duas frases, o advérbio modifica exclusivamente o verbo encaminhar.","D":"Nas duas frases, há exatamente o mesmo sentido, sem alteração de foco.","E":"Na frase II, o advérbio passa a ser um adjetivo."}'::jsonb,
   'B', 'Em I a exclusividade é do sujeito (só o servidor); em II, do objeto (só os documentos).'),
  ((select id from b_rev), 59, 'Língua Portuguesa',
   'Assinale a alternativa em que a expressão entre colchetes funciona como locução adverbial de tempo.',
   '{"A":"O servidor agiu [com cautela].","B":"Os autos foram encaminhados [à direita].","C":"A audiência ocorrerá [pela manhã].","D":"O magistrado decidiu [com firmeza].","E":"A equipe trabalhou [em silêncio]."}'::jsonb,
   'C', '"Pela manhã" indica tempo. As demais indicam modo (A, D, E) ou lugar (B).'),
  ((select id from b_rev), 60, 'Língua Portuguesa',
   'Leia: “Embora os servidores tenham concluído a análise, o magistrado ainda não decidiu o caso. Se os documentos estiverem devidamente organizados, a decisão poderá ser proferida rapidamente.” Assinale a alternativa correta.',
   '{"A":"“Tenham concluído” está no pretérito perfeito do indicativo e expressa certeza absoluta.","B":"“Estiverem” está no futuro do subjuntivo e expressa uma condição.","C":"“Poderá ser proferida” está na voz ativa e indica uma ação habitual.","D":"“Rapidamente” é adjetivo que caracteriza “decisão”.","E":"“Embora” expressa causa, e “se” é partícula apassivadora."}'::jsonb,
   'B', '"Se ... estiverem": futuro do subjuntivo, condição. A: "tenham concluído" é pretérito perfeito composto do subjuntivo. C: é voz passiva. D: "rapidamente" é advérbio de modo. E: "embora" é concessiva e "se" é condicional.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
