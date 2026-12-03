-- TJSP — Bloco I (Língua Portuguesa) — Módulo 8: colocação pronominal (próclise, ênclise e mesóclise).
-- Integra o texto do módulo + as regras dos 8 resumos enviados em imagem (conferidos um a um; regras reescritas, sem copiar o material original).
-- Pré-requisito: db/migracao_trilhas.sql já executado. Trilha 'tjsp', week = 101 (Bloco I), day_number = 8 (Módulo 8).
delete from days where track = 'tjsp' and week = 101 and day_number = 8;

with d as (
  insert into days (track, week, day_number, title)
  values ('tjsp', 101, 8, 'Colocação pronominal: próclise, ênclise, mesóclise, locuções verbais e casos facultativos')
  returning id
),
b_t1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 1, 'Língua Portuguesa', 'teoria', 'Fundamentos e próclise: palavras atrativas', 40, $$POR QUE ESTE MÓDULO IMPORTA
A banca costuma cobrar colocação pronominal em frases que exigem identificar a alternativa correta segundo a norma-padrão, especialmente em textos formais, reescrita de frases e correção gramatical. Em textos jurídicos e administrativos, a clareza da colocação evita ambiguidade e reflete o rigor da linguagem.

O QUE É COLOCAÇÃO PRONOMINAL
Posição que o pronome oblíquo átono ocupa em relação ao verbo. Pronomes: me ("Ele me chamou."), te ("Ela te avisou."), se ("O candidato se preparou."), nos, vos, o, a, os, as ("Encontrou-o."; "Chamou-a."), lhe, lhes ("Entregou-lhe o documento."; "Entregou-lhes os documentos.").
Três posições: próclise (antes do verbo: "Não me avisaram sobre a alteração."), ênclise (depois do verbo: "Avisaram-me sobre a alteração.") e mesóclise (no meio do verbo: "Avisar-me-ão sobre a alteração.", com futuro do presente ou do pretérito, sem palavra atrativa).

PRÓCLISE E PALAVRAS ATRATIVAS
Há palavras que "atraem" o pronome para antes do verbo. Regra de ouro: havendo palavra atrativa, use próclise; nunca mesóclise nem ênclise ao verbo atraído.
Palavras negativas (não, nunca, jamais, ninguém, nada, nenhum, nem, tampouco): "Não me informaram sobre o resultado." "Nunca se esqueça de seus compromissos." "Ninguém lhe explicou o procedimento." "Nada nos impede de continuar." "Jamais o encontraram." Pegadinha: "Não informaram-me" é inadequado; o correto é "Não me informaram".
Pronomes relativos (que, quem, cujo, onde, o qual, a qual, os quais, as quais): "O servidor que se apresentou foi aprovado." "A candidata a quem me referi foi convocada." "O documento que lhe entregaram estava incompleto." "A cidade onde se realizou a prova foi escolhida pela banca." A palavra "que" é uma das maiores pistas de próclise (como relativo ou como conjunção).
Conjunções subordinativas (quando, embora, porque, caso, se, conforme, enquanto, como, que, para que, visto que, de modo que, apesar de que, à medida que, desde que): "Quando me avisaram, já era tarde." "Embora se esforçasse, não conseguiu aprovação." "Se lhe entregarem o documento, confira os dados." "Porque se atrasou, perdeu a inscrição." "Enquanto nos preparávamos, o edital foi publicado." Pegadinha: "Embora esforçasse-se" → "Embora se esforçasse".
Pronomes indefinidos (alguém, ninguém, todos, tudo, nada, algo, qualquer, algum, muitos, poucos, quem, quanto): "Alguém me chamou." "Todos se apresentaram." "Muitos lhe agradeceram." "Poucos o conheciam." "Tudo se resolveu."
Pronomes demonstrativos (isso, isto, aquilo): "Isso me preocupa." "Aquilo lhe causou surpresa." "Isto se resolve facilmente."
Advérbios e locuções adverbiais (aqui, ali, sempre, já, talvez, hoje, ainda, também, somente, assim, provavelmente, certamente): "Aqui se trabalha muito." "Sempre me lembro daquele dia." "Talvez lhe enviem o documento." "Hoje se realizará a prova." "Certamente o convocarão." Atenção à pausa: "Aqui se trabalha muito." (sem pausa: próclise) × "Aqui, trabalha-se muito." (com vírgula, a pausa afasta a atração e pode ocorrer ênclise). Nos demais casos, memorize o padrão mais seguro: advérbio sem pausa, próclise.
Frases interrogativas (quem, quando, como, por que, qual): "Quem lhe entregou o documento?" "Quando me chamarão?" "Como se resolveu o problema?" "Por que o convocaram?"
Frases exclamativas e optativas (que exprimem desejo): "Quanto me surpreendeu aquela notícia!" "Como se comportou bem!" "Deus o proteja!" "Que tudo se resolva!" "Bons ventos o acompanhem!" "Oxalá me deem boas notícias."
Outras palavras que costumam atrair: "só" com sentido de "apenas" ("Só me disseram isso."); conjunções alternativas ("Ou me explica ou não falo mais."); e expressões como "em nenhum momento se manifestou", "de maneira alguma me recusarei", "cada vez mais se exige preparação", "pouco se sabe sobre o caso", "tanto se falou sobre o assunto", "apenas se iniciou o procedimento".$$
  from d returning id
),
b_t2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 2, 'Língua Portuguesa', 'teoria', 'Ênclise, imperativo e mesóclise', 30, $$ÊNCLISE — PRONOME DEPOIS DO VERBO
"Entregaram-lhe o documento." "Apresentou-se ao concurso." "Informaram-nos sobre a decisão." "Encontraram-na na sala." Muito importante na norma-padrão, sobretudo em frases iniciadas por verbo.

