-- TJSP — Bloco I (Língua Portuguesa) — Módulo 4: classes de palavras (parte 1): substantivos, adjetivos, artigos, numerais e pronomes.
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 4 (Módulo 4).
delete from days where track = 'tjsp' and week = 101 and day_number = 4;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 4, 'Classes de palavras (parte 1): substantivos, adjetivos, artigos, numerais e pronomes')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Substantivos: classificação, coletivos, gênero, número e grau', 35, $$POR QUE ESTE MÓDULO IMPORTA
A banca costuma cobrar classes gramaticais não só perguntando a classificação de uma palavra, mas principalmente o efeito de sentido que ela produz no texto, sua função, substituição, referência e relação com outras palavras. Estudaremos substantivos, adjetivos, artigos, numerais e pronomes, com emprego e efeito de sentido.

O QUE É SUBSTANTIVO
Classe que, em regra, nomeia seres, pessoas, objetos, lugares, sentimentos, ações, estados, qualidades, conceitos e fenômenos. Juiz (pessoa/profissão), tribunal (instituição), casa (objeto/lugar), tristeza (sentimento), coragem (qualidade), justiça (conceito), corrida (ação), chuva (fenômeno). "A servidora demonstrou coragem durante o atendimento." — "servidora" nomeia uma pessoa; "coragem" nomeia uma qualidade; ambas são substantivos.

CLASSIFICAÇÃO
Comum: nomeia seres de uma categoria de modo genérico (cidade, pessoa, servidor, tribunal, documento, processo). Próprio: individualiza um ser específico (Brasil, Ribeirão Preto, Maria, Tribunal de Justiça de São Paulo, VUNESP), em regra com inicial maiúscula. Pegadinha: inicial maiúscula não significa automaticamente substantivo próprio — pode ser só início de frase.
Concreto: nomeia seres com existência própria, real ou imaginária (cadeira, computador, pessoa, cachorro, anjo, fantasma, fada). Não precisa ser algo que se possa tocar: anjo, fantasma e fada são concretos.
Abstrato: nomeia conceitos, sentimentos, qualidades, estados ou ações que dependem de algum ser para se manifestar (amor, felicidade, tristeza, honestidade, beleza, inteligência, confiança, medo, desenvolvimento, destruição). "A honestidade do servidor foi reconhecida." (qualidade). "A destruição do documento causou prejuízo." (ação). "A tristeza tomou conta da pessoa." (sentimento).
Simples: um radical (pedra, livro, flor, chuva, casa). Composto: mais de um radical (guarda-chuva, passatempo, beija-flor, couve-flor, segunda-feira, paraquedas). Composto não é necessariamente com hífen: "passatempo" é composto sem hífen.
Primitivo: não deriva de outra palavra da língua (pedra, flor, casa, livro, terra). Derivado: formado a partir de outra: pedra → pedreiro; flor → florista; casa → caseiro; livro → livraria; terra → terrestre; papel → papelaria.

COLETIVOS
Mesmo no singular, representam um conjunto de seres: alcateia (lobos), cardume (peixes), enxame (abelhas), rebanho (ovelhas), manada (animais), matilha (cães), arquipélago (ilhas), biblioteca (livros), plateia (espectadores), turma (pessoas/alunos), esquadrilha (aviões), frota (veículos ou embarcações), júri (jurados), elenco (atores), pomar (árvores frutíferas), batalhão (soldados).
Para a prova: o coletivo é gramaticalmente singular. "A plateia aplaudiu o espetáculo." — o verbo fica no singular porque o núcleo do sujeito é "plateia".

GÊNERO
Masculino: o aluno, o servidor, o processo, o juiz. Feminino: a aluna, a servidora, a sentença, a juíza.
Substantivos uniformes: epicenos (animais, um só gênero gramatical: a cobra macho/fêmea; o jacaré macho/fêmea); comuns de dois gêneros (a forma é a mesma, o artigo indica o gênero: o/a estudante, o/a artista, o/a dentista, o/a jornalista); sobrecomuns (um só gênero gramatical, independentemente do sexo: a vítima, a criança, a testemunha, o indivíduo, o cônjuge). "A vítima era um homem." — "vítima" continua feminina.

NÚMERO
Terminação em vogal: +s (casa → casas). Em -r: +es (servidor → servidores). Em -z: +es (juiz → juízes). Em -m: troca por -ns (homem → homens). Em -ão: depende da palavra — cidadão → cidadãos; irmão → irmãos; alemão → alemães; pão → pães; capitão → capitães; questão → questões; eleição → eleições; mão → mãos. Os plurais em -ão são área clássica de pegadinha; não existe regra única.

GRAU
Aumentativo: casa → casarão; livro → livrão; homem → homenzarrão. Diminutivo: casa → casinha; livro → livrinho; papel → papelzinho. Grau não significa necessariamente tamanho: "Ele apresentou uma propostinha." — o diminutivo pode transmitir tamanho pequeno, carinho, ironia, desprezo ou informalidade. "Que problemão!" — o aumentativo pode indicar intensidade, não tamanho físico.$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Adjetivos: classificação, pátrios, locuções, flexão e grau', 30, $$O QUE É ADJETIVO
Palavra que caracteriza, qualifica ou atribui uma propriedade a um substantivo: servidor competente, decisão injusta, documento importante, atendimento rápido, prova difícil. "O servidor competente analisou o documento importante." — "competente" caracteriza servidor; "importante" caracteriza documento.

