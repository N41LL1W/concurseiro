-- TJSP — Bloco I (Língua Portuguesa) — Módulo 13: morfologia — as dez classes de palavras (revisão ampla dos Módulos 4 e 5,
-- com preposição, conjunção e interjeição, que ainda não tinham sido tratadas).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 13 (Módulo 13).
delete from days where track = 'tjsp' and week = 101 and day_number = 13;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 13, 'Morfologia: as dez classes de palavras — identificação, classificação, emprego e flexões')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Introdução à morfologia, substantivo e adjetivo', 30, $$O QUE É MORFOLOGIA
Parte da gramática que estuda a estrutura, a formação, a classificação e as flexões das palavras. Tradicionalmente, dez classes. Variáveis: substantivo, adjetivo, artigo, numeral, pronome e verbo. Invariáveis: advérbio, preposição, conjunção e interjeição.
A classe depende do emprego na frase: "O jovem chegou cedo." (substantivo) × "O rapaz jovem chegou cedo." (adjetivo). Na primeira, "jovem" nomeia uma pessoa; na segunda, caracteriza "rapaz". Não classifique a palavra pela aparência: observe a função.

SUBSTANTIVO
Nomeia seres, pessoas, objetos, lugares, sentimentos, ações, estados, qualidades e conceitos: servidor, juiz, fórum, documento, amor, corrida, julgamento, cansaço, justiça. "O servidor entregou o documento ao juiz." (servidor, documento, juiz).
Classificação: comum (nomeia genericamente: cidade, tribunal); próprio (individualiza: Brasil, Ribeirão Preto, Tribunal de Justiça de São Paulo; em geral com inicial maiúscula); concreto (existência própria, real ou imaginária: mesa, fada, fantasma, Deus — não é só o que se toca); abstrato (sentimentos, ações, estados, qualidades e conceitos: felicidade, coragem, julgamento, crescimento, honestidade — "O servidor demonstrou honestidade." / "O servidor realizou um julgamento."); simples (um radical: pedra, chuva); composto (mais de um radical: guarda-chuva, passatempo, beija-flor, segunda-feira); primitivo (pedra, flor, terra, livro); derivado (pedreiro, florista, terrestre, livraria).
Coletivos: alcateia (lobos), arquipélago (ilhas), cardume (peixes), enxame (abelhas), manada (bois ou outros animais), matilha (cães), frota (veículos ou embarcações), biblioteca (livros), elenco (atores), banca (examinadores), congresso (parlamentares), júri (jurados), plateia (espectadores), rebanho (animais de criação). O coletivo no singular leva o verbo ao singular: "A plateia aplaudiu o espetáculo."
Flexão: gênero (menino/menina, servidor/servidora, juiz/juíza; biformes: homem/mulher, ator/atriz; uniformes: comum de dois gêneros — o/a estudante; sobrecomum — a criança; epiceno — a cobra macho/fêmea); número (documento/documentos, tribunal/tribunais, papel/papéis, anel/anéis, animal/animais, degrau/degraus, troféu/troféus; pão/pães, mão/mãos, cidadão/cidadãos, alemão/alemães, capitão/capitães); grau (aumentativo: casarão, livrão, homenzarrão; diminutivo: casinha, livrinho, rapazinho; analítico: casa grande, homem muito alto). Aumentativo e diminutivo nem sempre indicam tamanho: "paizinho" (carinho), "livrinho" (afeto ou desprezo), "problemão" (grande importância).

ADJETIVO
Caracteriza o substantivo (qualidade, estado, aparência, condição): servidor competente, documento importante, decisão justa, atendimento eficiente, processo demorado. "O servidor responsável analisou o documento urgente." (responsável e urgente = adjetivos).
Classificação: simples (bonito, rápido), composto (socioeconômico, político-administrativo, luso-brasileiro, azul-escuro), primitivo (bom, feliz, triste, belo), derivado (bondoso, infeliz, entristecido, brasileiro), pátrio ou gentílico (brasileiro, paulista, paulistano, mineiro, carioca, português, italiano; paulista = estado de São Paulo; paulistano = cidade de São Paulo).
Locução adjetiva (equivale a adjetivo): amor de mãe — materno; água da chuva — pluvial; problema do coração — cardíaco; carne de boi — bovina; energia do sol — solar; festa de junho — junina; atividade do campo — rural; amor de irmão — fraterno; período da noite — noturno; região da cidade — urbana. "O tribunal analisou um problema de ordem administrativa." ("de ordem administrativa" caracteriza "problema").
Flexão: gênero (bonito/bonita; competente/competente; trabalhador/trabalhadora), número (eficiente/eficientes), grau — comparativo de superioridade ("mais dedicado que"), inferioridade ("menos dedicado que") e igualdade ("tão dedicado quanto"); superlativo absoluto analítico ("muito dedicado"), sintético ("dedicadíssimo"); relativo de superioridade ("o mais dedicado da equipe") e de inferioridade ("o menos dedicado da equipe"). Formas especiais: bom — melhor — ótimo; mau — pior — péssimo; grande — maior — máximo; pequeno — menor — mínimo. Evite "mais melhor" e "menos pior".$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Artigo, numeral e pronomes', 35, $$ARTIGO
Acompanha o substantivo, determinando-o ou indeterminando-o. Definidos: o, a, os, as ("O servidor entregou o documento." — referência a elementos identificados). Indefinidos: um, uma, uns, umas ("Um servidor entregou um documento." — não identificados). A presença ou a troca do artigo altera o sentido: "O servidor apresentou o relatório." × "Um servidor apresentou o relatório." Artigos contribuem para especificar, generalizar ou individualizar.