QUANDO USAR A ÊNCLISE
1) Verbo no início da oração (após pausa ou pontuação), sem palavra atrativa: "Informaram-me sobre a reunião." "Entregaram-lhe os documentos." "Apresentou-se ao gerente." "Levante-se agora." Na norma-padrão tradicional, não se inicia oração com pronome oblíquo átono: errado "Me informaram sobre a decisão", "Se apresentou ao juiz", "Lhe entregaram o documento"; correto "Informaram-me...", "Apresentou-se...", "Entregaram-lhe...". Na fala, "Me disseram" é comum, mas a prova que pede a norma tradicional pode considerar a forma inadequada.
2) Imperativo afirmativo: "Apresente-se imediatamente." "Entregue-me os documentos." "Informe-nos sobre a situação." "Faça-o corretamente." "Digam-lhe a verdade." Pegadinha: imperativo negativo exige próclise por causa do "não": "Não me entregue o documento." "Não se apresente."
3) Gerúndio em oração reduzida, no início da oração: "Segurando-lhe os braços, o policial impediu a briga." "Saiu, despedindo-se dos colegas."
4) Infinitivo impessoal precedido da preposição "a", com os pronomes o, a, os, as (que viram -lo, -la, -los, -las): "Prontos a enfrentá-los." "Continua a ajudá-lo." (certo) × "Continua a o ajudar." (errado). Com essa construção, só se usa a ênclise.
5) Infinitivo em geral: ver bloco de locuções verbais.
Proibição: não se usa ênclise ao verbo atraído por palavra atrativa. Errado: "Quando levantou-se"; correto: "Quando se levantou."