ADJETIVO E EFEITO DE SENTIDO
A banca explora o valor semântico dos adjetivos. "O servidor apresentou uma resposta." × "...uma resposta adequada." × "...insuficiente." × "...precipitada." — incluir ou substituir o adjetivo altera a avaliação do autor.
Adjetivos avaliativos expressam opinião ou julgamento (excelente, inadequado, absurdo, lamentável, brilhante, decepcionante). Descritivos indicam características mais objetivamente observáveis (azul, grande, quadrado, brasileiro, metálico). A classificação depende do contexto.

CLASSIFICAÇÃO
Simples: um radical (feliz, bonito, triste, alto, claro). Composto: mais de um elemento (socioeconômico, político-administrativo, azul-escuro, luso-brasileiro). Primitivo: não deriva de outra palavra (bom, triste, grande, claro). Derivado: deriva de outra (pedra → pétreo; amor → amoroso; Brasil → brasileiro; chuva → chuvoso; perigo → perigoso).

ADJETIVOS PÁTRIOS
Indicam origem, nacionalidade ou procedência: Brasil — brasileiro; São Paulo — paulista; Ribeirão Preto — ribeirão-pretano; Minas Gerais — mineiro; Rio de Janeiro (estado) — fluminense; cidade do Rio de Janeiro — carioca; Portugal — português; Itália — italiano; França — francês. Pegadinha: carioca é da cidade do Rio de Janeiro; fluminense é do estado.

LOCUÇÃO ADJETIVA
Expressão geralmente formada por preposição + substantivo, com função de adjetivo: amor de mãe — materno; água da chuva — pluvial; problema do coração — cardíaco; período da noite — noturno; produção de leite — láctea; relação entre irmãos — fraterna; comportamento de criança — infantil; carne de boi — bovina; reunião de família — familiar; documento do governo — governamental. "A decisão do juiz foi publicada." × "A decisão judicial foi publicada." — em certas situações a substituição preserva o sentido; em outras, pode alterar a nuance.

POSIÇÃO DO ADJETIVO E MUDANÇA DE SENTIDO
"Um homem pobre" (condição econômica) × "Um pobre homem" (compaixão ou avaliação). "Um funcionário simples" × "Um simples funcionário". Antes do substantivo, o adjetivo costuma assumir sentido subjetivo, afetivo ou avaliativo; depois, sentido mais objetivo ou classificatório. Não é regra absoluta: interprete no contexto.

FLEXÃO
Gênero e número: servidor competente / servidora competente (adjetivos uniformes: competente, inteligente, feliz, eficiente); decisão importante / decisões importantes.
Adjetivos compostos: em regra, o último elemento varia — camisa azul-escura, camisas azul-escuras; acordo político-social, acordos político-sociais. Há exceções; reconheça as formas mais usuais.

GRAU
Comparativo de superioridade: "João é mais inteligente que Pedro." De igualdade: "João é tão inteligente quanto Pedro." De inferioridade: "João é menos inteligente que Pedro."
Superlativo relativo de superioridade: "João é o mais inteligente da turma." De inferioridade: "João é o menos inteligente da turma." Absoluto analítico (outra palavra intensifica): "muito inteligente", "extremamente competente". Absoluto sintético (forma especial): inteligentíssimo, importantíssima, rapidíssimo.
Formas especiais: bom — melhor — ótimo; mau — pior — péssimo; grande — maior — máximo; pequeno — menor — mínimo. "Este procedimento é melhor que o anterior." "O resultado foi ótimo." "O problema é mínimo." Observação: "mais bom" aparece quando se comparam qualidades diferentes — "Ele é mais bom do que inteligente."$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Artigos e numerais', 20, $$ARTIGO
Palavra que acompanha o substantivo, determinando-o ou indeterminando-o. Definidos: o, a, os, as — indicam, em regra, um ser conhecido, determinado ou identificável: "O servidor apresentou a documentação." Indefinidos: um, uma, uns, umas — indicam, em regra, um ser não especificado ou genérico: "Um servidor apresentou uma documentação."
Efeito de sentido: "O servidor chegou." (identificável) × "Um servidor chegou." (alguém ainda não identificado). A banca pode cobrar o efeito da troca de artigo.

ARTIGO E SUBSTANTIVAÇÃO
O artigo pode transformar uma palavra de outra classe em substantivo: "O belo deve ser valorizado." ("belo", normalmente adjetivo, está substantivado). "O amanhã é imprevisível." ("amanhã", normalmente advérbio, usado como substantivo). "O não foi definitivo." ("não" substantivado). Pegadinha: a classe depende do contexto — não classifique a palavra isoladamente, observe sua função.

NUMERAL
Palavra que indica quantidade, ordem, multiplicação ou fração.
Cardinais (quantidade): um, dois, três, dez, cem, mil — "Foram analisados três processos." Ordinais (posição ou ordem): primeiro, segundo, terceiro, décimo, vigésimo — "O candidato ficou em segundo lugar." Multiplicativos: dobro, triplo, quádruplo, quíntuplo — "O valor foi o dobro do anterior." Fracionários: meio, metade, terço, quarto, décimo — "O servidor recebeu metade do valor."