NUMERAL
Quantidade, ordem, multiplicação ou fração. Cardinal: um, dois, dez, cem, mil ("O tribunal convocou vinte candidatos."). Ordinal: primeiro, segundo, décimo, vigésimo ("O candidato ficou em segundo lugar."). Multiplicativo: dobro, triplo, quádruplo ("O órgão recebeu o dobro de inscrições."). Fracionário: meio, terço, quarto, décimo, centésimo ("Um terço dos candidatos foi convocado.").
Numeral ou artigo? "Comprei um livro, não dois." (numeral: quantidade, em oposição a "dois") × "Um servidor procurou o diretor." (artigo indefinido: apresenta um servidor não identificado).

PRONOME
Acompanha ou substitui o substantivo, relacionando-o às pessoas do discurso ou indicando posse, localização, quantidade, indefinição etc. "Maria entregou o documento. Ela precisava dele para concluir o procedimento." Importantíssimo para a coesão.
Pessoais do caso reto (sujeito): eu, tu, ele/ela, nós, vós, eles/elas. Oblíquos átonos (complementos): me, te, se, o, a, lhe, nos, vos, os, as, lhes ("O diretor me chamou." "O servidor entregou-lhe o documento." "O candidato se preparou."). Oblíquos tônicos (com preposição): mim, ti, si, ele, ela, nós, vós, eles, elas, comigo, contigo ("O documento foi entregue a mim." "A decisão depende de ti." "Ela falou comigo.").
Eu ou mim: use "eu" quando for sujeito ("O documento foi entregue para eu analisar."); use "mim" como complemento da preposição ("O documento foi entregue para mim."). "Para eu fazer", "para eu estudar", "para eu resolver"; "para mim fazer" é inadequado.
Possessivos: meu, minha, teu, tua, seu, sua, nosso, nossa, vosso, vossa e flexões. "Seu" pode ser ambíguo: "João informou Pedro que seu documento estava pronto." (de João ou de Pedro?). Reescrita: "João informou Pedro de que o documento de Pedro estava pronto."
Demonstrativos: este/esta/isto, esse/essa/isso, aquele/aquela/aquilo. Espaço: este (perto de quem fala), esse (perto de quem ouve), aquele (longe de ambos). Tempo: este (presente), esse (passado ou futuro próximo ligado ao contexto), aquele (passado distante) — "Neste ano, pretendo estudar mais." "Naquela época, não existia internet." Texto: "este" anuncia o que vem ("O objetivo é este: garantir atendimento eficiente.", catáfora); "esse" retoma o que já foi dito ("O atendimento deve ser eficiente. Esse objetivo orienta a administração.", anáfora). Há usos contemporâneos mais flexíveis, mas a regra tradicional é útil para questões normativas.
Indefinidos: alguém, ninguém, tudo, nada, algum, nenhum, todo, certo, vários, muitos, poucos, qualquer, cada. "Todo candidato deve apresentar documento." (qualquer, cada) × "Todos os candidatos foram analisados." (totalidade do grupo). "Todo dia" (cada dia) × "todo o dia" (o dia inteiro).
Interrogativos: quem, que, qual, quanto — "Quem entregou o documento?" (direta); "Gostaria de saber quem entregou o documento." (indireta).
Relativos: que, quem, o qual (a qual, os quais, as quais), cujo (cuja, cujos, cujas), onde, quanto. "O servidor que entregou o relatório foi elogiado." "O documento cujo conteúdo foi alterado será revisado." Cujo indica posse, concorda com o elemento possuído e não admite artigo depois: "O servidor cujo documento foi extraviado registrou a ocorrência." (errado: "cujo o documento"). Onde (localização) × aonde (movimento com destino): "Onde você trabalha?" "Aonde você vai?" Prefira "em que", "no qual", "na qual" em situações abstratas.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Verbo: flexões, modos, formas nominais, locuções e transitividade', 30, $$O QUE É VERBO
Expressa ação (estudar, analisar), estado (ser, estar, permanecer), fenômeno da natureza (chover, nevar, ventar), mudança de estado (envelhecer, adoecer) ou ocorrência (acontecer, ocorrer). "Os servidores analisaram os documentos e encaminharam os processos."