MESÓCLISE — PRONOME NO MEIO DO VERBO
Usada com verbo no futuro do presente ou no futuro do pretérito, quando não há palavra atrativa. Futuro do presente: "Entregar-lhe-ei o documento." "Informar-te-emos sobre a decisão." "Realizar-se-á a audiência." "Convocar-nos-ão para a reunião." "Afastar-se-á de mim quando souber a verdade." "Orgulhar-me-ei dos meus alunos." Futuro do pretérito: "Entregar-lhe-ia o documento." "Informar-te-ia sobre o resultado." "Realizar-se-ia a reunião." "Convocar-nos-iam para a audiência." "Orgulhar-me-ia dos meus alunos." É formal e literária; na fala e na escrita do dia a dia, preferimos a próclise.
Quando NÃO usar mesóclise: havendo palavra atrativa, próclise. Sem atrativa: "Informar-lhe-ei o resultado." Com atrativa: "Não lhe informarei o resultado." (errado: "Não informar-lhe-ei"). "Comunicar-se-ia a decisão." × "Nunca se comunicaria a decisão." (errado: "Nunca comunicar-se-ia"). Também é inadequado, na norma tradicional, a ênclise ao futuro sem mesóclise ("Entregarei-lhe o documento") e iniciar a frase com o pronome ("Lhe entregarei"). Regra de ouro: futuro sem palavra atrativa = mesóclise; futuro com palavra atrativa = próclise.$$
  from d returning id
),
b_t3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 3, 'Língua Portuguesa', 'teoria', 'Locuções verbais, infinitivo, gerúndio, particípio e casos facultativos', 35, $$LOCUÇÕES VERBAIS
Estrutura de dois ou mais verbos que funcionam como unidade (deve fazer, está estudando, pode entregar, havia informado, será convocado, tinha preparado). A colocação do pronome gera muitas dúvidas; observe sempre a palavra atrativa e o tipo de forma nominal.
Auxiliar + infinitivo: o pronome pode ficar depois do infinitivo, antes do infinitivo ou junto ao auxiliar. Sem atrativa: "O candidato deve preparar-se." / "O candidato deve se preparar." / "O candidato se deve preparar." Com atrativa antes do auxiliar: "O candidato não se deve preparar." / "O candidato não deve se preparar." / "O candidato não deve preparar-se." — o que não se admite é ênclise ao auxiliar depois da palavra atrativa ("não deve-se preparar").
Auxiliar + gerúndio: "Está preparando-se para a prova." / "Está se preparando para a prova." Com atrativa: "Não está se preparando corretamente." "Nunca esteve se preparando adequadamente."
Auxiliar + particípio: o pronome nunca vai depois do particípio. Errado: "Tinha preparado-se"; "Havia informado-lhe". Certo: "Havia se preparado." "Havia-se preparado." "Não se havia preparado." "Já lhe tinham informado o resultado." "Tinham-lhe informado o resultado." (sem atrativa, a ênclise ao auxiliar é admitida; com atrativa, próclise: "Já lhe tinham...").

INFINITIVO: REGRA ESPECIAL
Com verbo no infinitivo, mesmo havendo palavra atrativa, o pronome pode ficar depois do verbo (ênclise) ou antes (próclise): "Jamais hei de arrepender-me do que fiz." "Não quis magoar-te." / "Não quis te magoar." "Minha intenção era não incomodá-lo." / "...não o incomodar." "Calei-me para não contrariá-lo." / "...para não o contrariar." "Não posso esclarecer-lhe o ocorrido." / "Para não se atrasar, o candidato saiu cedo." / "Para não atrasar-se...". Cuidado: quando o pronome for o, a, os, as junto ao infinitivo, vira -lo, -la, -los, -las (incomodá-lo, e não "incomodar-o").
Ênclise com infinitivo sem atrativa: "É necessário apresentar-se." "Precisamos informar-lhe a decisão." "É importante comunicar-nos o resultado." Também: "É importante se informar." "Não é possível esquecer-se do prazo." / "Não é possível se esquecer do prazo."

EM + GERÚNDIO
A construção "em + gerúndio" exige próclise: "Em se tratando de concurso, a preparação é fundamental." "Em se considerando os resultados, houve melhora." Errado: "Em tratando-se de concurso".

CASOS FACULTATIVOS (PRÓCLISE OU ÊNCLISE)
Quando não há palavra atrativa, a colocação é facultativa em estruturas como: sujeito com núcleo substantivo ("O cachorro se assustou." / "O cachorro assustou-se." / "O cachorro se assustará." / "O cachorro assustar-se-á."); pronome pessoal como sujeito ("Ele se assustou." / "Ele assustou-se."); oração coordenada com conjunção aditiva ("O cachorro ouviu um barulho e se assustou." / "...e assustou-se."); verbo no infinitivo ("Virá ao curso para lhe entregar o material." / "...para entregar-lhe o material." / "Virá aqui para não te encontrar." / "...para não encontrar-te."). Atenção: no futuro, a ênclise "assustará-se" não é admitida; ou próclise ("se assustará") ou mesóclise ("assustar-se-á"). Não trate todas as conjunções coordenativas como atrativas: "e", "mas" não atraem obrigatoriamente.