NUMERAL OU ARTIGO INDEFINIDO?
"Tenho um documento." pode indicar quantidade (um documento). "Tenho um documento importante." — conforme o contexto, "um" pode apenas apresentar o substantivo de forma indefinida. Teste: se o sentido de quantidade está enfatizado, tende a ser numeral; se a função é apenas apresentar um ser não determinado, pode ser artigo indefinido.$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Pronomes I: pessoais, eu × mim, o/a/lhe, reflexivos, recíprocos e possessivos', 35, $$IMPORTÂNCIA
A banca explora pronomes em interpretação, coesão, substituição, referência, ambiguidade, concordância, reescrita e colocação pronominal.

O QUE É PRONOME
Palavra que pode substituir um substantivo ou acompanhá-lo, relacionando-o às pessoas do discurso ou indicando posse, localização, quantidade, indefinição, entre outras funções. "Maria entregou o documento. Ela saiu em seguida." ("ela" substitui Maria).
Pessoas do discurso: 1ª — eu / nós; 2ª — tu / vós; 3ª — ele, ela / eles, elas. Atenção a "você": embora se refira à pessoa com quem se fala, exige a 3ª pessoa — "Você estuda.", "Você está preparado." (não "Você estudas").

PRONOMES PESSOAIS
Do caso reto (normalmente sujeito): eu, tu, ele/ela, nós, vós, eles/elas. "Eu analisei o processo." "Ela apresentou o documento."
Oblíquos átonos: me, te, se, o, a, lhe (3ª singular); nos, vos, se, os, as, lhes (plural). "O servidor me chamou." "O servidor nos informou." "O juiz o convocou." "O funcionário lhe entregou o documento."
Oblíquos tônicos (normalmente com preposição): mim, comigo, ti, contigo, si, consigo, nós, conosco, vós, convosco. "O documento foi entregue a mim." "O servidor conversou com ela." "O processo está entre mim e você."

EU OU MIM?
Eu: pronome reto, em regra sujeito. "O documento foi entregue para eu analisar." — "eu" é sujeito do verbo "analisar". Mim: oblíquo tônico, não é sujeito de verbo. "O documento foi entregue para mim." Regra prática: se depois da preposição vier verbo no infinitivo e o pronome for sujeito desse verbo, use "eu": "Para eu fazer o trabalho."; "Antes de eu sair."; "Sem eu perceber." Por outro lado: "Para mim, o trabalho está correto."; "Isso é importante para mim."; "Entre mim e você".

O, A, OS, AS
Normalmente substituem objeto direto. "O servidor analisou o documento." → "O servidor o analisou." "A servidora analisou a petição." → "A servidora a analisou." "O servidor analisou os documentos." → "O servidor os analisou." "A servidora analisou as petições." → "A servidora as analisou."

LHE E LHES
Normalmente substituem objeto indireto. "O servidor entregou o documento ao juiz." → "O servidor lhe entregou o documento." "O funcionário informou a decisão aos interessados." → "O funcionário lhes informou a decisão." Atenção: "lhe" não substitui automaticamente qualquer pessoa — a regência do verbo é fundamental (ex.: "obedecer ao edital" pede "lhe obedeceu", e não "o obedeceu").

REFLEXIVOS E RECÍPROCOS
Reflexivos: a ação recai sobre o próprio sujeito — "Ele se machucou." "Ela se preparou." Recíprocos: ação mútua — "João e Maria se abraçaram." "Os candidatos se cumprimentaram." (um abraçou o outro).

POSSESSIVOS
1ª: meu, minha, meus, minhas; 2ª: teu, tua...; 3ª: seu, sua, seus, suas; 1ª plural: nosso, nossa...; 2ª plural: vosso, vossa... "Meu documento." "Nossa decisão." "Seus processos."
Ambiguidade do "seu": "João informou a Pedro que seu documento estava incompleto." — de quem era o documento, de João ou de Pedro? Redações mais claras: "...que o documento de Pedro estava incompleto." ou "...que o próprio documento estava incompleto." A banca gosta de explorar esse problema de referência.$$
  from d returning id
),
b_t5 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'teoria', 'Pronomes II: demonstrativos, indefinidos, interrogativos, relativos e de tratamento', 35, $$PRONOMES DEMONSTRATIVOS
Indicam posição no espaço, no tempo ou no texto. Formas: este, esta, estes, estas, isto; esse, essa, esses, essas, isso; aquele, aquela, aqueles, aquelas, aquilo.
Referência espacial: este — próximo de quem fala ("Este documento está comigo."); esse — próximo de quem ouve ("Esse documento está com você."); aquele — distante de ambos ("Aquele documento está na outra sala.").
Referência temporal: este — presente ou período atual ("Este ano está sendo difícil."; "Esta semana teremos prova."); esse — passado recente ou já mencionado ("Nesse período, houve mudanças."); aquele — tempo distante ("Naquela época, não havia internet.").
Referência textual: este pode anunciar algo que ainda será mencionado ("O problema é este: falta organização."; "A conclusão é esta: o sistema precisa melhorar."); esse pode retomar algo já mencionado ("A falta de organização prejudica o trabalho. Esse problema precisa ser resolvido.").
Dois elementos: "João e Pedro participaram da reunião. Este apresentou a proposta; aquele, a defesa." — este retoma Pedro (o mais próximo); aquele retoma João (o mais distante).