FLEXÕES
Pessoa e número: eu estudo / nós estudamos; tu estudas / vós estudais; ele estuda / eles estudam. Tempo: presente (ação atual, habitual ou verdade geral); pretérito perfeito (ação concluída: "Eu estudei ontem."); pretérito imperfeito (hábito ou continuidade: "Eu estudava todas as tardes."); mais-que-perfeito (ação anterior a outra passada: "Quando cheguei, ele já estudara." / "já tinha estudado"); futuro do presente ("Eu estudarei amanhã."); futuro do pretérito (condição ou hipótese: "Eu estudaria mais se tivesse tempo.").
Modos: indicativo (certeza, fato: "O servidor trabalha."); subjuntivo (hipótese, dúvida, desejo, possibilidade: "Talvez o servidor trabalhe."); imperativo (ordem, pedido, conselho: "Trabalhe com atenção."). O subjuntivo aparece depois de talvez, é possível que, embora, caso, se, espero que, é necessário que ("Talvez o candidato consiga a aprovação." "Espero que todos estudem." "Caso haja necessidade, o atendimento será suspenso.").

FORMAS NOMINAIS
Infinitivo (-ar, -er, -ir: estudar, vender, partir; pode funcionar como substantivo: "Estudar exige disciplina."). Gerúndio (-ando, -endo, -indo: ação em desenvolvimento: "O servidor está analisando o processo."). Particípio (-ado, -ido e irregulares: concluído; tempos compostos e voz passiva: "O servidor havia concluído o relatório." "O relatório foi concluído pelo servidor."). Irregulares: fazer — feito; escrever — escrito; abrir — aberto; dizer — dito; ver — visto; pôr — posto.

LOCUÇÃO VERBAL
Dois ou mais verbos que funcionam como unidade (auxiliar + principal): estou estudando, vou trabalhar, tinha terminado, poderá acontecer, deve apresentar. "Os candidatos deverão apresentar os documentos." (deverão = auxiliar; apresentar = principal). Pegadinha: "tinha estudado" é forma composta (auxiliar ter + particípio); "estava estudando" é locução com gerúndio, que indica ação em desenvolvimento.

REGULARES, IRREGULARES, DEFECTIVOS E ABUNDANTES
Regulares: radical constante (estudar: estudo, estudava, estudarei). Irregulares: alteram radical ou terminações (fazer: faço, fiz, farei; trazer: trago, trouxe, trarei). Defectivos: sem conjugação completa (ex.: abolir, que não se usa em todas as pessoas do presente). Abundantes: mais de um particípio (aceitar: aceitado/aceito; entregar: entregado/entregue; expulsar: expulsado/expulso; imprimir: imprimido/impresso). A tradição recomenda ter/haver + regular (tinha aceitado, havia imprimido) e ser/estar + irregular (foi aceito, está impresso), mas há usos consagrados fora disso ("tinha aceito"); conheça a regra e observe o padrão da questão.

TRANSITIVIDADE (INTRODUÇÃO)
Intransitivo: sem complemento verbal ("O bebê nasceu."). Transitivo direto: complemento sem preposição obrigatória ("O servidor analisou o processo."). Transitivo indireto: complemento com preposição ("O candidato necessita de orientação."). Transitivo direto e indireto: dois complementos ("O servidor entregou o documento ao diretor."). A classificação pode variar com o sentido do verbo.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Advérbio e preposição', 25, $$ADVÉRBIO
Modifica verbo, adjetivo ou outro advérbio, acrescentando circunstâncias ou intensificando sentidos. "O servidor chegou cedo." (tempo). "O documento está muito importante." (intensifica o adjetivo). "O candidato respondeu bastante rapidamente." (intensifica o advérbio).
Tipos: tempo (hoje, ontem, amanhã, cedo, tarde, sempre, nunca); lugar (aqui, ali, lá, perto, longe, dentro, fora); modo (bem, mal, assim, rapidamente, cuidadosamente); intensidade (muito, pouco, bastante, demais, tão, menos); afirmação (sim, certamente, realmente, efetivamente); negação (não, nunca, jamais); dúvida (talvez, possivelmente, provavelmente); inclusão (também, inclusive, até); exclusão (apenas, somente, exclusivamente).
Locução adverbial: à noite, de manhã (tempo); à direita, de perto (lugar); com cuidado, às pressas, em silêncio, de propósito (modo); com certeza (afirmação); de modo algum (negação); em excesso (intensidade). "O servidor respondeu com cuidado."
Advérbio × adjetivo: "O servidor fala baixo." (advérbio de modo) × "O servidor é baixo." (adjetivo). "Os candidatos chegaram rápido." (advérbio, uso coloquial consagrado) × "Os candidatos são rápidos." (adjetivo). Meio: "Ela estava meio cansada." (advérbio: um pouco; invariável) × "meia dúzia" (numeral; varia). Bastante: "estudaram bastante" (advérbio; invariável) × "bastantes candidatos" (pronome indefinido; concorda).