DEMAIS OBSERVAÇÕES
Demonstrativos e advérbios: a próclise é o padrão mais seguro em prova, mas a ênclise é admitida quando há pausa (vírgula) que separa o advérbio do verbo. Texto jurídico: a colocação deve evitar ambiguidade ("O juiz lhe comunicou a decisão" — quem recebe a comunicação?).$$
  from d returning id
),
b_t4 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 4, 'Língua Portuguesa', 'teoria', 'Como a banca cobra, resumo e pegadinhas', 15, $$COMO A BANCA COBRA
Tipo 1 — identificar a frase correta (alternativas com ênclise após "não", pronome no início da oração etc.). Tipo 2 — reescrita: verifique colocação e preservação do sentido. Tipo 3 — futuro do presente: "Convocarão o candidato." → "Convocar-se-á o candidato." ou "O candidato será convocado." Tipo 4 — palavra atrativa: "Nunca ___ esqueceremos." → "Nunca nos esqueceremos." Tipo 5 — locução verbal: analise o auxiliar, a forma nominal e a palavra atrativa.

RESUMO
Próclise (antes): negativas (não, nunca, jamais, ninguém, nada), relativos (que, quem, onde, o qual), subordinativas (quando, embora, porque, se, caso), indefinidos (alguém, todos, muitos), demonstrativos (isso, aquilo, isto), advérbios (aqui, sempre, talvez, hoje), interrogativas (quem, quando, como, por que), exclamativas e optativas. Exemplo: "Nunca me disseram a verdade."
Ênclise (depois): início da oração, imperativo afirmativo, gerúndio reduzido no início, "a" + infinitivo + o/a/os/as. Exemplos: "Entregaram-me." "Apresente-se." "Diga-lhe."
Mesóclise (no meio): futuro do presente e do pretérito, sem palavra atrativa. Exemplos: "Entregar-lhe-ei." "Informar-se-ia." Se houver palavra atrativa, próclise: "Não lhe entregarei."

AS 10 PEGADINHAS PARA MEMORIZAR
1) "Não disseram-me" → "Não me disseram." 2) "O candidato que apresentou-se" → "que se apresentou." 3) "Embora esforçasse-se" → "Embora se esforçasse." 4) "Me entregaram o documento" → "Entregaram-me o documento." 5) "Se apresente" → "Apresente-se." 6) "Apresente-se não" → "Não se apresente." 7) "Entregarei-lhe" (futuro sem atrativa, norma de prova) → "Entregar-lhe-ei." 8) "Nunca entregar-lhe-ei" → "Nunca lhe entregarei." 9) "Havia preparado-se" → "Havia se preparado" ou "Havia-se preparado." 10) "Em tratando-se do assunto" → "Em se tratando do assunto."