PRONOMES INDEFINIDOS
Referem-se a seres ou quantidades de modo vago ou impreciso: alguém, ninguém, tudo, nada, algum, nenhum, qualquer, certo, muito, pouco, vários, diversos, tanto, cada, todo. "Alguém deixou o documento." "Ninguém respondeu." "Todos participaram." "Alguns candidatos faltaram."
Algum × nenhum: "Algum candidato apresentou recurso." (existência não especificada) × "Nenhum candidato apresentou recurso." (ausência). "Algum" depois do substantivo pode ter sentido negativo ou enfático: "Não encontrei candidato algum." (= nenhum).
Todo × todo o × todos: "Todo livro é útil." (qualquer/cada livro) × "Todo o livro foi lido." (o livro inteiro) × "Todos os livros foram lidos." (a totalidade do conjunto).

PRONOMES INTERROGATIVOS
Quem, que, qual, quanto — em perguntas diretas ("Quem apresentou o recurso?"; "Qual documento foi enviado?") ou indiretas ("Não sei quem apresentou o recurso."; "Gostaria de saber qual documento foi enviado.").

PRONOMES RELATIVOS
Muito importantes para interpretação, coesão e reescrita: retomam um termo anterior e estabelecem relação entre orações. Principais: que, quem, qual, cujo, onde, quanto.
Que: "O servidor que analisou o processo foi elogiado." ("que" retoma "servidor"). Quem: refere-se a pessoas, geralmente com preposição — "A pessoa a quem entreguei o documento." O qual: pode evitar ambiguidade — "O servidor, o qual analisou o processo, foi elogiado."
Cujo: relação de posse — "O candidato cujo documento foi extraviado apresentou recurso." Concorda com o termo que vem depois: o candidato cujo documento; a candidata cuja documentação; os candidatos cujos documentos; as candidatas cujas documentações. Não se usa artigo depois de "cujo": errado "cujo o documento"; correto "cujo documento".
Onde: indica lugar — "A cidade onde nasci."; "O prédio onde trabalho." Para situações abstratas, prefira "em que", "no qual", "na qual": "A situação em que ocorreu o problema." Evite "A situação onde ocorreu o problema" (o uso coloquial é frequente, mas a prova pode exigir a norma-padrão).

PRONOMES DE TRATAMENTO
Você, senhor, senhora, Vossa Excelência, Vossa Senhoria, Vossa Magnificência. Exigem verbo na 3ª pessoa: "Vossa Excelência decidirá." "Vossa Senhoria receberá o documento." (não "Vossa Excelência decidireis").
Vossa × Sua: Vossa — quando se fala diretamente com a pessoa ("Vossa Excelência deseja alguma informação?"). Sua — quando se fala sobre a pessoa ("Sua Excelência chegou ao tribunal.").$$
  from d returning id
),
b_t6 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'teoria', 'Classe pelo contexto, como a banca cobra e quadro-resumo', 20, $$IDENTIFICAÇÃO DA CLASSE NO CONTEXTO
A mesma palavra pode exercer funções diferentes conforme a frase.
Jovem: "O jovem chegou." (substantivo) × "O servidor jovem chegou." (adjetivo). Brasileiro: "O brasileiro participou da competição." (substantivo) × "O atleta brasileiro participou da competição." (adjetivo). Trabalho: "O trabalho foi concluído." (substantivo) × "Eu trabalho diariamente." (verbo). Melhor: "Esta é a melhor decisão." (adjetivo) × "Ele trabalha melhor." (advérbio). Muito: "Há muitos candidatos." (pronome indefinido, determinando o substantivo) × "Os candidatos estudaram muito." (advérbio, modificando o verbo) × "A prova foi muito difícil." (advérbio, modificando o adjetivo).

COMO A BANCA COBRA ESTE CONTEÚDO
Tipo 1 — classificação: "No trecho, a palavra alguns é classificada como pronome indefinido." Tipo 2 — substituição: "O pronome isso retoma qual informação do texto?" — localize o antecedente. Tipo 3 — efeito de sentido: a troca do artigo indefinido por definido torna a referência mais determinada. Tipo 4 — reescrita: a substituição de "cujo" por "que" preserva a correção? Verifique a relação de posse, a estrutura da frase, a necessidade de preposição e o sentido original. Tipo 5 — referência pronominal: encontre o antecedente, não apenas o substantivo mais próximo.

QUADRO-RESUMO
Substantivo: nomeia (justiça). Adjetivo: caracteriza (justa). Artigo: determina (a justiça). Numeral: quantifica ou ordena (duas decisões). Pronome: substitui ou acompanha (ela, sua, aquele).
Exemplo para memorizar: "Aquelas três servidoras competentes analisaram os processos." — Aquelas: pronome demonstrativo; três: numeral cardinal; servidoras: substantivo; competentes: adjetivo; os: artigo definido; processos: substantivo.