PREPOSIÇÃO
Palavra invariável que estabelece relação entre dois termos. Essenciais: a, ante, após, até, com, contra, de, desde, em, entre, para, perante, por, sem, sob, sobre, trás. "O documento foi entregue ao diretor." "O candidato estudou para a prova." "O servidor trabalha com responsabilidade."
Relações: lugar (Moro em São Paulo); tempo (Trabalhou durante a manhã); causa (Tremia de frio); finalidade (Estudou para a prova); companhia (Saiu com os amigos); instrumento (Cortou com a tesoura); assunto (Falou sobre o concurso); origem (Veio de Ribeirão Preto); destino (Foi para o fórum); ausência (Trabalhou sem ajuda). A mesma preposição pode ter relações diferentes conforme o contexto.
Combinação e contração: combinação = união sem alteração sonora (a + o = ao; a + os = aos). Contração = com alteração (de + o = do; de + a = da; em + o = no; em + a = na; por + o = pelo; a + aquele = àquele). Quando a preposição "a" se une ao artigo "a" ou a pronomes iniciados por "a", ocorre a crase ("O servidor dirigiu-se à secretaria."); o estudo aprofundado foi feito no módulo de regência e crase.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Conjunção e interjeição', 25, $$CONJUNÇÃO
Invariável; liga orações ou termos semelhantes, estabelecendo relações de sentido. "O servidor estudou e foi aprovado." (adição).
Coordenativas (orações independentes sintaticamente): aditivas (e, nem, não só... mas também, bem como: "O candidato estudou Português e Matemática."); adversativas (mas, porém, contudo, entretanto, todavia, no entanto: "O candidato estudou bastante, mas não conseguiu a aprovação."); alternativas (ou, ou... ou, ora... ora, quer... quer, seja... seja: "O candidato poderá estudar de manhã ou à noite."); conclusivas (portanto, logo, por isso, assim, por conseguinte, pois posposto: "O candidato estudou bastante; portanto, estava preparado."); explicativas (porque, que, pois, porquanto: "Estude, porque a prova está próxima.").
Subordinativas: causais (porque, como, visto que, já que, uma vez que, dado que: "Como estava doente, o servidor não compareceu."); comparativas (como, assim como, tal qual, mais... que, menos... que, tão... quanto: "O candidato estudou mais do que esperava."); concessivas (embora, ainda que, mesmo que, apesar de que, conquanto, se bem que: "Embora estivesse cansado, continuou estudando."); condicionais (se, caso, desde que, contanto que, a menos que, salvo se: "Se estudar regularmente, terá melhores resultados."); conformativas (conforme, segundo, consoante, como: "O procedimento foi realizado conforme determina o regulamento."); consecutivas (que precedido de tão, tanto, tamanho; de modo que, de forma que, de sorte que: "Estudou tanto que conseguiu a aprovação."); finais (para que, a fim de que: "O servidor organizou os documentos para que todos fossem localizados facilmente."); proporcionais (à medida que, à proporção que, quanto mais... mais: "À medida que estudava, adquiria mais confiança."); temporais (quando, enquanto, assim que, logo que, depois que, antes que: "Quando a prova começou, todos ficaram em silêncio."); integrantes (que e se, introduzem orações substantivas: "Espero que você seja aprovado." "Não sei se o edital será publicado." — não expressam causa, condição ou oposição).

INTERJEIÇÃO
Palavra ou expressão invariável que expressa emoções, sentimentos, reações, apelos. Ah! (surpresa, compreensão, decepção), Oh! (admiração), Ufa! (alívio), Ai! (dor), Oba! (alegria), Nossa! (espanto), Psiu! (chamamento), Socorro! (pedido de ajuda), Bravo! (aprovação), Credo! (repulsa ou espanto), Tomara! (desejo), Silêncio! (pedido ou ordem). "Ufa! Finalmente terminei a prova." "Nossa! Como o tempo passou rápido!" "Psiu! Precisamos manter o silêncio." Pode ser uma expressão com mais de uma palavra: "Quem me dera!" (desejo).$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Palavras que mudam de classe, quadro geral e pegadinhas', 20, $$A MESMA PALAVRA EM CLASSES DIFERENTES
A classe é determinada pelo papel da palavra na frase.
"Que": pronome relativo ("O documento que chegou será analisado."); conjunção integrante ("Espero que você seja aprovado."); pronome interrogativo ("Que aconteceu?"); partícula de realce ("Quase que perdi o horário.").
"Como": advérbio interrogativo de modo ("Como você resolveu a questão?"); conjunção causal ("Como estava atrasado, correu."); conjunção comparativa ("Ele trabalha como o irmão."); verbo comer ("Eu como frutas diariamente.").
"Meio": advérbio ("Ela estava meio preocupada."); numeral ("Comprei meia garrafa de água."); substantivo ("O meio de transporte foi alterado.").
"Bastante": advérbio ("Os candidatos estudaram bastante."); pronome indefinido ("Havia bastantes candidatos na sala.").
"Só": adjetivo = sozinho ("O servidor estava só."); advérbio = somente ("O servidor só entregou o documento.").
"Melhor": adjetivo ("Este é o melhor candidato."); advérbio ("O candidato respondeu melhor.").
"Muito": pronome indefinido ("Muitos candidatos compareceram."); advérbio ("Os candidatos estudaram muito.").
"Os": artigo ("Os servidores chegaram.") × pronome oblíquo ("O diretor os analisou."). "O": artigo ("O servidor chamou o diretor.") × pronome oblíquo ("O servidor o chamou."). "Jovem": substantivo ("O jovem chegou.") × adjetivo ("O rapaz jovem chegou.").