MAPA DE DECISÃO
Antes de tudo, há palavra atrativa? Se sim: próclise (com infinitivo, ênclise também é aceita). Se não: o verbo está no início da oração ou no imperativo afirmativo? Ênclise. Está no futuro do presente ou do pretérito? Mesóclise (ou próclise, se houver atrativa).$$
  from d returning id
),
b_x1 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 5, 'Língua Portuguesa', 'exercicios', 'Questões 1 a 10 — Nível básico', 10, $$Resolva sem consultar o resumo.$$
  from d returning id
),
b_x2 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 6, 'Língua Portuguesa', 'exercicios', 'Questões 11 a 20 — Nível intermediário e avançado', 12, $$Locuções verbais, particípio, advérbios e desafio final.$$
  from d returning id
),
b_x3 as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 7, 'Língua Portuguesa', 'exercicios', 'Questões 21 a 30 — Complementares (a partir dos seus resumos em imagem)', 12, $$Dez questões extras sobre pontos dos resumos que o texto base treinava pouco: gerúndio reduzido, "a" + infinitivo + o/a, ênclise com infinitivo, casos facultativos, futuro do pretérito, mesóclise sem atrativa, pausa após advérbio e particípio.$$
  from d returning id
),
b_fecha as (
  insert into blocks (day_id, order_index, subject, kind, title, minutes, content)
  select id, 8, 'Língua Portuguesa', 'revisao', 'Ajustes no material, plano de estudo, perguntas de revisão e próximo módulo', 8, $$AJUSTES FEITOS NO MATERIAL ORIGINAL
Questão 12: a alternativa B foi reescrita, porque "Talvez o convocarão" estava correta quanto à próclise e só a D deveria ficar correta (talvez + subjuntivo, "o convoquem"). Questão 13: a original tinha duas corretas (A e C); foi reescrita como "assinale a INCORRETA", com resposta única. Questão 15: a original (advérbio "aqui" sem pausa, com "trabalha-se" também admissível) foi substituída por uma questão de frase optativa ("Oxalá me deem boas notícias"). Texto: "Deus lhe proteja" virou "Deus o proteja" (proteger é transitivo direto) e "Encontraram-na sala" virou "na sala". Seção de infinitivo: a regra foi esclarecida — com infinitivo, a ênclise é admitida mesmo com palavra atrativa. Os erros entram automaticamente no caderno de erros do app.

PLANO DE ESTUDO (cerca de 3 horas)
40 min — próclise e palavras atrativas; 30 min — ênclise e imperativo; 25 min — mesóclise; 25 min — locuções verbais; 40 min — questões 1 a 20; 20 min — corrigir e anotar erros. Revisão espaçada: amanhã, revisar as palavras atrativas por 15 minutos; em 7 dias, refazer as erradas; em 30 dias, revisão geral de colocação pronominal.

O QUE VOCÊ DEVE SABER SEM CONSULTAR
O que é próclise, ênclise e mesóclise; quais são as principais palavras atrativas; qual colocação o "não" exige; se o relativo "que" atrai; como fica o pronome no imperativo afirmativo e no negativo; quando usar mesóclise; o que fazer com verbo no futuro e palavra atrativa; como posicionar o pronome em locuções verbais; se o pronome pode vir depois do particípio; como funciona "em + gerúndio"; se pode iniciar oração formal com me, te ou se; a diferença entre "Não lhe entregarei" e "Entregar-lhe-ei".

PRÓXIMO MÓDULO
Módulo 9 — pontuação (vírgula, ponto e vírgula, dois-pontos, travessão, parênteses, aspas, reticências e efeitos de sentido). Marque este bloco como concluído para fechar o Módulo 8.$$
  from d returning id
)
insert into questions (block_id, order_index, subject, statement, options, correct_option, explanation)
select * from (values
  ((select id from b_x1), 1, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está de acordo com a norma-padrão.',
   '{"A":"Nunca disseram-me a verdade.","B":"Não entregaram-lhe o documento.","C":"O candidato apresentou-se à comissão.","D":"Me informaram sobre o resultado.","E":"Jamais esquecer-se-á daquele episódio."}'::jsonb,
   'C', 'O verbo inicia a oração sem palavra atrativa: ênclise. "Nunca", "não" e "jamais" exigem próclise; D inicia a oração com pronome átono.'),
  ((select id from b_x1), 2, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação do pronome.',
   '{"A":"Quando avisaram-me, já havia saído.","B":"Quando me avisaram, já havia saído.","C":"Quando avisaram me, já havia saído.","D":"Quando avisar-me, já terei saído.","E":"Quando avisaram, me já havia saído."}'::jsonb,
   'B', 'A conjunção subordinativa temporal "quando" atrai o pronome: próclise.'),
  ((select id from b_x1), 3, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome está corretamente colocado.',
   '{"A":"Ninguém apresentou-se para a vaga.","B":"Ninguém se apresentou para a vaga.","C":"Ninguém apresentou se para a vaga.","D":"Se ninguém apresentou para a vaga.","E":"Ninguém se apresentou-se para a vaga."}'::jsonb,
   'B', '"Ninguém" é pronome indefinido (e negativo) e atrai o pronome.'),
  ((select id from b_x1), 4, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"O servidor que apresentou-se foi elogiado.","B":"O servidor que se apresentou foi elogiado.","C":"O servidor que se apresentou-se foi elogiado.","D":"O servidor que apresentou se foi elogiado.","E":"O servidor se que apresentou foi elogiado."}'::jsonb,
   'B', 'O relativo "que" atrai o pronome: "que se apresentou".'),
  ((select id from b_x1), 5, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está adequada.',
   '{"A":"Não arrependeu-se da decisão.","B":"Nunca arrependeu-se da decisão.","C":"Não se arrependeu da decisão.","D":"Se arrependeu não da decisão.","E":"Não arrependeu se da decisão."}'::jsonb,
   'C', 'A palavra negativa "não" exige próclise.'),
  ((select id from b_x1), 6, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto à colocação pronominal.',
   '{"A":"Entregarei-lhe o documento amanhã.","B":"Lhe entregarei o documento amanhã.","C":"Entregar-lhe-ei o documento amanhã.","D":"Entregarei o documento-lhe amanhã.","E":"Entregarei-lhe-ei o documento amanhã."}'::jsonb,
   'C', 'Futuro do presente sem palavra atrativa: mesóclise. A ênclise ao futuro (A) e iniciar a frase com "lhe" (B) são inadequadas na norma tradicional.'),
  ((select id from b_x1), 7, 'Língua Portuguesa',
   'Assinale a alternativa em que o emprego da mesóclise está correto.',
   '{"A":"Não informar-lhe-ei o resultado.","B":"Nunca comunicar-se-á a decisão.","C":"Comunicar-se-á a decisão amanhã.","D":"Talvez convocarão-se os candidatos.","E":"Se realizará a audiência amanhã."}'::jsonb,
   'C', 'Futuro sem palavra atrativa: mesóclise. Em A, B e D há palavra atrativa (não, nunca, talvez); em E, a frase começa com pronome.'),
  ((select id from b_x1), 8, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Apresente-se imediatamente.","B":"Se apresente imediatamente.","C":"Apresente imediatamente-se.","D":"Apresenta-se imediatamente, no sentido de ordem.","E":"Apresente se imediatamente."}'::jsonb,
   'A', 'O imperativo afirmativo pede ênclise.'),
  ((select id from b_x1), 9, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta.',
   '{"A":"Não me disseram nada.","B":"Não disseram-me nada.","C":"Nada disseram-me.","D":"Não disseram nada-me.","E":"Me não disseram nada."}'::jsonb,
   'A', '"Não" atrai o pronome: "não me disseram".'),
  ((select id from b_x1), 10, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Embora esforçasse-se, não foi aprovado.","B":"Embora se esforçasse, não foi aprovado.","C":"Embora se esforçou-se, não foi aprovado.","D":"Embora esforçou-se, não foi aprovado.","E":"Embora esforçasse se, não foi aprovado."}'::jsonb,
   'B', 'A conjunção subordinativa concessiva "embora" atrai o pronome.'),

  ((select id from b_x2), 11, 'Língua Portuguesa',
   'Assinale a alternativa correta de acordo com a norma-padrão.',
   '{"A":"Em tratando-se de concurso, a preparação é fundamental.","B":"Em se tratando de concurso, a preparação é fundamental.","C":"Em tratando se de concurso, a preparação é fundamental.","D":"Em se tratando-se de concurso, a preparação é fundamental.","E":"Tratando-se em de concurso, a preparação é fundamental."}'::jsonb,
   'B', 'A construção "em + gerúndio" exige próclise: "em se tratando de".'),
  ((select id from b_x2), 12, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta.',
   '{"A":"Talvez convocarão-no para a próxima etapa.","B":"Talvez convocarão-o para a próxima etapa.","C":"Talvez convocá-lo-ão para a próxima etapa.","D":"Talvez o convoquem para a próxima etapa.","E":"Talvez convocarão o-no para a próxima etapa."}'::jsonb,
   'D', '"Talvez" atrai o pronome (próclise) e favorece o subjuntivo: "o convoquem". Em A, B e C há ênclise ou mesóclise após palavra atrativa. (Alternativa B reescrita em relação ao material original.)'),
  ((select id from b_x2), 13, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal NÃO está de acordo com a norma-padrão.',
   '{"A":"O candidato não deve preparar-se.","B":"O candidato não deve-se preparar.","C":"O candidato não se deve preparar.","D":"O candidato não deve se preparar.","E":"O candidato deve preparar-se."}'::jsonb,
   'B', 'Com "não", a ênclise ao auxiliar ("deve-se") é inadequada. Admitem-se: próclise ao auxiliar (C), pronome antes do infinitivo (D) ou ênclise ao infinitivo (A, E). (Questão reescrita: o original tinha duas corretas.)'),
  ((select id from b_x2), 14, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Já tinham informado-lhe a decisão.","B":"Já lhe tinham informado a decisão.","C":"Já tinham-lhe informado a decisão.","D":"Já tinham informado lhe a decisão.","E":"Já tinham lhe informado-lhe a decisão."}'::jsonb,
   'B', 'O advérbio "já" atrai o pronome para antes do auxiliar. O pronome nunca vem depois do particípio (A, E); com atrativa, não há ênclise ao auxiliar (C).'),
  ((select id from b_x2), 15, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta.',
   '{"A":"Oxalá deem-me boas notícias.","B":"Oxalá me deem boas notícias.","C":"Oxalá deem boas notícias-me.","D":"Me oxalá deem boas notícias.","E":"Oxalá deem me boas notícias."}'::jsonb,
   'B', 'Frases optativas (que exprimem desejo) pedem próclise: "Oxalá me deem boas notícias". (Questão substituída: a original sobre "aqui" admitia duas colocações.)'),
  ((select id from b_x2), 16, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta.',
   '{"A":"Quem apresentou-lhe a proposta?","B":"Quem lhe apresentou a proposta?","C":"Quem apresentou a proposta-lhe?","D":"Quem lhe apresentou-lhe a proposta?","E":"Quem apresentou-se-lhe a proposta?"}'::jsonb,
   'B', 'O pronome interrogativo "quem" atrai o pronome: próclise.'),
  ((select id from b_x2), 17, 'Língua Portuguesa',
   'Assinale a alternativa correta segundo a norma-padrão.',
   '{"A":"O candidato tinha preparado-se cuidadosamente.","B":"O candidato tinha se preparado cuidadosamente.","C":"O candidato tinha-se preparado cuidadosamente.","D":"As alternativas B e C estão corretas.","E":"Todas estão corretas."}'::jsonb,
   'D', 'Com auxiliar + particípio, o pronome fica junto ao auxiliar (B) ou ligado a ele por hífen (C); nunca depois do particípio (A).'),
  ((select id from b_x2), 18, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Não realizar-se-á a audiência.","B":"Não se realizará a audiência.","C":"Não realizar-se-á-se a audiência.","D":"Realizará-se não a audiência.","E":"Não realizará se a audiência."}'::jsonb,
   'B', 'Futuro com palavra atrativa ("não"): próclise, nunca mesóclise.'),
  ((select id from b_x2), 19, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está adequada.',
   '{"A":"Os documentos que entregaram-me estavam incompletos.","B":"Os documentos que me entregaram estavam incompletos.","C":"Os documentos que entregaram me estavam incompletos.","D":"Os documentos que entregaram-me estavam incompletos, conforme registrado.","E":"Os documentos que se entregaram-me estavam incompletos."}'::jsonb,
   'B', 'O relativo "que" atrai o pronome: "que me entregaram".'),
  ((select id from b_x2), 20, 'Língua Portuguesa',
   'Desafio VUNESP: assinale a alternativa em que todas as frases estão de acordo com a norma-padrão.',
   '{"A":"Nunca disseram-me a verdade; apresentar-se-á amanhã; não entregarei-lhe o documento.","B":"Nunca me disseram a verdade; apresentar-se-á amanhã; não lhe entregarei o documento.","C":"Nunca me disseram a verdade; se apresentará amanhã; não lhe entregarei o documento.","D":"Nunca disseram-me a verdade; apresentar-se-á amanhã; lhe não entregarei o documento.","E":"Nunca me disseram a verdade; apresentar-se-á amanhã; não entregarei-lhe o documento."}'::jsonb,
   'B', '"Nunca me disseram" (atrativa → próclise); "apresentar-se-á" (futuro sem atrativa → mesóclise); "não lhe entregarei" (atrativa → próclise). Em C, a oração começa com "se".'),

  ((select id from b_x3), 21, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome está corretamente colocado em oração reduzida de gerúndio no início da frase.',
   '{"A":"Lhe segurando os braços, o policial impediu a briga.","B":"Segurando-lhe os braços, o policial impediu a briga.","C":"Segurando lhe os braços, o policial impediu a briga.","D":"Se segurando-lhe os braços, o policial impediu a briga.","E":"Segurando os braços-lhe, o policial impediu a briga."}'::jsonb,
   'B', 'Gerúndio em oração reduzida no início da frase pede ênclise: "Segurando-lhe os braços".'),
  ((select id from b_x3), 22, 'Língua Portuguesa',
   'Assinale a alternativa correta quanto ao pronome com a preposição “a” + infinitivo.',
   '{"A":"Continua a o ajudar.","B":"Continua a ajudá-lo.","C":"Continua a ajudar-o.","D":"Continua a lo ajudar.","E":"Continua a ajudar o-lo."}'::jsonb,
   'B', 'Com "a" + infinitivo + o/a/os/as, só se usa a ênclise, e o pronome assume a forma -lo/-la/-los/-las: "ajudá-lo".'),
  ((select id from b_x3), 23, 'Língua Portuguesa',
   'Assinale a alternativa INCORRETA quanto à colocação do pronome com verbo no infinitivo.',
   '{"A":"Não quis magoar-te.","B":"Não quis te magoar.","C":"Calei-me para não contrariá-lo.","D":"Calei-me para não o contrariar.","E":"Calei-me para não contrariar-o."}'::jsonb,
   'E', 'Com infinitivo, a próclise e a ênclise são admitidas mesmo com "não"; mas o pronome o ligado ao infinitivo vira -lo ("contrariá-lo"). "Contrariar-o" é forma inexistente.'),
  ((select id from b_x3), 24, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação do pronome NÃO é admitida.',
   '{"A":"O cachorro se assustou.","B":"O cachorro assustou-se.","C":"O cachorro se assustará.","D":"O cachorro assustar-se-á.","E":"O cachorro assustará-se."}'::jsonb,
   'E', 'Sem palavra atrativa, no passado há próclise ou ênclise; no futuro, próclise ou mesóclise. "Assustará-se" (ênclise ao futuro) não é admitida.'),
  ((select id from b_x3), 25, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação do pronome NÃO é admitida, em oração coordenada com a conjunção “e”.',
   '{"A":"O cachorro ouviu um barulho e se assustou.","B":"O cachorro ouviu um barulho e assustou-se.","C":"O cachorro ouviu um barulho e se assustará.","D":"O cachorro ouviu um barulho e assustar-se-á.","E":"O cachorro ouviu um barulho e assustará-se."}'::jsonb,
   'E', 'A conjunção aditiva "e" não atrai obrigatoriamente; no futuro, são admitidas a próclise e a mesóclise, mas não a ênclise.'),
  ((select id from b_x3), 26, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Nunca informar-lhe-ia o resultado.","B":"Nunca lhe informaria o resultado.","C":"Informaria-lhe nunca o resultado.","D":"Lhe informaria o resultado.","E":"Nunca informaria-lhe o resultado."}'::jsonb,
   'B', 'Futuro do pretérito com palavra atrativa ("nunca"): próclise. Sem atrativa, seria mesóclise ("Informar-lhe-ia"); iniciar com "lhe" (D) é inadequado.'),
  ((select id from b_x3), 27, 'Língua Portuguesa',
   'Assinale a alternativa correta.',
   '{"A":"Me orgulharei dos meus alunos.","B":"Orgulharei-me dos meus alunos.","C":"Orgulhar-me-ei dos meus alunos.","D":"Orgulharme-ei dos meus alunos.","E":"Orgulhar-ei-me dos meus alunos."}'::jsonb,
   'C', 'Futuro do presente sem palavra atrativa: mesóclise ("Orgulhar-me-ei").'),
  ((select id from b_x3), 28, 'Língua Portuguesa',
   'Assinale a alternativa em que a ênclise é admitida em razão da pausa após o advérbio.',
   '{"A":"Ontem, entregaram-me o relatório.","B":"Nunca entregaram-me o relatório.","C":"Não entregaram-me o relatório.","D":"Alguém entregaram-me o relatório.","E":"Quando entregaram-me o relatório."}'::jsonb,
   'A', 'A vírgula separa o advérbio do verbo e afasta a atração: "Ontem, entregaram-me". Nas demais, há palavra atrativa (nunca, não, alguém, quando) sem pausa.'),
  ((select id from b_x3), 29, 'Língua Portuguesa',
   'Assinale a alternativa em que o pronome está mal colocado.',
   '{"A":"Havia-se preparado.","B":"Havia se preparado.","C":"Não se havia preparado.","D":"Havia preparado-se.","E":"Já se havia preparado."}'::jsonb,
   'D', 'Com auxiliar + particípio, o pronome não vai depois do particípio ("preparado-se").'),
  ((select id from b_x3), 30, 'Língua Portuguesa',
   'Assinale a alternativa em que a colocação pronominal está correta.',
   '{"A":"Lhe fiz um favor.","B":"Fiz-lhe um favor.","C":"Fiz lhe um favor.","D":"Fiz um favor-lhe.","E":"Fiz-um lhe favor."}'::jsonb,
   'B', 'Verbo no início da oração, sem palavra atrativa: ênclise ("Fiz-lhe um favor").')
) as t(block_id, order_index, subject, statement, options, correct_option, explanation);