O QUE GUARDAR PARA A PROVA
1) Substantivo e adjetivo: identificar e entender mudanças de sentido. 2) Substantivação: palavra de outra classe passa a exercer função de substantivo. 3) Pronomes: identificar exatamente a palavra ou informação que retomam. 4) Este, esse e aquele: referência espacial, temporal e textual. 5) Cujo: posse, concordância com o termo seguinte e ausência de artigo. 6) Eu e mim: identificar a função sintática. 7) O, a, os, as e lhe, lhes: distinguir objeto direto de indireto. 8) Onde: referência a lugar. 9) Artigos: determinam ou indeterminam. 10) A classe depende do contexto.$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Substantivos e adjetivos', 12,
    $$Resolva sem consultar a teoria. Nas questões 1 e 31, a palavra a ser analisada aparece entre colchetes.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Artigos, numerais e pronomes', 12,
    $$Atenção a eu × mim, o/lhe, cujo e onde.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 9, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Interpretação e aplicação', 12,
    $$Classifique pelo contexto e identifique as retomadas.$$
  from d returning id
),
b_x4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 10, 'Língua Portuguesa', 'exercicios', 'Simulado estilo VUNESP — Questões 31 a 40', 15,
    $$Dez questões misturando as cinco classes. Nas questões 31 e 40, a palavra analisada aparece entre colchetes.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 11, 'Língua Portuguesa', 'revisao', 'Desempenho, plano de estudo, revisão de 24 horas e checklist do Módulo 4', 8, $$COMO INTERPRETAR O RESULTADO (40 QUESTÕES)
36 a 40 acertos: excelente domínio. 32 a 35: muito bom. 28 a 31: bom, mas necessita revisão. 24 a 27: conhecimento intermediário. 18 a 23: precisa reforçar a teoria. 0 a 17: recomendo revisão completa. Busque pelo menos 85% de acerto antes de avançar sem revisão. Os erros entram automaticamente no caderno de erros do app.

PLANO DE ESTUDO EM 4 SESSÕES
Sessão 1 (1h) — substantivos: classificação, gênero, número, grau, coletivos e plurais; questões 1 a 5. Sessão 2 (1h) — adjetivos: classificação, locuções, flexão e grau; questões 6 a 9 e 24 a 25. Sessão 3 (1h30) — artigos, numerais e pronomes: pessoais e possessivos (30 min), demonstrativos e indefinidos (20 min), relativos e tratamento (10 min). Sessão 4 (1h) — exercícios restantes, correção dos erros e quadro-resumo.

REVISÃO DE 24 HORAS — RESPONDA SEM CONSULTAR
1) Diferença entre substantivo concreto e abstrato. 2) O que é substantivo sobrecomum. 3) Diferença entre primitivo e derivado. 4) O que é locução adjetiva. 5) Graus do adjetivo. 6) Artigo definido × indefinido. 7) Os quatro tipos de numeral. 8) Quando usar eu e quando usar mim. 9) Diferença entre o/a e lhe. 10) Diferença entre este, esse e aquele. 11) O que indica o pronome cujo. 12) Quando usar onde. 13) Como identificar um pronome relativo. 14) O que são pronomes indefinidos. 15) Como identificar a substantivação.

CHECKLIST DE DOMÍNIO
Identifico substantivos comuns e próprios, concretos e abstratos, simples, compostos, primitivos e derivados, coletivos, epicenos, comuns de dois gêneros e sobrecomuns; conheço as regras básicas do plural. Identifico adjetivos, pátrios, locuções adjetivas, grau comparativo e superlativo, e a mudança de sentido pela posição. Diferencio artigos e reconheço palavras substantivadas; diferencio os quatro tipos de numeral. Diferencio pronomes retos e oblíquos; sei usar eu/mim, o/a/os/as e lhe/lhes; reconheço possessivos e ambiguidades; compreendo este/esse/aquele; reconheço indefinidos, relativos, interrogativos e de tratamento; sei usar cujo (sem artigo depois) e onde × em que; identifico classes pelo contexto.