COMO IDENTIFICAR CADA CLASSE
Análise de "Os dois servidores responsáveis entregaram rapidamente os documentos ao diretor, mas ele ainda não os analisou.": os (artigo), dois (numeral), servidores (substantivo), responsáveis (adjetivo), entregaram (verbo), rapidamente (advérbio), os (artigo), documentos (substantivo), ao (preposição + artigo), diretor (substantivo), mas (conjunção), ele (pronome), ainda (advérbio), não (advérbio), os (pronome oblíquo), analisou (verbo). A palavra "os" aparece duas vezes com classificações diferentes.

QUADRO GERAL DAS DEZ CLASSES
Substantivo nomeia (servidor); adjetivo caracteriza (competente); artigo determina ou indetermina (o, um); numeral indica quantidade, ordem ou fração (dois, segundo, metade); pronome substitui ou acompanha (ele, meu, aquele); verbo expressa ação, estado ou fenômeno (estudar); advérbio modifica verbo, adjetivo ou advérbio (ontem, muito, bem); preposição relaciona termos (de, com, para); conjunção liga termos ou orações (e, mas, porque); interjeição expressa emoções ou reações (Ufa!, Nossa!).

OS PONTOS QUE VOCÊ NÃO PODE ERRAR
1) Substantivo nomeia; adjetivo caracteriza. 2) Artigo determina ou indetermina. 3) Numeral: quantidade, ordem, multiplicação, fração. 4) Pronome acompanha ou substitui. 5) Verbo: ação, estado, fenômeno, ocorrência. 6) Advérbio modifica verbo, adjetivo ou advérbio. 7) Preposição relaciona termos. 8) Conjunção liga termos ou orações. 9) Interjeição expressa emoção. 10) A mesma palavra pode mudar de classe conforme o contexto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 5 — Substantivo, adjetivo, artigo e numeral', 8,
    $$Nas questões em que há palavra a classificar, ela aparece entre colchetes.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 6 a 10 — Pronomes', 8, $$Atenção a eu × mim, "este" × "esse" e "cujo".$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 15 — Verbos e advérbios', 8, $$Modo, tempo, locução verbal, advérbio × adjetivo e "meio".$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Questões 16 a 20 — Preposição, conjunção, interjeição e classificação contextual', 8, $$Classifique pelo contexto.$$
  from d returning id
),
b_x5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 32 — Complementares', 12, $$Doze questões extras: relações das preposições, contração, conjunções subordinativas, "se" integrante, "como", "os" e interjeição.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 12, 'Língua Portuguesa', 'revisao', 'Pegadinhas, plano de revisão e próximo módulo', 8, $$QUADRO DE PEGADINHAS
"O jovem chegou." (substantivo) × "O rapaz jovem chegou." (adjetivo). "Ela estava meio cansada." (advérbio) × "Comprei meia garrafa." (numeral). "Estudaram bastante." (advérbio) × "Havia bastantes candidatos." (pronome indefinido). "O servidor estava só." (adjetivo) × "O servidor só trabalhou." (advérbio). "O documento que chegou." (pronome relativo) × "Espero que chegue." (conjunção integrante). "O servidor me chamou." (pronome oblíquo). "O servidor chamou o diretor." (o = artigo) × "O servidor o chamou." (o = pronome oblíquo).

PLANO DE REVISÃO EM CINCO DIAS
Dia 1: substantivo, adjetivo, artigo e numeral. Dia 2: pronomes pessoais, possessivos, demonstrativos e indefinidos. Dia 3: pronomes relativos, verbos e formas nominais. Dia 4: advérbios, preposições, conjunções e interjeições. Dia 5: revisão geral e as 20 questões. Meta: pelo menos 16 acertos nas 20 questões; se ficar abaixo, revise as palavras que mudam de classe. Os erros entram automaticamente no caderno de erros do app.