PRÓXIMO MÓDULO
Módulo 5 — classes de palavras, parte 2: verbos (classificação, estrutura, conjugação, tempos e modos, regulares, irregulares, defectivos e abundantes, locuções verbais, vozes) e advérbios (locuções adverbiais e valores semânticos), com questões de nível VUNESP.
Marque este bloco como concluído para fechar o Módulo 4.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra entre colchetes é um substantivo abstrato.',
   '{"A":"O servidor apresentou o [relatório].","B":"A [mesa] estava ocupada.","C":"A [honestidade] foi reconhecida.","D":"O [cachorro] latiu.","E":"O [tribunal] publicou a decisão."}'::jsonb,
   'C', '"Honestidade" é uma qualidade: substantivo abstrato. As demais palavras nomeiam seres, objetos ou instituições (concretos).'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa que apresenta um substantivo coletivo.',
   '{"A":"Candidato.","B":"Cardume.","C":"Peixe.","D":"Aquático.","E":"Nadar."}'::jsonb,
   'B', 'Cardume representa um conjunto de peixes: substantivo coletivo.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'A palavra “testemunha”, em “A testemunha compareceu ao fórum”, é classificada como:',
   '{"A":"Substantivo comum de dois gêneros.","B":"Substantivo epiceno.","C":"Substantivo sobrecomum.","D":"Adjetivo uniforme.","E":"Pronome indefinido."}'::jsonb,
   'C', '"Testemunha" tem gênero gramatical feminino, independentemente do sexo da pessoa: sobrecomum.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa em que todas as palavras são substantivos derivados.',
   '{"A":"Pedra, casa e livro.","B":"Pedreiro, livraria e caseiro.","C":"Flor, florista e jardim.","D":"Terra, terrestre e pedra.","E":"Livro, papel e papelaria."}'::jsonb,
   'B', 'Pedreiro (de pedra), livraria (de livro) e caseiro (de casa) são derivados.'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Na frase “O pobre homem perdeu todos os seus documentos”, o adjetivo “pobre” expressa predominantemente:',
   '{"A":"Ausência de riqueza material.","B":"Uma classificação profissional.","C":"Uma avaliação que pode indicar compaixão.","D":"Uma característica exclusivamente física.","E":"Uma relação de nacionalidade."}'::jsonb,
   'C', 'Antes do substantivo, "pobre" tende a ter sentido avaliativo, de pena ou compaixão; "homem pobre" destacaria a condição econômica.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa em que existe um adjetivo pátrio.',
   '{"A":"Documento importante.","B":"Decisão correta.","C":"Servidor paulista.","D":"Processo urgente.","E":"Atendimento rápido."}'::jsonb,
   'C', '"Paulista" indica origem (estado de São Paulo): adjetivo pátrio.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'A expressão “amor de mãe” é uma locução adjetiva que corresponde a:',
   '{"A":"Maternal.","B":"Materno.","C":"Maternação.","D":"Maternalmente.","E":"Maternidade."}'::jsonb,
   'B', '"Amor de mãe" corresponde a "amor materno".'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Em “O funcionário apresentou uma resposta extremamente adequada”, a palavra “extremamente” modifica:',
   '{"A":"O substantivo funcionário.","B":"O verbo apresentou.","C":"O artigo uma.","D":"O adjetivo adequada.","E":"O substantivo resposta."}'::jsonb,
   'D', '"Extremamente" é advérbio de intensidade e intensifica o adjetivo "adequada".'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que o adjetivo está no superlativo absoluto sintético.',
   '{"A":"Muito importante.","B":"Mais importante.","C":"O mais importante.","D":"Importantíssimo.","E":"Tão importante quanto."}'::jsonb,
   'D', '"Importantíssimo" é a forma sintética do superlativo absoluto.'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa em que o artigo definido contribui para determinar um substantivo já identificável no contexto.',
   '{"A":"Um servidor chegou à sala.","B":"O servidor chegou à sala.","C":"Algum servidor chegou à sala.","D":"Qualquer servidor chegou à sala.","E":"Certos servidores chegaram à sala."}'::jsonb,
   'B', 'O artigo definido "o" identifica um servidor determinado ou conhecido no contexto.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Na frase “O amanhã será melhor”, a palavra “amanhã” é:',
   '{"A":"Verbo.","B":"Adjetivo.","C":"Substantivo, por estar substantivada.","D":"Artigo.","E":"Numeral."}'::jsonb,
   'C', 'O artigo "o" substantiva a palavra "amanhã" (normalmente advérbio).'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que o numeral é ordinal.',
   '{"A":"Cinco candidatos.","B":"Metade do documento.","C":"Dobro do valor.","D":"Terceiro colocado.","E":"Cem processos."}'::jsonb,
   'D', '"Terceiro" indica ordem ou posição: numeral ordinal.'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Em “O servidor analisou dois processos”, a palavra “dois” é:',
   '{"A":"Numeral cardinal.","B":"Numeral ordinal.","C":"Pronome pessoal.","D":"Artigo indefinido.","E":"Adjetivo qualificativo."}'::jsonb,
   'A', '"Dois" indica quantidade: numeral cardinal.'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao emprego de “eu” e “mim”.',
   '{"A":"O documento foi entregue para eu.","B":"O documento foi entregue para mim analisar.","C":"O documento foi entregue para eu analisar.","D":"O documento foi entregue entre eu e você.","E":"O documento foi entregue por mim fazer."}'::jsonb,
   'C', '"Eu" é sujeito do verbo "analisar": "para eu analisar". Em D, o correto seria "entre mim e você".'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome pessoal exerce função de sujeito.',
   '{"A":"O servidor chamou-me.","B":"O documento foi entregue a mim.","C":"Eu analisei o documento.","D":"O juiz falou comigo.","E":"O funcionário entregou-lhe a petição."}'::jsonb,
   'C', '"Eu" é pronome reto e exerce função de sujeito. Nas demais, há pronomes oblíquos.'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Em “O juiz lhe entregou a sentença”, o pronome “lhe” substitui:',
   '{"A":"A sentença.","B":"O juiz.","C":"Uma pessoa que recebe a sentença.","D":"Um objeto direto.","E":"Uma ação."}'::jsonb,
   'C', '"Lhe" substitui o objeto indireto: quem recebe a sentença.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome possessivo pode gerar ambiguidade.',
   '{"A":"Meu documento foi extraviado.","B":"Nossa equipe foi convocada.","C":"João informou Pedro de que seu processo estava atrasado.","D":"A sua decisão foi publicada.","E":"O nosso trabalho foi concluído."}'::jsonb,
   'C', 'O "seu" pode se referir ao processo de João ou ao de Pedro.'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Leia: “A demora no atendimento preocupou os usuários. Este problema precisa ser resolvido.” O demonstrativo “este” retoma:',
   '{"A":"Uma informação que será apresentada obrigatoriamente depois.","B":"Um problema já identificado ou próximo no contexto discursivo.","C":"Uma pessoa distante.","D":"Exclusivamente um período passado.","E":"Um substantivo inexistente."}'::jsonb,
   'B', '"Este problema" retoma a demora no atendimento, informação próxima no discurso.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que “cujo” está empregado corretamente.',
   '{"A":"O candidato cujo o documento foi extraviado.","B":"O candidato cuja documento foi extraviado.","C":"O candidato cujo documento foi extraviado.","D":"O candidato que cujo documento foi extraviado.","E":"O candidato de cujo o documento foi extraviado."}'::jsonb,
   'C', '"Cujo" indica posse, concorda com o termo seguinte ("documento") e não admite artigo depois dele.'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Assinale a alternativa em que “onde” está empregado adequadamente.',
   '{"A":"A decisão onde foi publicada.","B":"A situação onde houve conflito.","C":"O prédio onde funciona o tribunal.","D":"A regra onde está prevista a penalidade.","E":"O problema onde ocorreu a discussão."}'::jsonb,
   'C', '"Prédio" é lugar físico; nos demais casos, a referência é abstrata e pediria "em que", "no qual" etc.'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Na frase “Todos os candidatos foram convocados”, a palavra “todos” é:',
   '{"A":"Artigo definido.","B":"Numeral cardinal.","C":"Pronome indefinido.","D":"Adjetivo.","E":"Substantivo."}'::jsonb,
   'C', '"Todos" é pronome indefinido, referindo-se aos candidatos de forma abrangente.'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa em que “muito” funciona como advérbio.',
   '{"A":"Muitos servidores compareceram.","B":"Há muitos processos.","C":"O servidor trabalhou muito.","D":"Muitas pessoas chegaram.","E":"Muitos candidatos estudaram."}'::jsonb,
   'C', 'Em "trabalhou muito", a palavra modifica o verbo: advérbio de intensidade. Nas demais, acompanha substantivos (pronome indefinido).'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Em “A decisão foi extremamente importante”, a palavra “extremamente” é:',
   '{"A":"Substantivo.","B":"Pronome.","C":"Advérbio de intensidade.","D":"Adjetivo.","E":"Artigo."}'::jsonb,
   'C', '"Extremamente" modifica o adjetivo "importante": advérbio de intensidade.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Na frase “O brasileiro precisa valorizar a educação”, a palavra “brasileiro” é:',
   '{"A":"Adjetivo, obrigatoriamente.","B":"Substantivo, pois nomeia um indivíduo.","C":"Artigo.","D":"Pronome pessoal.","E":"Numeral."}'::jsonb,
   'B', '"Brasileiro" nomeia uma pessoa: está substantivado.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Em “O atleta brasileiro venceu a competição”, a palavra “brasileiro” é:',
   '{"A":"Substantivo abstrato.","B":"Pronome indefinido.","C":"Adjetivo pátrio.","D":"Numeral ordinal.","E":"Artigo."}'::jsonb,
   'C', '"Brasileiro" caracteriza o atleta, indicando nacionalidade: adjetivo pátrio.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome demonstrativo estabelece referência espacial.',
   '{"A":"Este ano será produtivo.","B":"Esse assunto foi mencionado.","C":"Aquela cadeira está distante de mim.","D":"Isso foi decidido anteriormente.","E":"Este é o problema."}'::jsonb,
   'C', '"Aquela cadeira está distante" indica localização espacial e distância.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa em que há pronome relativo.',
   '{"A":"Ninguém compareceu.","B":"Aquela pessoa saiu.","C":"O documento que foi enviado está incompleto.","D":"Dois servidores chegaram.","E":"A decisão foi excelente."}'::jsonb,
   'C', '"Que" retoma "documento": pronome relativo.'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Em “A candidata cuja inscrição foi indeferida apresentou recurso”, o pronome “cuja” estabelece relação de:',
   '{"A":"Comparação.","B":"Posse.","C":"Oposição.","D":"Quantidade.","E":"Lugar."}'::jsonb,
   'B', 'A inscrição pertence à candidata: relação de posse.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome de tratamento está acompanhado de verbo corretamente empregado.',
   '{"A":"Vossa Excelência decidis.","B":"Vossa Senhoria recebestes.","C":"Vossa Excelência decidirá.","D":"Vossa Senhoria sois.","E":"Vossa Excelência foste."}'::jsonb,
   'C', 'Pronomes de tratamento exigem verbo na 3ª pessoa.'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Em “João e Pedro participaram da reunião. Este apresentou a proposta; aquele, a defesa”, os demonstrativos retomam:',
   '{"A":"Este = João; aquele = Pedro.","B":"Este = Pedro; aquele = João.","C":"Ambos = João.","D":"Este = a reunião; aquele = a proposta.","E":"Não há referência textual."}'::jsonb,
   'B', 'Este retoma o elemento mais próximo (Pedro); aquele, o mais distante (João).'),

  ((select id from b_x4), 31, 'Língua Portuguesa',
   'Assinale a alternativa em que a palavra “inteligente” foi substantivada.',
   '{"A":"O candidato [inteligente] foi aprovado.","B":"O [inteligente] resolveu a questão.","C":"O candidato resolveu [inteligentemente].","D":"A questão era [inteligente].","E":"O candidato estava [inteligente]."}'::jsonb,
   'B', 'O artigo "o" substantiva o adjetivo "inteligente".'),
  ((select id from b_x4), 32, 'Língua Portuguesa',
   'Em “A simples apresentação do documento não garante a aprovação”, o adjetivo “simples” indica, no contexto:',
   '{"A":"Necessariamente pobreza.","B":"Exclusivamente facilidade.","C":"Uma característica que pode indicar apenas o ato de apresentar, sem outras exigências.","D":"Quantidade numérica.","E":"Origem geográfica."}'::jsonb,
   'C', '"Simples" indica que apenas a apresentação do documento, isoladamente, não é suficiente. O sentido depende do contexto.'),
  ((select id from b_x4), 33, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome oblíquo substitui corretamente o objeto direto.',
   '{"A":"O funcionário entregou o documento ao juiz. → O funcionário lhe entregou.","B":"O servidor analisou o processo. → O servidor o analisou.","C":"O juiz conversou com a testemunha. → O juiz a conversou.","D":"O candidato obedeceu ao edital. → O candidato o obedeceu.","E":"O servidor necessita do documento. → O servidor o necessita."}'::jsonb,
   'B', '"O" substitui "o processo", objeto direto de "analisar". Em A, "lhe" substitui objeto indireto; em C, D e E os verbos pedem preposição (conversar com, obedecer a, necessitar de).'),
  ((select id from b_x4), 34, 'Língua Portuguesa',
   'Assinale a alternativa em que o artigo indefinido produz efeito de apresentação de um elemento não previamente identificado.',
   '{"A":"O servidor responsável foi chamado.","B":"A testemunha apresentou-se.","C":"Um servidor foi chamado para atender ao público.","D":"Os documentos foram entregues.","E":"As decisões foram publicadas."}'::jsonb,
   'C', '"Um servidor" apresenta um servidor ainda não especificado.'),
  ((select id from b_x4), 35, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à classificação dos pronomes.',
   '{"A":"“Ninguém” é pronome pessoal.","B":"“Meu” é pronome possessivo.","C":"“Quem” é artigo definido.","D":"“Aquele” é numeral cardinal.","E":"“Cujo” é pronome pessoal."}'::jsonb,
   'B', '"Meu" indica posse ou relação: pronome possessivo. "Ninguém" é indefinido; "quem" é relativo/interrogativo; "aquele" é demonstrativo; "cujo" é relativo.'),
  ((select id from b_x4), 36, 'Língua Portuguesa',
   'Na frase “Aqueles dois documentos foram encaminhados ao setor competente”, temos, respectivamente:',
   '{"A":"Artigo, numeral, substantivo e verbo.","B":"Pronome demonstrativo, numeral, substantivo e verbo.","C":"Adjetivo, pronome, artigo e substantivo.","D":"Numeral ordinal, substantivo e adjetivo.","E":"Pronome pessoal, substantivo e advérbio."}'::jsonb,
   'B', '"Aqueles" é demonstrativo; "dois", numeral cardinal; "documentos", substantivo; "foram encaminhados", locução verbal.'),
  ((select id from b_x4), 37, 'Língua Portuguesa',
   'Leia: “A falta de organização prejudicou o atendimento. Esse problema precisa ser solucionado.” Assinale a alternativa em que a substituição do demonstrativo mantém a referência textual adequada.',
   '{"A":"A falta de organização prejudicou o atendimento. Este problema precisa ser solucionado, sem qualquer possibilidade de alteração de sentido.","B":"A falta de organização prejudicou o atendimento. Aquele problema precisa ser solucionado, necessariamente indicando distância física.","C":"A falta de organização prejudicou o atendimento. Tal problema precisa ser solucionado.","D":"A falta de organização prejudicou o atendimento. Quem problema precisa ser solucionado.","E":"A falta de organização prejudicou o atendimento. Cujo problema precisa ser solucionado."}'::jsonb,
   'C', '"Tal problema" retoma adequadamente a informação anterior e mantém a coesão. "Quem" e "cujo" não funcionam nessa posição; A e B acrescentam afirmações absolutas ou indevidas.'),
  ((select id from b_x4), 38, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome “se” apresenta valor reflexivo.',
   '{"A":"Vendem-se imóveis.","B":"Precisa-se de servidores.","C":"O candidato se preparou para a prova.","D":"Trata-se de um processo.","E":"Vive-se bem naquela cidade."}'::jsonb,
   'C', 'O sujeito pratica a ação sobre si mesmo: valor reflexivo. A é apassivadora; B, D e E indicam sujeito indeterminado.'),
  ((select id from b_x4), 39, 'Língua Portuguesa',
   'Assinale a alternativa em que o substantivo é concreto.',
   '{"A":"Honestidade.","B":"Tristeza.","C":"Justiça.","D":"Fantasma.","E":"Coragem."}'::jsonb,
   'D', '"Fantasma" é substantivo concreto, mesmo sendo um ser imaginário. As demais são abstratas.'),
  ((select id from b_x4), 40, 'Língua Portuguesa',
   'Assinale a alternativa em que a classificação da palavra entre colchetes está correta.',
   '{"A":"“O [trabalho] foi concluído.” — verbo.","B":"“Eu [trabalho] diariamente.” — substantivo.","C":"“O candidato [jovem] foi aprovado.” — substantivo.","D":"“O [jovem] foi aprovado.” — substantivo.","E":"“Ele trabalha [melhor].” — adjetivo."}'::jsonb,
   'D', 'Em "O jovem foi aprovado", "jovem" está substantivado, núcleo do sujeito. Nas demais: "trabalho" (1ª) é substantivo; "trabalho" (2ª) é verbo; "jovem" (C) é adjetivo; "melhor" (E) é advérbio.')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