OBSERVAÇÃO
Este módulo retoma os Módulos 4 e 5 e acrescenta preposição, conjunção e interjeição. Se estiver sem tempo, priorize os blocos de advérbio/preposição, conjunção/interjeição e de mudança de classe.

PRÓXIMO MÓDULO
Módulo 14 — sintaxe da oração: sujeito e predicado, tipos de sujeito e de predicado, predicação verbal, complementos verbais, complemento nominal, adjuntos adnominal e adverbial, aposto e vocativo. A análise sintática é a base para concordância, regência, pontuação, crase e colocação pronominal.
Marque este bloco como concluído para fechar o Módulo 13.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Na frase “A honestidade é uma qualidade indispensável ao servidor público”, as palavras “honestidade” e “indispensável” são, respectivamente:',
   '{"A":"Adjetivo e substantivo.","B":"Substantivo e adjetivo.","C":"Advérbio e substantivo.","D":"Pronome e adjetivo.","E":"Substantivo e advérbio."}'::jsonb,
   'B', '"Honestidade" nomeia uma qualidade (substantivo abstrato); "indispensável" a caracteriza (adjetivo).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra entre colchetes funciona como substantivo.',
   '{"A":"O candidato [jovem] foi aprovado.","B":"O [jovem] apresentou os documentos.","C":"O servidor demonstrou comportamento [adequado].","D":"A decisão foi considerada [justa].","E":"O funcionário respondeu [rapidamente]."}'::jsonb,
   'B', 'Em "O jovem", a palavra nomeia uma pessoa: substantivo. Em A, C e D, caracteriza substantivos (adjetivos); em E, "rapidamente" é advérbio.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Na frase “Um candidato apresentou dois documentos”, as palavras “um” e “dois” são, respectivamente:',
   '{"A":"Artigo indefinido e numeral cardinal.","B":"Numeral cardinal e artigo indefinido.","C":"Pronome e numeral ordinal.","D":"Artigo definido e numeral multiplicativo.","E":"Numeral fracionário e artigo indefinido."}'::jsonb,
   'A', '"Um" apresenta um candidato de modo indefinido (artigo); "dois" indica quantidade (numeral cardinal).'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que há um substantivo abstrato.',
   '{"A":"Mesa.","B":"Computador.","C":"Honestidade.","D":"Cadeira.","E":"Fórum."}'::jsonb,
   'C', '"Honestidade" nomeia uma qualidade: abstrato. As demais são concretas.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Na expressão “servidores [extremamente] competentes”, a palavra entre colchetes é:',
   '{"A":"Substantivo.","B":"Adjetivo.","C":"Advérbio.","D":"Pronome.","E":"Preposição."}'::jsonb,
   'C', '"Extremamente" intensifica o adjetivo "competentes": advérbio de intensidade.'),

  ((select id from b_x2), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que o uso de “eu” ou “mim” está de acordo com a norma-padrão.',
   '{"A":"O documento foi entregue para mim analisar.","B":"Entre eu e você, não existe problema.","C":"O servidor trouxe o processo para eu examinar.","D":"O diretor pediu para mim comparecer amanhã.","E":"A decisão depende de eu."}'::jsonb,
   'C', '"Eu" é sujeito de "examinar". Em A e D, o correto seria "eu"; em B, "entre mim e você"; em E, "depende de mim".'),
  ((select id from b_x2), 7, 'Língua Portuguesa',
   'Na frase “O candidato que estudou regularmente conseguiu a aprovação”, o termo “que” é:',
   '{"A":"Conjunção integrante.","B":"Pronome relativo.","C":"Pronome indefinido.","D":"Advérbio.","E":"Preposição."}'::jsonb,
   'B', '"Que" retoma "candidato" e introduz oração adjetiva: pronome relativo.'),
  ((select id from b_x2), 8, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome demonstrativo antecipa uma informação que será apresentada depois.',
   '{"A":"Esse documento foi analisado ontem.","B":"Aquela decisão foi publicada no mês passado.","C":"O objetivo é este: garantir a eficiência do atendimento.","D":"Essa medida deverá ser observada por todos.","E":"Aquele servidor foi convocado."}'::jsonb,
   'C', '"Este" anuncia a informação que vem depois dos dois-pontos: referência catafórica.'),
  ((select id from b_x2), 9, 'Língua Portuguesa',
   'Na frase “O servidor entregou-lhe o relatório”, o termo “lhe” é:',
   '{"A":"Pronome pessoal oblíquo átono.","B":"Pronome pessoal do caso reto.","C":"Pronome possessivo.","D":"Pronome demonstrativo.","E":"Pronome relativo."}'::jsonb,
   'A', '"Lhe" é pronome oblíquo átono, complemento indireto do verbo.'),
  ((select id from b_x2), 10, 'Língua Portuguesa',
   'Na frase “O candidato cujo documento foi extraviado deverá solicitar uma segunda via”, o pronome “cujo” estabelece relação de:',
   '{"A":"Comparação.","B":"Posse.","C":"Lugar.","D":"Tempo.","E":"Intensidade."}'::jsonb,
   'B', '"Cujo" indica posse: o documento pertence ao candidato.'),

  ((select id from b_x3), 11, 'Língua Portuguesa',
   'Na frase “Talvez os candidatos [consigam] a aprovação”, o verbo entre colchetes está no modo:',
   '{"A":"Indicativo.","B":"Imperativo.","C":"Subjuntivo.","D":"Infinitivo.","E":"Gerúndio."}'::jsonb,
   'C', '"Talvez" expressa dúvida e favorece o subjuntivo; "consigam" é presente do subjuntivo.'),
  ((select id from b_x3), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o verbo está no pretérito imperfeito do indicativo.',
   '{"A":"O candidato estudou ontem.","B":"O candidato estudava diariamente.","C":"O candidato estudará amanhã.","D":"O candidato estudaria mais.","E":"O candidato estuda atualmente."}'::jsonb,
   'B', '"Estudava" é pretérito imperfeito e indica hábito no passado.'),
  ((select id from b_x3), 13, 'Língua Portuguesa',
   'Na frase “Os servidores estavam analisando os processos”, a expressão “estavam analisando” constitui:',
   '{"A":"Um substantivo composto.","B":"Uma locução verbal.","C":"Uma locução adjetiva.","D":"Um advérbio de modo.","E":"Uma conjunção subordinativa."}'::jsonb,
   'B', 'Auxiliar "estavam" + verbo principal no gerúndio "analisando": locução verbal.'),
  ((select id from b_x3), 14, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra entre colchetes é um advérbio.',
   '{"A":"O servidor apresentou uma resposta [rápida].","B":"A equipe realizou um trabalho [cuidadoso].","C":"O candidato respondeu [rapidamente].","D":"A decisão foi [justa].","E":"O documento estava [completo]."}'::jsonb,
   'C', '"Rapidamente" modifica o verbo "respondeu": advérbio de modo. As demais caracterizam substantivos (adjetivos).'),
  ((select id from b_x3), 15, 'Língua Portuguesa',
   'Na frase “As candidatas estavam [meio] preocupadas”, a palavra entre colchetes é:',
   '{"A":"Numeral e deve concordar com “candidatas”.","B":"Substantivo e indica metade.","C":"Advérbio e permanece invariável.","D":"Adjetivo e deve ser flexionado.","E":"Pronome relativo."}'::jsonb,
   'C', '"Meio" (= um pouco) modifica o adjetivo "preocupadas": advérbio invariável.'),

  ((select id from b_x4), 16, 'Língua Portuguesa',
   'Na frase “O servidor entregou o documento ao diretor”, a palavra “ao” resulta da combinação de:',
   '{"A":"Artigo e pronome.","B":"Preposição e artigo.","C":"Duas preposições.","D":"Pronome e conjunção.","E":"Advérbio e artigo."}'::jsonb,
   'B', '"Ao" = preposição "a" + artigo "o".'),
  ((select id from b_x4), 17, 'Língua Portuguesa',
   'Na frase “Embora estivesse cansado, o candidato continuou estudando”, a conjunção “embora” expressa:',
   '{"A":"Causa.","B":"Consequência.","C":"Concessão.","D":"Condição.","E":"Finalidade."}'::jsonb,
   'C', '"Embora" é conjunção subordinativa concessiva.'),
  ((select id from b_x4), 18, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “bastante” funciona como advérbio.',
   '{"A":"Havia bastantes documentos na mesa.","B":"Muitos candidatos apresentaram bastantes recursos.","C":"Os servidores trabalharam bastante durante o expediente.","D":"Bastantes pessoas compareceram à reunião.","E":"Foram recebidas bastantes solicitações."}'::jsonb,
   'C', 'Em "trabalharam bastante", modifica o verbo e é invariável. Nas demais, acompanha substantivos (pronome indefinido) e varia.'),
  ((select id from b_x4), 19, 'Língua Portuguesa',
   'Na frase “Ufa! Finalmente o trabalho foi concluído”, a palavra “Ufa!” é classificada como:',
   '{"A":"Advérbio.","B":"Conjunção.","C":"Interjeição.","D":"Preposição.","E":"Pronome."}'::jsonb,
   'C', '"Ufa!" expressa alívio: interjeição.'),
  ((select id from b_x4), 20, 'Língua Portuguesa',
   'Observe: I. O servidor só entregou o relatório. II. O servidor estava só na sala. A classificação de “só” nas duas frases é, respectivamente:',
   '{"A":"Adjetivo e advérbio.","B":"Advérbio e adjetivo.","C":"Substantivo e advérbio.","D":"Pronome e adjetivo.","E":"Advérbio e substantivo."}'::jsonb,
   'B', 'Em I, "só" = somente (advérbio); em II, "só" = sozinho (adjetivo).'),

  ((select id from b_x5), 21, 'Língua Portuguesa',
   'Em “Tremia de frio”, a preposição “de” estabelece relação de:',
   '{"A":"Lugar.","B":"Causa.","C":"Instrumento.","D":"Companhia.","E":"Finalidade."}'::jsonb,
   'B', 'O frio é a causa do tremor.'),
  ((select id from b_x5), 22, 'Língua Portuguesa',
   'Em “Cortou o papel com a tesoura”, a preposição “com” indica:',
   '{"A":"Companhia.","B":"Instrumento.","C":"Causa.","D":"Tempo.","E":"Assunto."}'::jsonb,
   'B', 'A tesoura é o instrumento da ação.'),
  ((select id from b_x5), 23, 'Língua Portuguesa',
   'A palavra “do”, em “o relatório do diretor”, resulta da contração de:',
   '{"A":"de + o","B":"a + o","C":"em + o","D":"por + o","E":"para + o"}'::jsonb,
   'A', 'De + o = do (contração, com alteração sonora).'),
  ((select id from b_x5), 24, 'Língua Portuguesa',
   'Em “O procedimento foi realizado conforme determina o regulamento”, a conjunção “conforme” expressa:',
   '{"A":"Conformidade.","B":"Causa.","C":"Condição.","D":"Concessão.","E":"Finalidade."}'::jsonb,
   'A', '"Conforme" é conjunção subordinativa conformativa.'),
  ((select id from b_x5), 25, 'Língua Portuguesa',
   'Em “O servidor organizou os documentos para que todos fossem localizados com facilidade”, “para que” expressa:',
   '{"A":"Finalidade.","B":"Consequência.","C":"Concessão.","D":"Proporção.","E":"Tempo."}'::jsonb,
   'A', '"Para que" é conjunção final.'),
  ((select id from b_x5), 26, 'Língua Portuguesa',
   'Em “Estudou tanto que conseguiu a aprovação”, a oração introduzida por “que” expressa:',
   '{"A":"Causa.","B":"Consequência.","C":"Finalidade.","D":"Condição.","E":"Comparação."}'::jsonb,
   'B', '"Tanto... que" introduz oração consecutiva.'),
  ((select id from b_x5), 27, 'Língua Portuguesa',
   'Em “À medida que estudava, adquiria mais confiança”, “à medida que” expressa:',
   '{"A":"Proporção.","B":"Causa.","C":"Oposição.","D":"Condição.","E":"Conclusão."}'::jsonb,
   'A', 'Acontecimentos que variam juntos: proporção.'),
  ((select id from b_x5), 28, 'Língua Portuguesa',
   'Em “Não sei se o edital será publicado”, o “se” é:',
   '{"A":"Conjunção condicional.","B":"Conjunção integrante.","C":"Pronome reflexivo.","D":"Partícula apassivadora.","E":"Índice de indeterminação do sujeito."}'::jsonb,
   'B', 'Introduz oração subordinada substantiva (objeto de "sei"): conjunção integrante.'),
  ((select id from b_x5), 29, 'Língua Portuguesa',
   'Em “Como estava atrasado, o servidor correu”, a palavra “como” é conjunção que expressa:',
   '{"A":"Causa.","B":"Comparação.","C":"Modo.","D":"Conformidade.","E":"Finalidade."}'::jsonb,
   'A', 'A oração com "como" apresenta a causa da corrida: conjunção causal.'),
  ((select id from b_x5), 30, 'Língua Portuguesa',
   'Em “O servidor os analisou”, a palavra “os” é:',
   '{"A":"Artigo definido.","B":"Pronome pessoal oblíquo.","C":"Preposição.","D":"Conjunção.","E":"Numeral."}'::jsonb,
   'B', '"Os" substitui os documentos (objeto direto): pronome oblíquo, e não artigo.'),
  ((select id from b_x5), 31, 'Língua Portuguesa',
   'Segundo a norma-padrão tradicional, complete: “________ você vai depois do expediente?”',
   '{"A":"Onde","B":"Aonde","C":"Cujo","D":"Que","E":"Quem"}'::jsonb,
   'B', '"Aonde" indica movimento com destino ("vai a algum lugar"); "onde" indica localização.'),
  ((select id from b_x5), 32, 'Língua Portuguesa',
   'Em “Quem me dera!”, a expressão funciona como:',
   '{"A":"Pronome interrogativo.","B":"Interjeição, expressando desejo.","C":"Conjunção.","D":"Advérbio.","E":"Preposição."}'::jsonb,
   'B', 'Expressão com valor de interjeição, que manifesta desejo.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
