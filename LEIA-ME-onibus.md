# SimulaBr — frota de ônibus por arquivo

## Pastas
- `index.html` — o jogo (agora ~120 KB; os ônibus não ficam mais dentro dele)
- `modelos/onibus/` — um `.glb` por ônibus + `roda_onibus.glb` (roda usada por todos os da frota)
- `modelos/lanternas/` — desenhos das lanternas traseiras (base + LED + seta + ré)
- `sons/` — partida, marcha lenta, rotação alta e bipe de ré

O arquivo `onibus.glb` que estava na raiz do repositório não é mais usado (virou `modelos/onibus/rodoviario_classico.glb`). Pode apagar.

Abrir o `index.html` direto do celular (file://) não carrega os modelos. Pelo GitHub Pages funciona normal.

## Ônibus
| Arquivo | Nome no jogo | Origem (Fator RP) |
|---|---|---|
| rodoviario_classico | Rodoviário clássico | SimulaBr |
| urbano_classico | Urbano clássico | SimulaBr (crédito CC-BY mantido) |
| rodoviario_01 | Rodoviário 01 | onibus_rod_vermelho |
| rodoviario_02 | Rodoviário 02 | onibus_rod_02 |
| rodoviario_03 | Rodoviário 03 | onibus_rod_dourado |
| rodoviario_04 | Rodoviário 04 | onibus_rod_04 |
| rodoviario_05 | Rodoviário 05 | onibus_rod_amarelo |
| rodoviario_06 | Rodoviário 06 | onibus_rod_06 |
| rodoviario_09 | Rodoviário 09 | onibus_rod_branco |
| urbano_07 | Urbano 07 | onibus_amarelo |
| urbano_08 | Urbano 08 | onibus_branco |
| urbano_10 | Urbano 10 | onibus_laranja |

Cada `.glb` da frota tem estas peças: `carroceria` (sem as rodas antigas), `carroceria_dentro` (a casca de dentro, que some na visão do motorista), `porta_frente` (abre pelo lado direito) e `chassi` (caixas de roda, fundo da porta e assoalho).

## Lanternas
A configuração está no `index.html`, no campo `lant` de cada ônibus em `FROTA_FATOR`, com o mesmo formato do `LANT_PADRAO` do Fator RP. Os desenhos ganharam nomes genéricos:
leds_x, rod_vertical_a, rod_vertical_b, rod_vertical_c, rod_fina, urbano_3leds, urbano07_*, redonda_*.

Se você ajustou alguma lanterna pela aba Lanternas do Fator RP, esse ajuste ficou salvo no Supabase e não no código. Para pegar os valores, rode no SQL do Supabase:

```sql
select modelo, cfg from lanternas_onibus;
```

## Painel de ajuste das lanternas
1. Abra o jogo com `?ajuste` no fim do endereço (ex.: `.../Simula-o-BR-/?ajuste`). Aparece o botão **🚌 Lanternas**.
2. Escolha o ônibus, a peça e o lado, e ajuste com − e +. Os botões Lanterna / Freio / Alerta / Ré acendem para testar.
3. **💾 Salvar** guarda neste aparelho. Faça todos os ônibus que quiser.
4. **⬇ Exportar** baixa o `lanternas-ajustes.json` com todos os ajustes. Suba esse arquivo na raiz do repositório: o robô coloca em `modelos/lanternas/ajustes.json` e aí vale para todos os jogadores.

## Pintura e skins (ônibus da frota)
Na Garagem (☰ → Garagem → Escolher modelo de ônibus), com você dentro de um ônibus da frota:
- **Original**: a pintura do Fator RP.
- **Branco**: o ônibus todo branco.
- **Minha skin**: a imagem que você carregou.
- **⬇ Baixar modelo de pintura**: baixa `modelo_<ônibus>.jpg` (2048 × 2048) com a lataria aberta: lado esquerdo, lado direito, frente, traseira e teto.
- **📷 Carregar skin**: escolha a imagem pintada. Ela fica salva neste aparelho (cada ônibus tem a sua).

Os vidros continuam escuros (com reflexo) mesmo se a skin pintar por cima deles. Partes transparentes de um PNG mostram o ônibus branco.

Arquivos: `modelos/onibus/<ônibus>_branco.jpg` (lataria branca) e `modelos/onibus/skins/modelo_<ônibus>.jpg` (modelo de pintura).

## Instalar no celular
Em ☰ → Trabalhos e ajustes → Ajustes, o botão **📲 Instalar no celular** coloca o SimulaBr na tela inicial como app (tela cheia, deitado).
No iPhone: Safari → Compartilhar → "Adicionar à Tela de Início". Arquivos: `manifest.webmanifest`, `sw.js` e a pasta `icones/`.
Os ônibus e sons ficam guardados no aparelho: da segunda vez o jogo abre mais rápido. Quando um ônibus é atualizado, a versão nova aparece na abertura seguinte.

## Carrocerias padrão (desde 26/11)
A frota agora são 4 carrocerias brancas, feitas a partir dos modelos de alta qualidade do Meshy com a redução nova (forma preservada):
urbano.glb (Urbano), rodoviario_2e.glb, rodoviario_3e.glb e rodoviario_4e.glb. Cada uma tem o seu modelo de pintura em modelos/onibus/skins/.
Os arquivos antigos (rodoviario_01…09, urbano_07/08/10 e os _branco.jpg) não são mais usados: pode apagar do repositório.

## Mapa grande (versão 0.8)
A capital continua igual. Dela saem 4 rodovias: BR-101 (leste), BR-364 (oeste), BR-040 (norte) e BR-116 (sul). A norte e a sul se dividem num trevo.
- Porto Azul: cidade grande do litoral, com praia, mar, prédios altos e favela. Rodoviária grande, com 8 plataformas.
- Nova Safra: cidade do agro, com lavouras e silos. Rodoviária de concreto com marquise em V.
- Serra Verde: cidade da serra, com chalés, pinheiros e montanhas. Rodoviária de madeira.
- Santa Aurora: cidade histórica do interior, com igreja matriz e coreto na praça. Rodoviária de tijolo.
- Pedra Seca: cidade do sertão, com chão vermelho, casas coloridas de laje e cactos. Rodoviária-praça aberta.
- Ribeira do Norte: cidade ribeirinha, com rio, ponte e palafitas. Rodoviária de vidro.

Cada cidade tem posto com oficina ao lado da rodoviária, 4 pontos de carga e descarga e 2 pontos de ônibus. Cada rodovia tem mais um posto.

Ônibus: o embarque começa na plataforma livre em que você parar de frente. Na viagem rodoviária, o desembarque acontece em qualquer plataforma livre da cidade de destino. As plataformas ocupadas por NPC ou por outro veículo não contam.
Caminhão: a carreta espera no pátio do ponto de origem. Ela deve ser levada até a área DESCARGA do ponto de destino.

Mapa do mundo: tecla N, toque no minimapa ou ☰ → Mapa do mundo. O guincho leva você ao posto mais próximo.

## Moldes de vidros e detalhes (versão 0.8)
Nos 4 ônibus de carroceria padrão, o painel 🎨 Pintura agora tem 3 moldes. Cada um você baixa, pinta e carrega:
- Carroceria (modelo_<id>.jpg): é o mesmo de antes.
- Vidros (modelo_<id>_vidros.jpg): só as áreas escuras de vidro são usadas. Cor escura continua com cara de vidro, com reflexo; cor clara vira adesivo.
- Detalhes (modelo_<id>_detalhes.png): quadros de farol, lanterna traseira, placa, letreiro e calota. O verde puro (#00FF00) fica transparente, e um quadro todo verde mantém a peça original do ônibus.
  - No farol, o branco acende como farol e o laranja como pisca.
  - Na lanterna, o vermelho é lanterna e freio, o laranja é pisca e o branco é ré.
  - O letreiro brilha à noite.
  - O lado direito é espelhado do esquerdo.
  - Com o molde de detalhes ativo, a lanterna desenhada passa a usar o seu desenho, e a posição continua a do painel de ajuste.
Tudo fica salvo no aparelho.

## Peças prontas
No 🎨 Pintura, em "Peças prontas", você escolhe farol, lanterna, calota e letreiro (Original ou um modelo) e digita o texto do letreiro.
As imagens ficam em modelos/pecas/. O fundo_farol_<id>.png apaga o farol original por baixo da peça nova.
Para pôr peças novas, mande a imagem: eu recorto o fundo e coloco a peça na lista PECAS do index.html (o campo p diz em quais ônibus ela serve).
O molde de detalhes que você baixa já vem com as peças escolhidas desenhadas no lugar.

## Correção dos vidros (26/11)
Cada ônibus padrão agora tem uma máscara de janelas: o arquivo modelos/onibus/skins/vidro_<id>.png. Assim o molde de vidros pega as janelas com cortina e o vidro traseiro, e não só as partes escuras.
O teto e os frisos escuros deixaram de ser tratados como vidro: a skin da carroceria pinta essas partes também.
A calota ficou um pouco menor e para dentro, para não sobrar para fora da roda.

## Caminhões e carretas (versão 0.9)
Ficam em modelos/caminhoes/. São 4 cavalos: cav_cinza (6x2), cav_verde (6x2), cav_azul (4x2) e cav_laranja (4x2). Cada um tem a versão branca (_branco.jpg) e o molde de pintura em skins/.
Carretas: car_grade3 (grade 3 eixos), car_grade5 (grade alta 5 eixos) e bitrem_1 + bitrem_2 (bitrem lonado, as 2 carretas dobram na curva). O baú continua o antigo, até chegar um modelo 3D de baú.
Qualquer cavalo puxa qualquer carreta, porque o engate de cada um está medido.
Quem escolhe a carreta é a carga: grãos e fertilizante vão no bitrem; bebidas, cimento e sacaria na grade 3 eixos; frutas e madeira na grade alta; o resto no baú.
Grade e bitrem não têm portas: é só parar na área DESCARGA.
A garagem (☰) tem a lista "Caminhões". A pintura funciona igual à dos ônibus.

## Luz dos faróis e facho no chão
Cada farol pronto tem um mapa de luz em modelos/pecas/<farol>_luz.png, com 3 cores:
- vermelho: lentes do farol (acendem no baixo e ficam mais fortes no alto);
- verde: LED diurno (fica aceso com o motor ligado);
- azul: pisca.
Os caminhões têm o brilho do farol, da lanterna e do pisca na posição certa de cada modelo.
À noite, ônibus e caminhões projetam um facho de luz no chão, que fica maior no farol alto.

## Peça atrás das rodas (27/11)
Tirei dos 4 ônibus de carroceria padrão (também da parte de dentro da carroceria) o lameiro e o suporte que ficavam pendurados atrás das rodas.

## Molde único (27/11)
Nos 4 ônibus padrão, o molde da carroceria (modelos/onibus/skins/modelo_<id>.jpg) agora traz tudo numa imagem só:
- carroceria e vidros: o vidro escuro continua vidro, com reflexo; a cor clara vira adesivo;
- quadros de peças: lanterna, farol, placa, calota e letreiro.
O que você pinta num quadro vai para a peça; o outro lado é espelhado. A lanterna continua acendendo: vermelho no freio, laranja no pisca, branco na ré.
Quadro deixado como veio no molde = fica a peça original. As posições dos quadros e as miniaturas de comparação estão em skins/slots.json.
Peças prontas escolhidas no painel ficam por cima dos quadros da skin. Os moldes antigos separados (vidros e detalhes) continuam funcionando.

## Vidros na skin e caminhões (27/11)
A pintura da carroceria que "vaza" para o vidro (como acontece em skins feitas por IA) não vira mais adesivo: a cor parecida com a da carroceria fica como vidro. Adesivo só aparece onde a cor é diferente da carroceria.
A máscara de vidro agora também pega a parte do para-brisa que fica na faixa do teto.
Caminhões: a versão branca (_branco.jpg) e os moldes foram refeitos com o branco por igual, para a skin não sair manchada.

## Contas online, garagem e administrador (versão 0.9)
O jogo agora pode ter contas (Supabase). Enquanto `banco/config.js` estiver vazio, ele roda local como antes.

Para ligar:
1. Crie um projeto novo no Supabase (separado do Fator RP).
2. SQL Editor → New query → cole todo o `banco/schema.sql` → Run.
3. Authentication → URL Configuration: em **Site URL** e **Redirect URLs** coloque `https://simulabr.github.io/Simula-o-BR-/` (é para onde vão os links de confirmação de email e de recuperar senha).
4. Project Settings → API: copie **Project URL** e a chave **anon public** para `banco/config.js` (dá para editar direto no GitHub).
5. Abra o jogo, crie a sua conta e rode no SQL Editor (trocando o nome):
   `update public.perfis set admin = true where usuario = 'SEU_USUARIO';`

Como funciona:
- Cadastro com email, senha e nome de usuário; "Esqueci a senha" manda um link por email.
- No primeiro acesso o jogador escolhe um veículo grátis. Os outros são comprados com o dinheiro do jogo.
- Comprar e trocar só nas garagens (as oficinas, **O** laranja no mapa). O jogador só tem o veículo ativo no mapa.
- Dinheiro, veículos e estado (combustível, desgaste) ficam no servidor.
- O bagageiro não abre mais.
- ☰ → **🛠 Administrador** (só para a sua conta): lanternas traseiras e faróis dianteiros (salvam para todos) e a lista de veículos.
  Veículo novo entra como **Beta**: só você vê e testa ("Testar"). Aprovado, mude para **Público**, coloque o preço e salve.
- `?ajuste` no endereço continua funcionando no modo local (agora com o botão 💡 Faróis também).

Importante: `banco/config.js` só vem neste pacote. Os próximos pacotes não trazem ele, para não apagar a sua chave.

## Novos G7, interior e rodoviários antigos (27/11)
- **Rodoviário G7 3 eixos** (novo, `rodoviario_g7`): base branca lisa, vidros lisos, porta da frente abrindo, faróis e lanternas de verdade, interior com cabine e poltronas (aparece na câmera de dentro).
- **Rodoviário 4 eixos** agora é o G7 de dois andares (sem a pintura da 1001), com interior completo. Skins antigas do 4 eixos antigo não servem mais: baixe o molde novo.
- Os moldes dos dois G7 não têm quadros de peças: faróis, lanternas e cromados já são peças do ônibus.
- Faróis dos ônibus: sem os retângulos brancos, só o brilho (igual ao caminhão).
- Rodoviários clássicos 01, 02, 03, 04, 05, 06 e 09 voltaram como **Beta**.
- Linhas urbanas podem ser feitas com rodoviário.
- Rode `banco/atualizacao_2.sql` no SQL Editor (urbanos fora da loja e novos veículos como Beta).
- Créditos (CC-BY-4.0): Marcopolo g7 1200 FREE, por SquielOFICIAL; Marcopolo G7 1200 VOLVO Auto Viação 1001, por miguterj2106.

## Som do motor Scania V8 (27/11)
Um som só para ônibus e caminhões, separado do áudio enviado (pasta `sons`):
`scania_partida` (ligar), `scania_lenta` (parado), `scania_acelera` (acelerar e soltar, parado), `scania_alto` (acelerar sem soltar),
`scania_reducao` (soltar o acelerador em giro alto, andando), `scania_desliga` (desligar). O ruído de tambor saiu do motor e virou
`freio_tambor`, que só toca quando você freia andando.

## Tourismo e FH16 (27/11)
- **Rodoviário Tourismo 3 eixos** (`rodoviario_tourismo`) e **Cavalo 4x2 FH16** (`cav_fh16`), no mesmo padrão dos G7: base branca, vidros lisos, faróis e lanternas de verdade, interior na câmera de dentro. O Tourismo tem a porta da frente abrindo; o FH16 engata as carretas normalmente.
- Os dois entram como **Beta** (já estão no `banco/atualizacao_2.sql`; se você já rodou, rode de novo, ele só acrescenta o que falta).
- Créditos: "Mercedes-Benz Tourismo" e "Volvo FH16", por Nieve5677 (CC-BY-4.0).

## Correções (27/11, tarde)
- Trocar de veículo pelos botões rápidos (☰ → Garagem: Caminhão/Rodoviário/Urbano) no modo online levava a câmera para fora do mapa. Agora esses botões abrem a garagem do menu.
- G7 de dois andares: carroceria 12 cm mais alta (estava rebaixado), vidros e partes escuras corrigidos (a "película" de reflexo que cobria o ônibus inteiro saiu), para-brisa de baixo de volta.

## Skins oficiais (27/11)
- Agora só o administrador cria skins. Rode `banco/atualizacao_3.sql` no SQL Editor.
- ☰ → 🛠 Administrador → **Skins**: escolha o veículo, **Baixar molde**, faça a skin e **Enviar skin** (PNG ou JPG, 2048 x 2048). Ela entra como Beta (só você vê). Teste no veículo, depois deixe **Pública** com o preço e salve. Marque **Padrão** na skin de fábrica (grátis; é a que o veículo usa quando o jogador não escolheu nenhuma).
- Cada skin é de um veículo só (a do G7 não aparece no New Road).
- Jogador: na garagem, em "Skins do …", toca na skin para comprar e usar. Não há mais envio de arquivos pelo jogador; as peças (farol, lanterna, calota) e o texto do letreiro continuam à escolha dele e ficam salvos na conta.
- Sem conta (modo local) continua tudo como antes.

## Suspensão, som antigo de volta e farol do G7 DD (27/11)
- **Suspensão** em todos os veículos: na garagem, "Suspensão" com dianteira e traseira separadas (sobe/abaixa). O limite é do administrador:
  ☰ → 🛠 Administrador → "Suspensão · (veículo atual)": altura de fábrica dianteira/traseira e até quantos cm o jogador pode mexer. "Ver" testa, "Salvar" vale para todos.
  Rode `banco/atualizacao_4.sql` (libera esse ajuste no banco). O G7 DD já sai 8 cm mais alto de fábrica.
- **Som**: voltou o som antigo do motor. Novo: parado (freio, freio de mão ou neutro), pisar no acelerador faz o motor roncar e o giro cai ao soltar. O som de tambor continua só no freio.
- **G7 DD**: o brilho do farol foi para fora do farol (estava dentro do buraco da peça) e ficou menor.

## Luzes novas (27/11)
- As lanternas montadas saíram. Cada veículo tem **pontos de brilho**: farol baixo (bola branca), farol alto, lanterna/freio, ré e seta.
- ☰ → 🛠 Administrador → **💡 Luzes** (ou `?ajuste` no modo local): escolha o ponto, mude tipo, lado, altura, frente/trás, largura e altura do brilho; "Os dois lados" espelha. "Novo" acrescenta quantos pontos quiser. Teste farol baixo/alto, freio, ré e setas; "Ver traseira/frente" gira a câmera. 💾 Salvar vale para todos.
- Peças farol e lanterna saíram da escolha do jogador: a skin traz tudo (farol, lanterna, placa, calota e letreiro, quando o molde tem esses quadros).

## Cabine e entrada (27/11)
- Com a porta aberta aparece a entrada: degraus com borda amarela, corrimão e mureta (ônibus antigos e 360/380/Urbano). Nos G7, DD e Tourismo aparece o interior do próprio modelo.
- Atrás do motorista há uma divisória com porta: na primeira pessoa não se veem as poltronas.
- Primeira pessoa: a câmera fica presa à cabine; por dentro a lataria não tapa mais a visão (só o cenário passa pelos vidros); colunas e moldura do para-brisa próprias; menos tranco.
- Caminhões: cabine com assoalho, fundo com cortina da cama, portas por dentro e teto.

## Cabine do G7 1200, lanternas 3D, portas e skins novas (27/11, noite)
- **Cabine do G7 1200 em todos os ônibus** que não têm interior próprio (clássicos 01 a 09, 2 eixos, 3 eixos, clássico): painel, volante, coluna, pedais, câmbio, poltrona do motorista, divisória com porta, teto e escada de entrada. A câmera da 1ª pessoa acompanha a cabine.
- **Caminhões antigos** (azul, cinza, laranja e verde): painel, volante e bancos do FH16, com as paredes da cabine. Agora tudo isso só aparece na 1ª pessoa ou com a porta aberta; antes umas placas escuras apareciam por fora.
- **Ajuste da cabine** (administrador): ☰ → 🛠 Administrador → Suspensão → "Cabine (1ª pessoa)": frente/trás, altura e largura. Use "Ver", feche o painel e confira na 1ª pessoa; "Salvar" vale para todos. Fica guardado junto com a suspensão, então não precisa de SQL novo para isso.
- **Lanternas 3D: retiradas** (ficaram feias). A iluminação fica só com o efeito de brilho dos pontos do painel 💡 Luzes (farol baixo, alto, lanterna/freio, ré e seta).
- **Portas**: o lado de dentro das portas, que ficava invisível, agora é cinza.
- **Skins novas, todas em BETA** (só o administrador vê): rode `banco/atualizacao_5.sql` no SQL Editor (pode rodar de novo, não duplica). As imagens ficam na pasta `skins_oficiais/` do site.
  - G7 1200: Cronos Viações, Expresso SimBR, Expert Bus, Maximus Brasil preto e cinza.
  - G7 DD: Kondoe, Merlin Prata, Expresso SimBR.
  - Rodoviário 3 eixos: Expresso Kondoe, Expert SBR, Merlin Prata, Kondoe.
  - Rodoviário 2 eixos: Expresso Kondoe, SimBR, Merlin Prata.
  - Clássico 03: Cronos, Expresso SimBR, Merlin Prata. Clássico 09: Cronos, Chapadinha, Maximus Brasil.
  - Caminhões (azul, cinza, laranja, verde e FH16): FIVE Transportes em 11 cores (branco, prata, grafite, preto, vermelho, vinho, laranja, amarelo, verde, azul e azul-marinho). A grade e os cromados da frente não mudam de cor.
  - Todas entram com **preço 0**. Antes de deixar uma skin Pública, defina o preço (com preço 0 ela fica grátis para todos).

## G7 1200 com skin na lanterna e rasgo do G7 DD (27/11, noite)
- **G7 1200**: a lanterna traseira agora recebe a skin, como o resto da lataria. As skins e o molde continuam valendo; nada muda no desenho. O brilho do freio, da ré e das setas continua pelos pontos do painel 💡 Luzes.
- **G7 DD (1800)**: o rasgo na traseira foi fechado. Umas áreas escuras da traseira e das grelhas do motor eram tratadas como vidro, e dava para ver o céu e o lado de dentro através delas. Agora a traseira e as duas grelhas laterais são lataria.
- Na primeira abertura depois de atualizar pode aparecer ainda o modelo antigo (o jogo guarda cópia no aparelho); na abertura seguinte vem o novo.

## Correções de 28/11 (manhã)
- **G7 1200**: o logo que aparecia espelhado nos vidros da lateral (a skin do lado de lá aparecia por dentro) foi corrigido. O desenho do molde não mudou; as skins continuam valendo.
- **G7 DD (1800)**: fechado o vão no alto da traseira; a traseira não fica mais com "fantasma" de outra parte da skin. O brilho do farol ficou menor, só em cima do farol (rode `banco/atualizacao_6.sql` se você já tinha salvo as luzes desse ônibus). As faixas claras no para-brisa quando liga o farol sumiram: a luz do farol agora sai da frente do ônibus em todos os modelos.
- **Urbano**: usa a cabine do G7 1200 no lugar da antiga, e saiu a armação preta que aparecia na frente dele. A câmera da 1ª pessoa ficou mais alta para enxergar por cima do painel.
- **Vidro com skin antiga** (New Road N10 e outros): o vidro que o jogador tinha enviado no sistema antigo de skins não é mais usado.
- **Peças de lanterna traseira de volta**, para qualquer ônibus: ☰ → 🛠 Administrador → "🚌 Peças de lanterna traseira". Escolha o desenho, ajuste altura, tamanho, largura, lateral, fundo e quina, teste lanterna/freio/alerta/ré e toque em 💾 Salvar (vale para todos). "🚫 Sem lanterna" tira a peça daquele ônibus. Só aparece onde você equipar.

## Correções de 28/11 (2ª rodada)
- **G7 DD (1800)**: o buraco no alto da traseira foi fechado e no lugar dele ficou a faixa vermelha (luz de freio alta). As peças de cima da traseira, que estavam marcadas como "interior" e sumiam por fora, agora aparecem. O farol dianteiro passa a receber a skin, como a lataria (o desenho do molde é o mesmo).
- **Peças de lanterna**: o erro de textura voltou porque o jogo ainda usava a peça "lanterna" das skins antigas que ficaram guardadas no celular. Agora só usa o desenho escolhido no painel.
- **Cabine em 1ª pessoa** (urbano e todos os ônibus com a cabine do G7 1200): sumiram o banco/painel antigo que ficava na frente da câmera, os balaústres que atravessavam a cabine e o painel que vinha dentro da lataria do urbano. Conferido no urbano, clássicos 02 e Clássico, 3 eixos e nos caminhões azul e verde.

## Cabine nova dos caminhões (28/11)
- Todos os caminhões usam na 1ª pessoa a cabine do arquivo `truck_cabin.glb` que você mandou (painel, colunas, teto, retrovisores e para-brisa), com o volante do G7. Na 1ª pessoa a lataria do próprio caminhão some, então não tem mais barra atravessando, coluna falhada nem a visão tapada. Ajuste fino em 🛠 Administrador → Suspensão → "Cabine (1ª pessoa)".

## Atualização sempre chega na hora (28/11)
- Antes, ônibus, cabines e texturas novos só apareciam na segunda vez que o jogo abria (o celular usava a cópia guardada). Agora cada pacote leva um número de versão e o jogo baixa o arquivo novo na primeira abertura. A cada pacote novo eu troco esse número.

## Lanternas de caminhão, carretas, alinhamento das skins (28/11)
- **Erro das peças de lanterna**: ao mexer nos ajustes, a peça antiga não saía e ficava uma por baixo da outra. Corrigido.
- **Lanternas de caminhão**: 5 desenhos novos (fumê com V, clássica 3 cores, trapézio A, trapézio B, L com moldura), com vermelho (lanterna/freio), âmbar (seta) e branco (ré) acendendo separado. O painel "🚌 Peças de lanterna traseira" agora vale para caminhões também: salve cada caminhão do mesmo jeito do ônibus.
- **Carretas herdam a lanterna do caminhão** que está puxando (bitrem também). Trocou o caminhão, a lanterna da carreta troca sozinha. Acendem junto com as luzes do caminhão.
- **Skins mais alinhadas**: as 21 skins de ônibus foram encaixadas de novo no molde, uma por uma, pelo desenho da lataria (as do G7 1200 estavam 2,3% largas demais).
- **Alinhar a skin na mão**: 🛠 Administrador → Suspensão → "Alinhar a skin": ← →, ↑ ↓, largura e altura. Vale para todas as skins daquele modelo e o ônibus muda na hora.

## Frente dos ônibus de volta, para-brisa transparente, barra da skin (28/11)
- **Frente dos ônibus**: a limpeza da cabine (pacote anterior) estava apagando também a lataria da frente de alguns ônibus. Foi desligada; a frente voltou. A cabine continua sem o banco/painel antigo na frente da câmera.
- **Para-brisa dianteiro transparente** no ônibus que você dirige: dá para ver a cabine (painel, volante, poltrona) por fora. Os ônibus dos outros ficam com um vidro um pouco mais claro, mas não transparente.
- **Alinhar a skin**: agora abre uma barra por cima do jogo (igual à das lanternas). Você mexe ← →, ↑ ↓, largura e altura e vê o ônibus mudando na hora; "↻ Girar" muda o lado da câmera. Fica em 🛠 Administrador → Suspensão → 🎨 Alinhar a skin (precisa estar dentro do ônibus).

## Ajuste da cabine e da skin vendo na hora (28/11, tarde)
- **Cabine**: 🛠 Administrador → Suspensão → 🪑 Ajustar a cabine. Abre uma barra por cima do jogo com Altura, Frente/trás e Largura (passo fino = 1 cm, grosso = 5 cm). "👁 Ver de fora" mostra o ônibus pela frente com o para-brisa transparente (↻ Girar muda o ângulo); "👁 1ª pessoa" volta para dentro. 💾 Salvar vale para todos. Precisa estar dentro do veículo.
- **Skin**: o alinhamento agora é salvo **para cada skin** (a barra mostra o nome da skin que está no ônibus). Troque a skin e ajuste a próxima. Se uma skin não tiver ajuste próprio, usa o geral do modelo.
- O para-brisa do ônibus que você dirige ficou mais transparente.

## Editor com todos os veículos e limpador por fora (28/11)
- **Editores (lanternas, luzes)**: na conta de administrador a lista mostra todos os veículos de novo; trocar ali já carrega o veículo na hora, sem ir à garagem. Jogador comum continua só com o veículo dele.
- **G7 1200**: os limpadores estavam um pouco atrás do para-brisa e, com o vidro transparente, pareciam estar dentro do ônibus. Foram para o lado de fora do vidro.

## Molde novo dos ônibus antigos, cabine do urbano, ajuste do motorista (28/11, noite)
- **Molde novo** nos clássicos 01, 02, 03, 04, 05, 06 e 09, no 2 eixos, no 3 eixos e no urbano. É o mesmo sistema dos G7: uma faixa para cada lado, outra para a frente e a traseira e outra para o teto (`modelos/onibus/skins/modelo_<ônibus>.jpg`, o botão "⬇ Baixar molde" já entrega o novo). A skin cobre a lataria inteira, inclusive as capas do teto. Vidro agora é só janela lateral e para-brisa; o alto da traseira e o teto da frente voltaram a ser lataria e recebem a skin.
- As 13 skins oficiais desses ônibus (2 eixos, 3 eixos, Clássico 03 e Clássico 09) foram convertidas sozinhas para o molde novo, com os mesmos nomes de arquivo. Não precisa mexer no banco de dados.
- Skins carregadas do celular no molde antigo nesses ônibus precisam ser refeitas no molde novo.
- O alinhamento manual de skin salvo antes nesses 10 ônibus foi zerado (era do molde antigo).
- Os detalhes, os vidros personalizados e as peças (farol, lanterna, letreiro) do 2 eixos, 3 eixos e urbano continuam funcionando como antes.
- **Barra da skin**: agora mostra e salva a skin que está de fato no ônibus. Antes, trocando pela garagem, ela continuava com o nome da skin anterior e podia salvar o ajuste na skin errada.
- **Cabine nova do urbano** (`modelos/cabines/cabine_urbano.glb`): tablado do motorista com faixa amarela, painel largo e baixo, volante deitado, poltrona pneumática, botões de porta e de marcha, letreiro, divisória, catraca com validador e balaústres amarelos. Vale também para o Urbano clássico.
- **Barra da cabine**: ganhou "Tamanho" (aumenta ou diminui a cabine inteira) e o botão "↔ Motorista", que ajusta a posição da câmera da 1ª pessoa (lado, altura, frente/trás) sem mexer na cabine. Funciona nos ônibus e nos caminhões.

## Alerta, buzinas novas, freio e bagageiro (28/11)
- **⚠ Alerta**: botão novo entre a seta esquerda e o farol (no computador, tecla K). Pisca as duas setas, as lanternas e as carretas, e aparece ⚠ ◀ ▶ no painel. Apertando de novo, desliga.
- **Buzina** (`sons/buzina_forte.wav`): a buzina grande vale para todos (caminhões, rodoviários e urbanos). Toque rápido dá uma buzinada curta; segurando, ela continua até soltar.
- **Som de freio andando**: o freio automático que segura a velocidade no limite da marcha estava contando como pedal de freio. Agora o chiado e a luz de freio só acendem com o pedal ou com o freio de mão.
- **Bagageiro**: botão removido. A tecla T continua abrindo as portas das carretas.

## Carros de verdade (11/12)
- Três modelos leves em `modelos/carros/` (Ford Taurus, Datsun e Mercedes GLB), feitos a partir dos arquivos enviados: cada um ficou com uns 11 mil triângulos e menos de 1 MB (os originais tinham até 2 milhões e 86 MB).
- **Estacionados**: os blocos que faziam papel de carro (estacionamento das rodoviárias, paradas de estrada, viaduto de Brasília, shopping e quarteirões) agora são esses carros, com cores variadas. O resto do mapa não mudou de lugar.
- **Trânsito**: até 12 carros rodando pela cidade onde você está, na faixa da direita, com a mesma regra dos ônibus de NPC (freiam atrás de quem está na frente, param no semáforo, dão preferência e esperam o jogador e os jogadores online). Os ônibus de NPC também respeitam os carros. Você bate nos carros como bate nos outros veículos.
- Luz: farol aceso à noite e luz de freio quando o carro freia.
- Desenho leve: todos os carros de um modelo saem numa chamada só (InstancedMesh), então a quantidade quase não pesa.

## Entradas das rodoviárias, Tietê e Novo Rio (11/12)
- **Entradas mais largas em todas as 12 rodoviárias das cidades**: a boca de entrada e a de saída agora têm uns 16 m de largura e 12 m de fundo antes da cancela (antes eram ~9 m logo na esquina). A cancela foi para dentro (o ônibus termina a curva antes dela), o muro lateral começa depois da boca e a plataforma de desembarque (D1 e D2) andou 6 m para dentro. Conferido: nenhum obstáculo com colisão na boca de nenhuma delas.
- **Tietê mais fiel**: brises horizontais de concreto nas fachadas, abóbadas de iluminação no teto, marquise das plataformas com placa "PLATAFORMAS DE EMBARQUE" e o **Metrô Portuguesa-Tietê** no elevado da Linha 1-Azul (estação, trem parado e passarela até o terminal), por cima da rua de trás. As vagas e o caminho dos ônibus não mudaram.
- **Novo Rio mais fiel**: prédio de 4 andares com térreo de vidro, faixas brancas de laje e janelas corridas, letreiro azul "RODOVIÁRIA NOVO RIO" no alto e marquise na entrada. Os pilares azul e branco e as placas das plataformas continuam.
- **Renomeado**: o Rodoviário clássico 09 agora se chama **G7 Viaggio 1050** (mesmo id, skins e ajustes continuam).

## São Paulo cidade grande e céu mais real (11/12)
- **São Paulo**: as quadras do centro viraram quadras cheias de prédios altos (de 16 a ~130 m, com térreo, faixas, platibanda e caixa d'água), e o anel em volta do centro (onde antes só tinha árvore) virou uma fila de arranha-céus. As rodovias continuam saindo pelos corredores do meio. Tudo numa malha só (pesa pouco) e com colisão.
- **MASP na Av. Paulista**: quadra ao lado do Tietê, com o vão livre, os quatro pilares e as duas vigas vermelhas no alto, a caixa de vidro pendurada e placas "AV. PAULISTA".
- Os abrigos dos pontos de ônibus do centro, o Tietê, a oficina, o posto, o depósito e os armazéns ficaram onde estavam.
- **Céu** (gráfico alto): degradê de verdade (azul mais forte no alto, claro no horizonte), halo do sol no fim de tarde e vinheta leve nas bordas da tela. Custo praticamente zero. No gráfico leve fica como antes.
- **Correção**: os carros do trânsito agora sobem nas pontes e viadutos como os ônibus de NPC (antes podiam aparecer no nível da água embaixo da ponte) e inclinam na rampa.

## Som do motor pela posição do motor (11/12)
- Os sons de sempre (lenta, giro alto, ronco ao pisar e soltar parado, partida, redução) passam por uma cadeia nova: grave, aspereza, abafado, volume e **posição 3D** (o som sai do ponto do motor).
- **Dianteiro** (urbanos, micros e articulados): por dentro o mais alto e áspero, vindo da frente, perto do motorista.
- **Central** (Viaggio 800, G7 Viaggio 1050 e Audace): grave, volume médio, vindo de baixo do piso no meio do ônibus.
- **Traseiro** (demais rodoviários): grave, abafado e distante, vindo da traseira.
- Câmera de fora: o som sai do ponto do motor e muda de lado quando a câmera gira; de fora fica menos abafado. O ronco sobe e desce com rampa mais suave.
- Caminhões ficam como antes.
- **Painel do admin → Sons**: "📍 Posição do motor" (Padrão, Dianteiro, Central ou Traseiro), "Volume do motor" (0–150%) e "Grave" (−6 a +12 dB), por ônibus. Muda na hora com o motor ligado; "Salvar para todos" grava junto com os outros sons.

## Rádio e voz (11/12)
- **🎙 Falar perto** (segurar o botão, ou tecla V): quem está a até 70 m ouve, com o som vindo do lado do seu ônibus.
- **📻 Rádio** (segurar o botão, ou tecla U): todo mundo da sala no mesmo canal ouve, em qualquer lugar do mapa, com som de rádio (chiado e clique ao apertar e soltar).
- Menu ☰ → **📻 Rádio e voz**: escolher o canal (1 a 9 ou um código, ex.: VIACAO-SUL), microfone aberto (só voz de perto), silenciar todos e volume de cada jogador. Os botões 🎙 e 📻 só aparecem quando você está numa sala online.
- A voz vai direto de celular para celular (a mesma ligação do online); o Supabase não recebe áudio. Só manda dados enquanto o botão está apertado.
- **Audace**: a pintura e a skin agora só pegam na lataria (material "pintura"); faróis, lanternas e cromados ficam com a cor deles.

## Atualização 138 — caminhões
- **Skins de caminhão:** cada caminhão com imagem de lataria (Actros, Tector, Isuzu, 1113, Kenworth, Hino, Iveco Stralis, Actros prancha, VW Delivery) recebe skin do próprio molde. Na garagem: "Skin do caminhão" e "⬇ Baixar molde". A skin troca só a imagem da lataria (`prof.skinMat` escolhe o material; sem ele, o maior material com imagem). 1ª pessoa não muda.
- **Cor da cabine:** FH 750, Scania S730 e a cabine do VW Delivery pintam por cor (`prof.corMat`).
- **5 caminhões novos** em `modelos/caminhoes/`: `cav_fh750`, `cav_s730`, `cav_stralis` (+`_tras`), `cav_actros_prancha` (+`_tras`), `cam_delivery`.
- **Carreta própria** (`prof.artic.fixa`): Iveco (carga seca aberta) e Actros (prancha rebaixada) não engatam outra carreta e só recebem fretes da carreta deles (`CARGA_FIXA`). Fretes: vai até a origem, carrega parado, leva ao destino.
- **Engate realista:** a carreta anda só na direção em que aponta; de ré ela dobra e precisa de correção no volante. Passou de ~60° = canivete (para e avisa). Articulados de ônibus continuam como antes.
- **Direção:** +8% de esterço e menos perda de giro em baixa velocidade.
- **Rodovias com nome real:** SP-330 Via Anhanguera, BR-050 (Uberlândia/Brasília), BR-381 Fernão Dias, SP-348 Bandeirantes, SP-150 Via Anchieta, BR-116 Via Dutra e Régis Bittencourt, BR-101 Rio–Vitória, RJ-168 Rodovia do Petróleo.
- **Placas de distância** (a cada ~900 m, nos dois sentidos, com as distâncias do jogo) e **marcos de km** contados a partir de São Paulo. Placas não ficam na frente de entradas (`naEntrada`).
- Árvores na frente das entradas e saídas das rodoviárias e pátios foram tiradas.

## Atualização 139 — estradas de terra, puxar e abastecer
- **Estradas de terra** (`TERRA_DEF`): Fazenda Boa Vista (sai da SP-330, Ribeirão Preto), Mineradora Serra Azul (sai da BR-381, BH) e Sítio Barra Funda (sai da RJ-168, Macaé). Cada uma tem pátio com fretes no fim, placa marrom na BR e aparece no mapa e no GPS.
  - Buracos (`BURACOS`, entram em `chaoAlt`), morros (mesmo sistema das serras, `ELEV`), atoleiros (`r.lama`) e o rio barrento com trilha marcada por estacas (`RIOS`).
  - Atoleiro: parar ou acelerar demais no barro enche `v.atol`; em 1 o veículo atola. Rio: fora da trilha passa de 0,75 m e afunda (`v.atolado='rio'`); acima de 1,3 m o motor apaga.
  - Guincho fora de estrada custa R$ 550 e solta o veículo.
- **Puxar** (online, `pxTick`, mensagens `{px:…}` no canal direto): pedido → aceite → corda presa na frente/traseira, puxa para frente ou para trás, até 2 puxando, folga e arrasta no chão, arrebenta se esticar demais. Quem é puxado solta quando quiser. Quem puxa gasta ~20% mais enquanto a corda estica (mais se o outro estiver atolado). Atolado também sai com empurrão de outro jogador encostando devagar.
- **Abastecer** enche aos poucos (~25 s do vazio ao cheio), com o motor desligado; dá para parar no meio e paga só o que entrou.
- **Meio-fio:** só avisa quando a roda sobe de verdade na calçada (não conta quebra-molas); passageiros reclamam, sem desconto. Quebra-molas também não desconta mais.
- **Sinal vermelho:** passar da faixa com o sinal fechado = multa de R$ 150.

## Atualização 140 — trucados, skins e estradas de terra caprichadas
- **Ecoss:** a grade da frente usava o material `testes` (mesma imagem da pintura) que ficava fora da pintura; entrou em `pintaMat`.
- **Skins nos cavalos antigos** (azul, cinza, laranja, verde): mesmo esquema de skin/molde dos outros caminhões.
- **19 trucados novos** (`cam_mb1113_*`, `cam_mb1518_*`, `cam_mb1620_*`, `cam_mb4144_*`, `cam_cargo_*`, `cam_vwbob_*`): baú, carga seca, caçamba (1113 também caçamba curta) e chassi. Rodas originais tiradas (o jogo põe as dele), vidros e faróis separados da cabine (`vidro_cab`, `farol_cab`), ~1 MB cada.
  - Garagem: "Cor da cabine" (`prof.corMat`) e "Cor da carroceria" (`prof.corMat2`).
  - `prof.carroc` decide as entregas: baú (as de sempre), carga seca (material de construção, madeira…), caçamba (areia, brita, minério; carrega muito na Mineradora), chassi sem entregas.
- **Estradas de terra:** trilhas de pneu, mato no meio e nas beiras, pedras; atoleiro com sulcos e barro molhado brilhando e poças que refletem; rio com água correndo, espuma no vau e pedras nas margens; respingos de barro e água das rodas; capim 3D e pasto detalhado; mata fechada dos dois lados com 12 m livres (mais nas curvas). Gráfico leve: sem capim 3D e mata mais rala.

## Atualização 141 — carroceria que se mexe, carga de verdade e máquinas
- Os 19 trucados foram refeitos com as peças móveis separadas: `bau_porta_e/d` (giram na dobradiça), `guarda_e1..4`, `guarda_d1..4`, `guarda_tras` (tombam), `cacamba` (pino traseiro) + `tampa` + `cil_base/cil_e1/cil_e2` (cilindro telescópico). Portas e guardas usam o sistema de portas do jogo (grupos `rear` e `grade`). Tecla/botão T.
- Garagem: um caminhão por modelo (`prof.grupo`) com o seletor "Carroceria"; quem tem um tem todas as carrocerias do modelo (`meuDe`). A cor da cabine vai junto na troca.
- Carga (`prof.carga`): paletes de caixas com filme no baú; tijolo, telha, sacaria com lona ou feixes de madeira na carga seca; monte de areia/brita/minério/terra na caçamba (tomba junto).
- Entregas dos trucados (`cgEntrega`): baú e carga seca precisam abrir portas/guardas; a empilhadeira (feita no jogo) leva palete por palete. Caçamba: retroescavadeira (feita no jogo) enche por cima; no destino bascula até o fim e o material escorre e forma monte no chão. Caçamba levantada limita a velocidade.
- Online: portas, guardas, caçamba e carga vão no `onlInfo.mov`; empilhadeira, retroescavadeira e monte no chão vão junto da posição (`onlEstado()[9]`, `maqEstado`/`maqRemota`) e aparecem para quem está até 250 m.

## Atualização 142
- **Garagem travada (141):** a função que acha o veículo do jogador (`meuDe`) chamava ela mesma sem parar quando o jogador estava online, e a vitrine ficava vazia. Corrigido.
- Garagem: o trucado aparece se QUALQUER carroceria do modelo estiver liberada no catálogo (ou se o jogador tiver uma); antes só aparecia se a primeira (baú) estivesse salva.
- Carretas: o cavalo volta a dobrar até ~83° em relação à carreta andando para frente (não arrasta mais a carreta nas curvas fechadas). Canivete só dando ré e passando de ~75°, com aviso antes (~63°).
- Luzes de longe: tirado o brilho extra (pontos de luz soltos que não batiam com as lanternas). Agora só as lanternas do próprio veículo, um pouco mais fortes à noite.

## Atualização 143
- Skins dos caminhões: além de "⬇ Baixar molde", agora tem "📤 Enviar skin" na seção do caminhão (Garagem → Pintura e ajustes, dentro do caminhão). A imagem vai direto na lataria (mesmo tamanho do molde), aparece no caminhão antes de enviar; admin envia como oficial (para todos), jogador como skin própria.

## Atualização 144 — molde de 5 vistas nos caminhões, vidros e faróis
- Skin dos caminhões: o molde agora é o caminhão visto de 5 lados (esquerda, direita, frente, traseira e teto). Pinte por cima, sem mudar o tamanho da imagem, e envie: o jogo encaixa a pintura na lataria. O molde antigo (a textura) continua aceito.
- Vidros e faróis dos caminhões ficam separados da lataria por caixas: não recebem a skin nem a cor da cabine.
- Administrador → Ajustes que valem para todos → 🪟 Vidros e faróis dos caminhões: entre no caminhão e ajuste as caixas vendo na hora. Nos trucados vale para todas as carrocerias do mesmo modelo.
- Caixas corrigidas de fábrica nos 6 trucados (para-brisa do VW Constellation, faróis do 4144, 1620, Cargo e outros) e caixas novas para Actros, Tector, 1113, Isuzu, Stralis, Actros prancha, Kenworth e os 4 cavalos antigos.
- Não precisa rodar SQL: o ajuste é salvo na tabela de ajustes que já existe.

## Atualização 145 — portas e bagageiros recortados da lataria
- G8 1200, Invictus 1200, G8 1800 DD e Torino 2022: portas e bagageiros recortados da lataria pelas marcações nas fotos (a folha leva pintura, skin e o vidro desenhado). No vão, cabine pintada: degraus com faixa amarela e corrimão nas portas, fundo escuro com malas nos bagageiros.
- Porta da frente dos rodoviários: sai e desliza para a roda dianteira. Torino: sanfona nas duas portas do lado direito (as do lado esquerdo ficam fechadas).
- Bagageiros: saem e deslizam para cima; os dois traseiros do DD abrem com dobradiça. Porta do meio do G8 1200 sobe como os bagageiros e mostra a poltrona para cadeirante.
- Botão "🧳 Abrir bagageiros" (tecla T) só com o ônibus parado; fecham sozinhos ao andar. Portas e bagageiros aparecem para os outros jogadores no online.
- As marcações ficam no código (`PORTAS_CFG`), em metros a partir da frente.

## Atualização 146
- Botão "🚪 Abrir porta" (tecla F) com o ônibus parado, no G8 1200, Invictus 1200, G8 1800 DD e Torino 2022. A ação de portas estava desligada no jogo e o 145 não tinha como abrir a porta.

## Atualização 147 — 2º lote de portas e bagageiros
- DD Invictus (duas portas deslizando para a roda, bagageiro horizontal sobe, vertical com dobradiça), Elegance 380 e New Road 380 (porta desliza, 3 bagageiros de cada lado sobem), Viaggio 800 (porta da frente e porta do meio com poltrona de cadeirante, bagageiros sobem) e Torino VW (3 portas sanfona: subida, plataforma de cadeirante sem degraus e descida).
- New G7 1050 tirado do jogo (lista `REMOV`, igual ao G7 1200 e ao 4 eixos).

## Atualização 148 — vidros marcados, 3º lote de portas e escondidos de volta
- Vidros pintados de azul nas fotos (G8 1200, Invictus 1200, Elegance 380, Viaggio 800, New Road 380, Spectrum Road, G8 1800 DD, DD Invictus, DD New Road N10, Rodoviário 09 e 03; laterais, frente e traseira): a área vira vidro escuro liso, sem pintura e sem os relevos do modelo. Na porta, o vidro anda junto. Dados em `VIDROS_CFG`.
- Portas e bagageiros: Audace, Spectrum Road, Tribus 2, DD New Road N10 (bagageiro alto abre para cima), Ecoss, Torino BYD, Mega Plus, Torino B10M, Micro Senior G6, Articulado C7, Gran Viale, Rodoviário 09, 2 eixos, New Road N10 380 14,5 m e Rodoviário 03. Bagageiros de rodoviário nos dois lados.
- Urbanos de 3 portas: subida, plataforma de cadeirante e saída. Urbano clássico abre as portas próprias do modelo.
- Portas e bagageiros se afastam 10 cm da lataria antes de deslizar. Peças coladas (vidros, lanternas) que caem no recorte andam com a porta.
- Voltaram ao jogo: Urbano clássico, Rodoviário 09, "Rodoviário New Road N10 360" (antigo 2 eixos, com vidros marcados), "Rodoviário G6 Paradiso 1200" (antigo 03) e o antigo "Rodoviário 3 eixos", agora "Rodoviário New Road N10 380 14,5 m".

- Para-brisas e vidros traseiros marcados mantêm a curva do modelo (só as laterais ficam lisas); reflexo do vidro mais suave.
- Viaggio 800: novo recorte da porta dianteira e da porta do meio (cadeirante), conforme a marcação nova; bagageiros mantidos.

## Atualização 149 — vidros novos em todos os marcados
- Cada marcação azul vira uma placa de vidro nova seguindo a carroceria em volta (lisa nas janelas, curva no para-brisa/traseira). Serve também para modelos com janela "de buraco" (New Road N10 360). A lataria no lugar do vidro sai; limpador fica. Pedaço que ficaria para fora da carroceria não entra.
- Para-brisa e vidro traseiro: G7 Viaggio 1050, G6 Paradiso 1200 e New Road N10 360 (este desenhado por aproximação). Janelas laterais do New Road N10 380 14,5 m pela marcação nova.
- Bagageiros sobem só até a linha das janelas; portas que sobem não passam do teto (porta do meio do G8 1200).
- Logos e adesivos em cima de porta/bagageiro recortado andam com a peça.
- Memória: modelo de ônibus que ninguém usa há mais de 1 minuto sai da memória (recarrega se precisar).
- Nomes que aparecem no jogo vêm do catálogo do admin: renomear lá (New Road N10 360, New Road N10 380 14,5 m, G6 Paradiso 1200).

## Atualização 150 — jogo fechando sozinho (memória)
- Abrir ônibus: um modelo grande por vez (antes os 3 veículos e os NPCs abriam juntos); o veículo que você dirige abre primeiro. O mesmo modelo pedido duas vezes ao mesmo tempo abre uma vez só.
- Leitura do arquivo .glb sem cópias desnecessárias (pico de memória bem menor ao trocar de ônibus); recorte de portas e vidros com menos memória.
- Ao trocar de ônibus, o modelo anterior sai da memória logo depois (se ninguém mais usa). Limpeza geral: modelo sem uso há 20 s sai.
- Vitrine (garagem): ao fechar, a tela 3D dela é desligada e libera a memória de vídeo; abre de novo normalmente.
- Visual dos veículos não muda (nada passou para versão leve).

## Atualização 151 — trabalhos no próprio lugar (círculo verde)
- Toda baia de rodoviária tem um círculo verde claro. Parou em cima com ônibus: aparecem as viagens (rodoviário) ou linhas urbanas (urbano) que SAEM DAQUELA rodoviária. Aceitou: embarque ali mesmo, em qualquer baia. Desembarque em qualquer baia da rodoviária de destino, como antes.
- Empresas: 3 círculos no pátio (mais de um caminhão ao mesmo tempo). Aparecem as cargas que saem dessa empresa. Carreta: aparece carregada no pátio. Caminhão rígido: carrega ali mesmo (empilhadeira / máquina).
- Empresas com areia e brita (mineradora, pedreira, porto, distrito industrial, siderúrgica...) mostram montes; todas mostram pilhas de paletes. Caçamba só pega carga onde tem monte.
- Os círculos somem enquanto há um trabalho. A lista de trabalhos saiu do menu; em Opções ficou "Encerrar trabalho" (pergunta se tem certeza).

## Atualização 152 — vidros originais de volta, lixeira na garagem, menu ⋮
- Vidro do próprio modelo de volta: G8 1200, Invictus 1200, Spectrum Road, G8 1800 DD, Invictus DD. Viaggio 800: só o para-brisa novo. 3 eixos (New Road N10 380 14,5 m): laterais e para-brisa novos, sem a mancha no teto e sem o vidro traseiro novo. As marcações ficam guardadas (VIDROS_USO) para religar quando quiser.
- Lixeira: veículo na lixeira sai da garagem dos jogadores; quem pagou recebe o valor de volta. Precisa rodar uma vez no Supabase o arquivo banco/atualizacao_9.sql (sem ele, o veículo só some da lista do jogo).
- Menu ⋮ (ao lado da câmera): ligar/desligar motor, porta, bagageiros, caçamba/baú/guardas dos caminhões e portas da carreta baú. Os botões do meio da tela ficaram só para abastecer, oficina, engatar e outros avisos.
- Mancha na traseira do G8 1200: vem da textura do próprio modelo (não é do jogo).

## Atualização 152b — traseira do G8 1200 sem manchas
- A traseira do G8 1200 tinha a lataria em "degraus" (modelo feito por IA): várias faces apontavam para baixo e pegavam a cor do chão (manchas esverdeadas). O jogo agora suaviza o sombreado nos últimos 90 cm do ônibus (NORMAIS_SUAVES). Formato e textura não mudam; os arquivos .glb continuam os originais.

## Atualização 153 — comandos e direção
- Rádio 📻 e voz 🎙 sempre na tela, embaixo entre o volante e os pedais (fora de uma sala online ficam apagados e avisam).
- Seta desliga sozinha depois de completar a curva. Seta e alerta: um por vez (ligar o alerta apaga a seta e vice-versa).
- Buzina também acima do volante (📯 BUZINA), além do meio do volante.
- Freio motor: botão F.MOTOR acima dos pedais (tecla V). Ligado, segura o veículo ao soltar o acelerador (mais forte com giro alto) e toca o som de redução. Aparece "FREIO MOTOR" no painel.
- Parado sem acelerar o veículo não sai andando (só desce sozinho em ladeira forte).
- Arrancada e ganho de velocidade mais lentos (veículo pesado).
- Poeira das estradas de terra sai de baixo dos pneus do último eixo; atrás dos dianteiros fica bem fraca. Spray da pista molhada também sai do último eixo.

## Atualização 154 — Paradiso G6 (exclusivo)
- O antigo "Rodoviário 03" virou o **Paradiso G6 (exclusivo)**: modelo novo com cabine interior completa.
- Arquivos: `modelos/onibus/rodoviario_03.glb` (completo) e `rodoviario_03_leve.glb` (só exterior, usado na vitrine e para os ônibus dos outros).
- Skins próprias em `modelos/onibus/g6_skins/` (224 skins, lista em `skins.json`). O G6 não aceita pinturas nem logos dos outros modelos; na garagem aparece a galeria de skins dele, e a escolha vai para os outros jogadores online.
- Rodas do jogo adicionadas (o modelo veio sem rodas), vidros fumê escuros com o interior visível e farol de lente clara.
- Portas e bagageiros ainda não abrem: falta a marcação no molde.
- Esta atualização vem em vários pacotes (o jogo + 4 de skins). Suba **todos**.

## Atualização 155 — G7 Paradiso 1200 (O500RS e O500RSD) e G6 1200 Scania K380
- **G7 Paradiso 1200 O500RS** (2 eixos) entra no lugar do New Road N10 360 (`rodoviario_2e`). **G7 Paradiso 1200 O500RSD** (3 eixos) entra no lugar do New Road N10 380 (`rodoviario_3e`). **Paradiso G6 1200 Scania K380** é novo (`rodoviario_g6_k380`).
- Os três são exclusivos: só as skins próprias (`modelos/onibus/g7_skins/` e `k380_skins/`), sem pintura/logo dos outros, sem placa do jogo (o modelo já tem).
- As peças animadas do próprio modelo funcionam no jogo: porta, bagageiros, tampa do motor, porta do banheiro, janela do motorista e limpadores. Botões novos no menu ⋮: tampa do motor, janela do motorista, porta do banheiro, cortinas e limpador.
- Rodas do próprio modelo (com a roda de aço das skins que usam). No K380, "Roda alternativa" é um botão à parte na galeria.
- Paradiso G6 (exclusivo): porta recortada pela marcação.
- Os modelos exclusivos agora têm versão no endereço do arquivo: o celular baixa o modelo novo em vez de usar o antigo guardado.
- Vem em 3 pacotes (155, 155b, 155c). Suba **todos**.

## Atualização 156 — porta do G6 mostrando o interior e bagageiros do K380
- Paradiso G6 (exclusivo): a porta agora leva junto o forro de dentro, e o vão mostra a cabine e os degraus do próprio modelo (antes aparecia uma caixa cinza que parecia a porta fechada).
- Paradiso G6 1200 Scania K380: 3 bagageiros do lado direito recortados pela marcação; a tampa leva a pintura da skin.
- Só o `index.html` mudou. Se ainda não subiu os pacotes 155, 155b e 155c, suba eles também.

## Atualização 157 — ajustes dos exclusivos
- Paradiso G6: faixas da traseira não tremem mais (estavam brigando com a lataria).
- G7 O500RS/RSD: tampa do motor abre para fora; nomes dos substituídos não voltam mais do catálogo (o nome do código vale para os exclusivos).
- Luzes dos próprios modelos acendem: farol, lanterna, luz de freio, ré, neblina (farol alto) e setas (G7); farol (K380).
- Câmera da cabine mais alta e mais para trás no G7 e no K380; os ajustes de cabine guardados dos ônibus antigos não valem para os exclusivos.
- Suspensão na tela "Pintura e ajustes" dos exclusivos.
- Menu ⋮ abre em colunas, para os lados. Buzina acima das setas; a buzina do centro do volante saiu.
- Vem em 4 pacotes (157, 157b, 157c, 157d). Suba **todos**.

## Atualização 158 — luzes do Paradiso G6
- As lanternas e faróis do G6 (que vinham colados na lataria) foram separados pela cor da textura e agora acendem: farol, lanterna, luz de freio de cima, ré e setas.

## Atualização 159 — bagageiros do K380 nos dois lados, vazados
- Os 3 bagageiros do Paradiso G6 1200 Scania K380 foram espelhados para o lado esquerdo.
- Sem a caixa cinza no vão: a parede de dentro do bagageiro sai no recorte, então com os dois lados abertos dá para ver de um lado ao outro (igual aos G7).
- Só o `index.html` mudou.

## Atualização 160 — Comil Invictus DD (6 chassis), faróis, chuva no para-brisa
- **Comil Invictus DD** em 6 versões exclusivas: Volvo B420R (no lugar do antigo "Dois andares Invictus DD", `dd_invictus`), Volvo B450R, Scania K400 6x2, Scania K440 8x2, Mercedes O500RSD e O500RSDD (`dd_invictus_*`). Skins das pastas _1 e _2 juntas em `modelos/onibus/invdd_*_skins/`.
- Animações do modelo: porta, bagageiros dos dois lados, tampa do motor, portas da cabine, janela, banheiro, divisória do salão, maleiro interno, para-sóis e limpadores. Botões no menu ⋮.
- Luzes do modelo acendem (farol, lanterna, freio, ré, setas). No 8x2 e no RSDD o segundo eixo dianteiro também vira.
- Faróis de todos os exclusivos acendem em branco (antes só reforçavam a textura, quase não aparecia de dia). G7: a lente do farol também acende.
- Janela do motorista aberta: som de fora (motor e chuva) mais alto na cabine.
- Chuva no para-brisa na visão da cabine dos exclusivos; o limpador limpa.
- Para aparecerem na loja online, libere os 5 novos no painel do administrador (Beta/Público).
- Vem em vários pacotes (160 a 160h). Suba **todos**.

## Atualização 161 — bagageiros do G6, lanternas do K380, trânsito e mapa
- Paradiso G6: 6 bagageiros (3 de cada lado, pela marcação), vazados — com os dois lados abertos dá para ver de um lado ao outro.
- K380: lanternas de trás, luz de freio, ré e setas acendem (separadas pela cor da textura).
- O500RS renomeado para **G7 Paradiso 1050 O500RS**.
- NPCs pela metade (ônibus, caminhões, urbanos e carros). Perto do jogador (140 m) nenhum NPC atravessa outro veículo: espera; o "atravessar para destravar" só acontece longe da vista.
- Quebra-molas com tinta que aparece de dia e de noite.
- Placas de trânsito sempre iluminadas.
- Guard-rail: a checagem de "tem estrada aqui" agora mede até o trecho da estrada (antes só até os pontos, e em reta comprida o guard-rail fechava entradas); folga maior na boca das entradas.

## Atualização 162 — retrovisores, chuva no vidro e piscas do Invictus DD
- Retrovisores dos exclusivos funcionam na visão da cabine: o vidro do espelho do modelo mostra uma câmera virada para trás (um espelho por quadro, imagem pequena para não pesar).
- Chuva no para-brisa dos exclusivos agora fica no vidro (gotas que se juntam e escorrem; andando, o vento empurra); o limpador varre.
- Invictus DD: o pisca traseiro acende na lente branca (a mesma da ré), em âmbar; a parte âmbar de baixo não pisca mais.
- Vem em 7 pacotes (162 a 162g). Suba **todos**.

## Atualização 163 — chuva no para-brisa de verdade, NPCs com exclusivos, a pé, embarque com porta aberta, caçamba
- Chuva: as gotas ficam em cima do próprio para-brisa de cada exclusivo (G6, G7 1050/1200, K380, Invictus DD) e o limpador do modelo apaga exatamente por onde passa.
- NPCs usam os exclusivos com uma skin sorteada entre as do modelo (às vezes com a roda alternativa no K380).
- A pé: o joystick aponta para onde andar em relação à câmera; o boneco vira na hora, anda e corre um pouco mais rápido; a câmera não gira junto e volta para trás dele sozinha.
- Viagens de ônibus: os passageiros só embarcam/desembarcam com a porta aberta; as malas só com os bagageiros abertos (ônibus com bagageiro que abre). Nos pontos de ônibus urbano, também precisa abrir a porta.
- Caçamba: bascular a caçamba carregada fora do ponto de entrega derruba a carga no chão (some em 6 s) e a entrega é perdida. (Baú e carga seca já pediam portas/guardas abertas para carregar e descarregar.)

## Atualização 164 — Modo Rua (editor do mapa), placas sem estourar, luz do farol no chão
- **Modo Rua** (☰ → Administrador → 🛣 Modo Rua): câmera livre sem veículo (arrastar move, pinça dá zoom e gira, "De cima", "Altura do motorista"); teleporte tocando no 🗺 Mapa ou pela lista "Ir para…" (cidades, rodoviárias, postos, empresas e lugares salvos ⭐).
  - Placas: põe tocando no chão (vira para a câmera); escolher (✋) uma placa existente — inclusive as que o jogo pôs sozinho — e arrastar, mover com setas (5 cm ou 50 cm), girar (5°/15° ou virar para a câmera), subir/descer altura, um ou dois postes, trocar tipo, apagar.
  - Novas placas: seta de curva (direita/esquerda), rotatória. "Setas de curva": cada toque na beira da curva põe uma seta virada para quem chega.
  - Pinturas rentes ao asfalto, com luz própria: linha contínua amarela (simples/dupla), tracejada branca/amarela, linha de bordo, linha de parada, faixa de pedestre, área zebrada, setas (em frente, direita, esquerda, em frente+direita/esquerda, retorno).
  - 💾 Salvar para todos (Supabase: `ajustes` `_placas` e `_rua`); fica guardado também no aparelho para quando estiver sem internet.
  - Ao sair: levar o seu veículo para o lugar da câmera ou voltar para onde estava.
- Placas com luz própria que não estoura quando o farol bate.
- A luz do farol e dos postes no chão não passa mais por cima das rodas.

## Atualização 165 — pisca dos exclusivos
- As setas dos modelos exclusivos acendem em âmbar forte (antes usavam a textura da peça, que em alguns modelos era a da lanterna apagada e quase não aparecia).

## Atualização 166 — motor funcionando (G7 e Invictus DD) e gotas mais finas
- G7 1050/1200 e Invictus DD (6): polias e hélice do radiador separadas no modelo; com o motor ligado giram em marcha lenta e aceleram junto com o giro do motor; a textura das correias corre; o bloco do motor treme de leve ligado (mais na lenta). Desligado, tudo para devagar.
- Chuva no para-brisa: gotas menores, mais claras e transparentes (sem anel escuro), mais numerosas, e trilhas mais finas.
- Vem em 9 pacotes (166 a 166i). Suba **todos**.

## Atualização 167 — Modo Rua: pintura mais fácil
- Seta, faixa zebrada, faixa de pedestre e linha de parada: **um toque** cria já alinhado à rua (seta no sentido para longe da câmera; pedestre/parada atravessando a pista).
- Toque numa pintura (ferramenta Mover) para selecionar: arrastar com o dedo, setas 5 cm/50 cm, girar 5°/15°/90°, 📐 Alinhar à rua, ↔ Inverter sentido, mais comprida/curta.
- Zebrada: mais larga/estreita e ⤡ Virar listras.

## Atualização 168 — Modo Rua: zebrado de canalização e asfalto
- Pintura nova "Zebrado de canalização (bifurcação)": toque nos cantos (3 ou mais) e ✔ Concluir. Cantos arrastáveis, listras giram (±15°), mais juntas/afastadas, virar listras.
- Ferramenta 🛣 Asfalto:
  - ✋ Puxar/remodelar: toque numa rua; bolinhas azuis arrastam, amarelas criam ponto; largura, curva mais aberta/fechada, voltar ao original.
  - 🩹 Remendo: área de asfalto por baixo das ruas para tapar falhas.
  - ➕ Rua nova: 8, 14 ou 20 m, com faixas.
- Salva junto com placas/pinturas (para todos). Guard-rail, postes e árvores em volta, GPS e trânsito NPC seguem o asfalto novo quando o jogo é reaberto (ruas novas ficam fora do GPS/NPC).
- Não editáveis: rotatórias, alças, pontes, serras e pistas elevadas.

## Atualização 169 — Baixar APK
- Botão "📥 Baixar APK (Android)" ao lado de "Instalar no celular": aparece só no Android, fora do app, e só se existir `app/SimulaBr.apk` no site.
- O service worker não guarda cópia do APK (baixa direto).
- Para publicar o APK: gere no PWABuilder, renomeie para `SimulaBr.apk` e ponha na pasta `app/`.

## Atualização 204 — Optimus, setas, rodoviária, chuva na cabine e luz à noite (19/12)
- 4 ônibus novos: Optimus 1052 (2 eixos), Optimus 1202 (2 eixos), Optimus LD 1500 (4 eixos) e Optimus DD (4 eixos), com versão leve. Pneus do jogo por cima (sobra do pneu do modelo some), faróis, lanternas, ré, freio alto e setas pelas peças do arquivo. No online aparecem depois de liberar no painel admin (beta/público).
- Setas: o lado agora vem da posição real da peça. Corrige as setas laterais trocadas no Busscar 3 eixos, Irizar i6, Audace 1050 e Paradiso G6 DD.
- Rodoviária: o círculo verde vale quando estiver debaixo do ônibus, em qualquer parte dele; a baia (embarque/desembarque) é medida pelo meio da carroceria (nos modelos novos a origem fica no eixo de trás e o jogo achava que você estava fora).
- Placas de velocidade, marcos de km, placas laterais e sinais não vão mais em cima de ponte (pista elevada ou ponte de rio) — tirava a placa do meio da mureta.
- Gotas no para-brisa da cabine aparecem à noite (refletem a luz da rua).
- Noite: manchas de luz dos postes mais fortes e por cima do asfalto; luz nas baias e no pátio das rodoviárias e no pátio das empresas; 3 luzes reais perto da câmera no gráfico baixo (antes 2).

## Atualização 205 — ar-condicionado e retrovisores (19/12)
- ❄ Ar-condicionado no menu ⋮ de todos os ônibus (liga/desliga, fica salvo). Funciona com o motor ligado: som de ligar, som contínuo em laço e som de desligar (sons/ar_liga.mp3, ar_loop.mp3, ar_desliga.mp3, recortados do arquivo enviado). Mais alto na cabine. Não muda nada na direção e não entra na lista de sons do veículo.
- Retrovisores da cabine do jogo: a câmera do espelho fica do lado de fora da lataria e mira para trás, levemente para fora — mostra a lateral do ônibus na borda de dentro e a rua (antes, em ônibus de frente arredondada, mostrava o interior pelo para-brisa).
- Inclui tudo da Atualização 204.

## Atualização 206 — luz da noite na lataria, lanternas, tempestade que viaja, raios e trovões (19/12)
- Noite em cidade/rodoviária/pátio: a luz geral sobe um pouco e fica amarelada conforme a quantidade de postes perto; as luzes reais ficam nos postes mais perto do SEU veículo (ilumina o lado da lataria virado para o poste).
- Lanternas e freio: lente vermelha pura (não usa mais a textura da lanterna apagada), brilho em volta mais forte à noite e mancha vermelha no chão atrás do veículo (mais forte no freio). Vale para NPCs.
- Pista molhada: o pisca e o pisca-alerta também aparecem refletidos.
- Tempestade que viaja pelo mapa: nuvem escura com cortina de chuva que anda (25–45 km/h); só chove dentro dela; de longe dá para ver e ir até ela. O botão "Chuva" nas opções continua ligando/desligando à mão por alguns minutos.
- Raios caem dentro da tempestade em lugares aleatórios, perto ou longe: perto o céu e o chão piscam forte e o raio aparece; longe só o clarão nas nuvens. O trovão chega depois, pela distância (sons/trovao_perto_1..3.mp3 e trovao_longe_1..5.mp3, recortados dos arquivos enviados; mais abafado na cabine).
- Trovão perto faz o celular tremer (menos dentro da cabine) — funciona no Android; o iPhone não deixa site vibrar.
- Com chuva, o céu fica cinza junto com a neblina.

## Atualização 207 — Optimus: lanternas e pneu antigo (19/12)
- Optimus: brilho das lanternas, piscas e faróis colocado em cima das peças de verdade (antes ficava mais baixo e para dentro); lanterna com o farol aceso mais forte (vale para todos os modelos com lanterna separada).
- Optimus: o pneu antigo do modelo sai por inteiro (a parte de cima aparecia no vão da roda quando a carroceria balança ao frear ou arrancar). Só nos Optimus — no Busscar 3 eixos esse corte comia o arco da lataria.

## Atualização 208 (19/12)
- Juntado com o index da outra conversa: Optimus com medidas, lanternas e portas/bagageiros marcados (PORTAS_CFG), correção da luz de ré.
- Ar-condicionado com 3 sons (ar2_liga, ar2_loop, ar2_desliga) e transição suave; mais alto fora do ônibus, bem baixo na cabine.
- Tempestade com cara de nuvem (base escura, torres, bigorna clara) e cortina de chuva cinza-clara como névoa.
- Relâmpago por distância: longe só pisca a nuvem e o raio desenha nela; clarão geral só perto.
- Chuva gradual ao se aproximar da tempestade.
- Inclui a 207 (lâmpadas Optimus, remoção do pneu antigo).

## Atualização 209 (19/12)
- Estrada da Mineradora (BH): o morro da serra da BR-381 agora abre espaço para a estrada de terra; sem bloqueio invisível e sem guard-rail fechando a entrada.
- Pontes sobre rios (treliça, arco, viga, baixa): a estrutura segue a curva da pista (ponte da BR-050 em Brasília).
- Placas: nenhuma placa fica em cima ou encostada em ponte/viaduto de qualquer estrada; placas de distância recuam para antes da ponte (ex.: "Parada Bandeirante 700 m" no trevo de Santos).

## Atualização 210 (19/12)
- Vidros embaçados: com o ar ligado em tempo úmido (chuva, depois da chuva, madrugada) as janelas laterais embaçam por fora, com gotas e escorridos, ainda dando para ver através; o para-brisa (desembaçador) só fica úmido na chuva e o limpador tira por alguns segundos. Ar desligado na chuva: embaça por dentro. Desligando o ar, some em ~5 s.
- Skins nos NPCs: painel → Pintura → Skins → botão "🚌 NPC". Cada NPC do modelo sorteia uma das skins marcadas (precisa rodar banco/atualizacao_10.sql). Vale para modelos com skin no molde.
- Painel: botão "🗑 Copiar lixeira (para o Claude)" copia a lista da lixeira com nomes, ids e arquivos.
- Robô: pacote com remover.txt (um caminho por linha) apaga esses arquivos do repositório (só modelos/, sons/, skins_oficiais/, texturas/, midia/). O arquivo do robô (.github/workflows/separar-pacote.yml) precisa ser trocado à mão no GitHub.
- Optimus DD aparece em "Dois andares" e tem a lotação de dois andares.

## Atualização 211 (19/12)
- Pontes e viadutos: altura da pista suavizada pela distância (os pontos da pista tinham degraus pequenos): subida e descida contínuas, sem tremer. Aceleração vertical nas alças caiu de ~6–10 m/s² para <1 m/s².
- Camadas de altura: o veículo só passa para outra pista elevada quando está dentro dela; no chão de uma alça, o chão vale como camada. Antes, nas saídas em trombeta, o ônibus "subia" na alça vizinha e despencava (tranco/batida).
- Baia: o ajuste automático que puxava e girava o ônibus parado foi desligado.

## Atualização 212 (19/12)
- Rodoviárias das cidades (12: Campinas, Ribeirão Preto, Uberlândia, Goiânia, BH, Macaé, Vitória, Santos, Curitiba, Niterói, Rio e Brasília) no formato da planta:
  ilha central = prédio principal com baias em dente de serra (norte: desembarque preferencial D1–D5; sul: embarque preferencial 1–5),
  pista de mão única em volta (sentido horário), muro na frente, entrada única com cancela (noroeste) e saída única com cancela (nordeste).
  As cancelas só abrem no sentido delas (braço baixado bloqueia). Prédios da rodoviária nas laterais e no fundo (terminal de passageiros, táxi, estacionamento).
- "Aguarde": nas laterais não cabe um ônibus esperando e outro passando, então as vagas de espera ficam na beira de fora da pista do sul.
- NPCs: entram pela cancela, desembarcam no lado norte, seguem a mão única até o embarque (ou esperam no Aguarde) e saem pela cancela de saída.
- Pendente (213): São Paulo maior com duas ilhas; Rio e Brasília maiores que as outras.

## Atualização 213 (19/12)
- Avisos (ex.: "Combustível acabando") menores, mais transparentes e logo abaixo da faixa do trabalho no topo; aviso repetido não pisca de novo.
- Vidro fumê nos ônibus: de longe escuro (quase não se vê dentro); a uns 2–3 m da câmera clareia e dá para ver através. Funciona junto com o embaçado do ar.
- Rio (Novo Rio) e Brasília (Plano Piloto) maiores: ocupam 2×2 quarteirões, ilha de 100 m com 12 vagas de desembarque e 12 de embarque, "Aguarde" nas laterais (como na planta) e alas do prédio dos dois lados.
- Dentro das rodoviárias não aparece mais a pintura das ruas da cidade (faixas e faixas de pedestre).
- Pendente (214): São Paulo (Tietê) maior com duas ilhas.

## Atualização 214 (19/12)
- São Paulo (Terminal Tietê) no formato da planta, maior e com DUAS ilhas: ilha A e ilha B (prédios de concreto com brises), 11 vagas por face
  (D = desembarque no norte de cada ilha, embarque no sul), pista do meio entre as ilhas, mão única, Aguarde no sul, entrada e saída com cancela pela rua do Metrô.
  Os NPCs de São Paulo agora usam o mesmo sistema das outras rodoviárias (chegam, desembarcam, embarcam nas duas ilhas, saem). O sistema antigo de NPC do Tietê foi desligado.
- Acesso pela avenida em todas as rodoviárias: canteiro central na frente com abertura só na entrada e na saída; faixa de acesso pintada (setas e "RODOVIÁRIA")
  para quem vem na mão oposta virar na entrada. No Tietê, os pilares do Metrô na frente da entrada e da saída foram tirados.
- Ônibus parados do início do jogo saíram do pátio antigo do Tietê (agora ficam no pátio do Depósito).

## Atualização 215 (20/12)
- Entrada das rodoviárias: a guarita da cancela atrapalhava quem vinha pela mão do lado da rodoviária (virando à direita, o ônibus batia nela na esquina). A guarita passou para o lado do muro e o braço abre para fora; a entrada ficou mais larga (o muro encurtou).
  Testado entrando pelos dois sentidos da avenida (virando à direita e à esquerda) em Campinas, BH, Rio e São Paulo.
- Cancelas abrem antes (mais longe) e não fecham em cima de quem dá uma leve ré; continuam só no sentido delas.
- São Paulo: saiu a cerca do pátio antigo do Tietê, que atravessava as pistas laterais e a do fundo.
- Primeira e última vaga de cada lado não ficam mais bloqueadas pela ponta da ilha.
- Faixas brancas das vagas no sentido certo (estavam atravessadas).
- NPC parado nas vagas: recebe o modelo de verdade quando termina de carregar (antes ficava o ônibus de caixa); enquanto carrega fica escondido e não bate.

## Atualização 216 (20/12)
- Optimus 1052, 1202, LD 1500 e DD: lataria remapeada para o molde padrão (lado esquerdo, lado direito, teto, frente, traseira e peças escondidas), igual ao Busscar. A pintura original foi redesenhada nesse formato.
- Os quatro agora aceitam skins (Baixar molde → pintar → enviar), skins oficiais e skins de NPC.
- GLBs novos (completo e _leve) dos quatro modelos; `mv` 3 para o celular baixar de novo.

## Atualização 217 (20/12)
- Vidros (para-brisa e janelas) quase pretos por fora, com reflexo: não mostram mais o interior vazio. Na câmera da cabine o vidro do seu ônibus continua transparente.
- SP-150 (Via Anchieta, ponte indo para Santos): a curva em "S" e a rampa eram curtas e íngremes demais (curva de raio ~24 m, rampa de ~23%) e o ônibus agarrava. Agora a serra sobe e desce com no máximo ~9% e curvas de raio 50 m ou mais.
- Rodoviárias: cada baia agora é desenhada com contorno completo (laterais, fundo e linha da guia), como na planta, no lugar das duas faixas soltas.
- NPCs entram até o fim da baia: param com a frente na guia, alinhados (antes paravam uns 3,5 m antes, meio tortos).
- Som do ar-condicionado mais alto do lado de fora; novo controle no painel do Administrador (0–200%, salvo no aparelho). Dentro da cabine não mudou.

## Atualização 218 (20/12)
- Baias das rodoviárias já aparecem desenhadas por inteiro de longe: o contorno das baias agora também fica pintado numa textura do chão (com mipmap), então as linhas não somem mais em pedaços à distância nem "vão se formando" quando o ônibus chega perto. De perto continuam as linhas nítidas por cima.

## Atualização 219 (20/12)
- Rodoviárias: sem os "dentes" da ilha (nem desenho nem colisão). A beira da ilha é reta e a baia é só pintura: passar por cima das linhas não bate mais (o impacto vinha dos sólidos dos dentes, que ficavam bem em cima das linhas).
- A baia em que o seu ônibus está acende: vermelha enquanto fora de posição, verde quando está certinho dentro (mesma regra que libera embarque e desembarque).
- Vidro adesivado nas skins (12 modelos com molde): onde a skin pinta por cima do vidro traseiro ou das laterais, aparece um adesivo fosco, como o perfurado de verdade. O jogo calcula sozinho onde cada vidro fica no molde a partir da lataria. Vidro deixado igual ao molde, ou pintado de preto/cinza escuro, continua vidro. Para-brisa e janelas da cabine nunca recebem. Da câmera da cabine o adesivo do seu ônibus não aparece (dá para ver através).

## Atualização 220 (20/12)
- Vidro adesivado também nas skins feitas no molde de 5 vistas (o "LADO ESQUERDO / FRENTE / LADO DIREITO / TRASEIRA / TETO"): ao enviar, o desenho das vistas agora também é passado para os vidros traseiro e laterais (antes só ia para a lataria, por isso o adesivo não aparecia). Skins já enviadas por esse molde precisam ser enviadas de novo.

## Atualização 221 (20/12)
- Rodoviárias: as viagens só aparecem com o ônibus parado e certinho dentro da baia (contorno verde: no máximo 1 m para o lado e pouco torto). Passar devagar por cima da baia ou parar torto não abre mais o menu. Nas rodoviárias novas o círculo verde saiu (quem indica é o contorno da baia). Aviso do topo atualizado.
- Setas trocadas: nas lanternas colocadas pelo painel (Peças: lanternas), o lado da seta agora vem de onde a peça está de verdade (esquerda/direita), não do espelho. Corrige qualquer veículo em que a peça foi posicionada do lado direito e piscava com a seta da esquerda.

## Atualização 222 (20/12)
- G8 1200 3 eixos: vidros recortados da lataria pelo molde marcado (janelas, para-brisa, vidros da cabine e da porta). Agora são vidro de verdade (fumê, reflexo, transparente da cabine, embaçado do ar) e a pintura não cobre mais as janelas.
- G8 1200 3 eixos: faróis, lanternas/freio, ré e setas recortados e funcionando (lentes acendem). Setas laterais, das lanternas e o tom laranja ao lado dos faróis piscam do lado certo.
- GLB novo (completo e _leve); mv 2.

## Atualização 223 (20/12)
- "Rodoviário Busscar 3 eixos" renomeado para "Rodoviário Busscar Vissta Buss 380 Elegance" (mesmo veículo e mesmo código; skins mantidas).
- Elegance 380 antigo substituído pelo Busscar Vissta Buss 400 (6x2), mesmo código (quem tinha o Elegance passa a ter o 400): 14,0 × 2,60 × 3,95 m, rodas separadas (giram e esterçam; eixo de apoio esterça como no G8).
- Novo: Busscar Vissta Buss 345 (2 eixos), 13,2 × 2,60 × 3,70 m, rodas separadas. Preço/XP/visibilidade: ajustar no painel.
- Removidas as configurações antigas de porta e vidro do Elegance (eram do modelo antigo).

## Atualização 224 · 20/12 — Vissta Buss 400 e 345 completos
- Vidros, para-brisa, faróis, lanternas/freio, setas e ré (400) recortados dos moldes marcados e funcionando (vidro escuro por fora, transparente na cabine).
- Porta dianteira (desliza) e bagageiros dos dois lados (sobem) recortados das marcações: 400 e 345 com 4 bagageiros por lado.
- Lataria convertida para molde padrão: os dois aceitam skin (molde baixável no jogo), com adesivo nos vidros laterais e traseiro.
- Luzinhas laterais que ficavam dentro de um bagageiro passaram a fazer parte da folha (sobem junto).

## Atualização 225 · 20/12 — G8 1200 com skin
- Lataria do G8 1200 (15 texturas da Tripo + a folha da porta antiga) juntada numa só e convertida para o molde padrão: aceita skin.
- Vidros, luzes, porta e bagageiros da 222 continuam iguais (a porta continua recortada pelo PORTAS_CFG).
- Lataria reduzida para 560 mil triângulos (completo) e 250 mil (leve) para caber no pacote.

## Atualização 226 · 20/12 — nomes e ônibus trocados aparecem na hora
- Loja/garagem: o nome do veículo vem sempre do jogo (o do Supabase era só o do cadastro e ficava velho quando renomeávamos).
- sw.js: arquivo pesado com versão nova (?v= diferente da cópia do aparelho) é baixado na hora; a cópia velha só é usada sem internet. Com a mesma versão continua abrindo da cópia.

## Atualização 227 · 21/12 — vidro com skin sem chuvisco + vidros novos do 400/345
- Ônibus com skin: os vidros de trás da cabine (laterais e traseiro) viram "lataria de vidro" — uma camada só, opaca, preta brilhante onde a skin não pinta e com a pintura onde pinta. O vidro de verdade dessas janelas é retirado só nesse ônibus (vadFiltra), então não existe mais briga de profundidade (chuvisco). Cabine do motorista e para-brisa continuam vidro de verdade.
- Vissta Buss 400 e 345: vidros recortados de novo com as áreas maiores marcadas pelo usuário (luzes, porta e bagageiros iguais). mv 4 e 3.

## Atualização 228 · 21/12 — vidro-lataria sem tremer
- Máscara da skin no vidro: agora tudo que não é janela escura (preto/cinza) conta como pintura — a pintura cola no vidro igual na lataria (antes, pintura parecida com o molde virava "vidro" e piscava).
- A camada de vidro-lataria fica na frente da lataria que ocupa o mesmo lugar (modelos com a janela traseira pintada na lataria, ex.: Vissta 380 Elegance) e o vidro que sobra fica atrás dela.
- Entram todos os pedaços de vidro de trás da cabine (bordas, quinas e faces de malha invertida).

## Atualização 229 · 21/12 — skin só na lataria
- A pintura da skin nos vidros (adesivo / vidro-lataria) foi desligada (VAD_OFF=true em vidroAdesivo). Os vidros ficam sempre vidro escuro; a skin pinta só a lataria. O código ficou no arquivo, desligado.

## Atualização 230 · 21/12 — vidro nunca pega pintura
- Todo vidro fumê ganha polygonOffset (-2,-8): sempre aparece na frente da lataria que está no mesmo lugar (modelos com a janela desenhada na lataria, ex.: Vissta 380 Elegance). A pintura da skin por baixo fica escondida e não pisca.

## Atualização 231 · 21/12 — molde de vidros (Vissta 400, Vissta 345, G8 1200)
- O nó "vidro" desses três ganhou coordenadas próprias (TEXCOORD_0) no mesmo desenho do molde da lataria (vistas L, R, F, B, T) — script /home/claude/vg/vidro_uv.py. prof.vidroMolde:true.
- Pintura dos vidros = imagem à parte no Storage, ao lado da skin: <caminho da skin>_vidros.png. Aplicada no próprio vidro (vgMat): cor do "vidro vazio" (rgb 32,38,46) = vidro fumê; o resto = pintura opaca com brilho de vidro. Sem camada extra, sem disputa de profundidade.
- Tela da skin: "⬇ Baixar molde dos vidros" (gerado no jogo: lataria apagada + áreas dos vidros contornadas) e "🪟 Enviar vidros" (vai para a skin escolhida; só o autor da skin, ou admin nas oficiais). Prévia no ônibus antes de enviar.
- Na cabine, o vidro pintado do próprio ônibus não escreve profundidade (não esconde o que está lá fora).

## Atualização 232 · 21/12 — o vidro lê a própria skin
- Sai o molde de vidros separado da 231 (travava no celular ao desenhar). Agora, nos ônibus com prof.vidroMolde (Vissta 400, 345, G8 1200), o próprio vidro lê a skin crua da lataria: as janelas caem nos "buracos" do molde.
- Vazio = escuro/cinza sem cor (o buraco do molde, ou janela pintada de preto) → vidro fumê. Com cor/claro → pintura opaca no vidro. Vale também para skins de 5 lados (camProjetar já leva as janelas).

## Atualização 233 · 22/12 — vidro pintável em mais 12 ônibus
- Recorte com os moldes verdes do usuário (classificação no navegador com profundidade) + vidro com coordenadas do molde da lataria, achadas por ajuste exato (afim por vista) nas próprias coordenadas da lataria: /home/claude/vg/glass_cut.py, fitview.py.
- Lataria que estava embaixo do vidro foi retirada (sem duas camadas no mesmo lugar).
- prof.vidroMolde:true e mv+1 em: G7 1800 LD, Paradiso G6 DD, G8 1800 LD, Vissta 365, G8 1200 (de novo), Viaggio 1050, Irizar i6, Optimus 1052, 1202, DD, Vissta 380 Elegance, Audace 1050.

## Atualização 234 · 22/12 — vidro pintável no Optimus LD 1500, Spectrum Road, Invictus 1200 e Tribus 2
- Optimus LD 1500: mesmo recorte da 233.
- Spectrum Road, Invictus 1200 e Tecnus Tribus 2: lataria convertida para o molde padrão (skinMolde, convert.py + molde2.py com cor da superfície mais próxima), vidro recortado das marcações verdes + vidro antigo, com coordenadas do molde (vidro_uv.py). Skins antigas desses três (planta/5 lados antigos) não encaixam mais: refazer no molde novo.
- Spectrum: modelo era muito simples (8 mil triângulos); foi subdividido antes de recortar.

## Atualização 239 · 31/12 — cabines novas (G7 nos rodoviários, Meteor nos caminhões)
- `modelos/cabines/cabine_g7.glb`: 1ª pessoa de todos os rodoviários e dois andares que não são exclusivos. `modelos/cabines/cabine_meteor.glb`: 1ª pessoa dos caminhões sem interior próprio. Exclusivos, urbanos, vans, Hino e Delivery continuam com a cabine deles.
- Código: módulo `CAB3` no index.html (materiais, telas, limpador, chuva, espelhos, câmera de ré). Uma cabine de cada tipo fica montada e passa para o veículo ativo. Texturas de interior desenhadas por código (não há imagem para baixar). Voltar às antigas: `CAB3_ON=false` (os arquivos antigos continuam em modelos/cabines).
- Funciona: volante, pedais, câmbio, freio de mão, alavanca de seta, relógios, letreiro/rádio, relógio, limpador que limpa as gotas, vidro embaçado, retrovisores, câmera de ré no painel com linhas-guia e distância do obstáculo (com carreta, a câmera vai na traseira do último implemento e as linhas ficam retas).
- Retrovisor na cor do veículo: o jogo fotografa o retrovisor do próprio veículo (com pintura ou skin) e usa a cor que mais aparece.
- Ajuste de cabine do administrador: chave nova `cab3` em cada veículo; os ajustes da cabine antiga ficam guardados em `cab2`/`cab`.
- Créditos novos no menu (CC-BY-4.0): SquielOFICIAL (G7) e r730r620 (Meteor).

## Atualização 240 · 31/12 — porta e janela da cabine
- Porta dos passageiros abre por dentro junto com a de fora (mesmo botão). Janela do motorista desliza (menu ⋮) e pode ficar aberta andando: a trava "Feche as portas para andar" não conta mais a janela, inclusive nos exclusivos.
- O pacote da 240 traz tudo da 239.

## Atualização 241 · 31/12 — braço da porta na cabine
- Cabine G7: a folha da porta é levada pelo braço amarelo (nó `braco_porta`, gira no poste); a barra e o suporte vão presos na folha.
- O pacote da 241 traz tudo da 239 e da 240.

## Atualização 242 · 31/12 — cabine vista pela porta (portal) e vidro da porta do G8 1200
- Por fora, com a porta da frente aberta, o vão mostra a cabine nova lá dentro (escada, poste, poltrona, painel). O desenho só existe dentro do vão: nada passa dos limites do ônibus, de nenhum ângulo.
- Vale para o SEU ônibus, até 60 m da câmera, nos 12 com porta que abre: G8 1200, Invictus 1200, Viaggio 800, New Road 380, DD G8 1800, G7 LD, G8 LD, Busscar 365, Optimus 1052, 1202, LD 1500 e DD. Ônibus dos outros jogadores e do trânsito continuam com a escada simples.
- O braço amarelo sai junto com a porta por fora. Código: `CAB3.fora`, `portalLiga`, `portalSai`.
- G8 1200: a faixa azulada no vidro da porta e o letreiro cortado viraram vidro, e as frestas foram fechadas (`VIDRO_FALTA`).
- Lanterna que pega na porta (G7 LD, Busscar 365) agora abre junto com ela; antes ficava solta no vão e deixava um buraco na folha.

## Atualização 243 · 31/12 — ônibus preso na rodoviária e setas trocadas
- Encostar devagar (até ~14 km/h) em muro, quina ou poste não trava mais o veículo: ele desliza (`desliza`, `foraDe`). Batida forte continua igual.
- Rodoviárias menores (todas, menos São Paulo, Rio e Brasília): a ponta da calçada da plataforma não é mais parede; a passagem lateral foi de 5,8 m para 7,2 m.
- Placas automáticas (PARE, lombada) não aparecem mais dentro do pátio das rodoviárias.
- Setas: o lado vem da posição de cada pedaço da luz (`setaLados`). O Viaggio G7 1050 estava trocado.

## Atualização 244 · 01/01/2027 — desenho das luzes (família G8)
- G8 1200, G8 LD e DD G8 1800: faróis e lanternas acendem pelo desenho (filetes de LED e focos), não mais pela peça inteira. Seta corre de fora para dentro; farol alto acende o terceiro foco; freio acende a barra acima da grade.
- Código: `LUZDES` (pontos de cada modelo), `luzDesMonta`, `luzDesPoe`, `luzDesSync`. Para outro modelo, basta acrescentar a entrada em `LUZDES`.
- Nesses modelos, o clarão (painel 💡 luzes) e as peças de farol/lanterna do painel não entram por cima do desenho; peças laterais, vidros e tampas continuam.

## Atualização 245 · 01/01/2027 — painel de peças e luzes do G7 LD e do Viaggio 1050
- Corrigido: o ✖ do painel 🔧 Peças não fechava (erro da 244 em `refazLant`, que também impedia refazer as peças de qualquer veículo).
- G7 1800 LD: lanterna em grade de LEDs, ré redonda, seta em fileira de LEDs na base, dois focos no farol, neblina e seta na ponta (`traseiraG7`, `farolG7`).
- Viaggio 1050: desenho da família G8, que é a lente do modelo.

## Atualização 246 · 01/01/2027 — luzes do G7 1050 e G7 1200 (2 e 3 eixos)
- Lanterna acende pela grade de LEDs (antes era a moldura que acendia), ré redonda, seta na fileira da base, farol baixo no foco do meio, alto nos três, neblina com LEDs, filetes do teto e freio embaixo do vidro. Mesmas posições dos LEDs do modelo.

## Atualização 247 · 01/01/2027 — luzes do Comil Invictus e dos Busscar
- Desenho exato das luzes (LEDs, focos, seta, ré, freio, teto) em: Invictus 1200, os 6 Invictus DD, Vissta Buss 345, 365, 380 Elegance e 400.
- `LUZDES`: novo desenho livre `luzPecas` (filete, área, fileira de LEDs, foco) e atalhos `luzZT/luzZF/luzZB/luzTeto/luzFreio/luzHalos`. `limpa:1` apaga restos da peça antiga fora das zonas.
- O fumê das janelas escurecia a lente do farol ("vidro farois") do Invictus DD e do G7 de 2 e 3 eixos: corrigido.
- Trocar de um ônibus com desenho para um sem desenho deixava o desenho antigo preso e o brilho fraco: corrigido.

## Atualização 248 · 01/01/2027 — luzes do Neobus, Audace, Paradiso G6, Master e Optimus
- Desenho exato das luzes em: New Road 380, DD New Road N10, Spectrum Road, Audace 1050, Paradiso G6 DD, G6 1200 K380, G6 exclusivo (`rodoviario_03`), van de passageiros (Master).
- Optimus 1052, 1202, LD 1500 e DD: assinatura própria (`optTras`/`optFrente`): moldura em C, três caudas em leque, seta correndo em pé, sobrancelha com gancho e três garras.
- `luzHA`: posição do clarão calculada pelo próprio desenho, sem atravessar a lataria.

## Atualização 249 · 01/01/2027 — exclusivos, vidros do G8 LD e do Vissta Buss 345
- Exclusivos (`exclusivo`/`cabPropria`): a `paredeInt` (parede escura interna) não é mais criada; ela saía por fora da lataria porque a largura deles conta os retrovisores.
- G8 LD e Vissta Buss 345 (normal e leve): vidro recortado de novo por contorno desenhado; molde com as janelas limpas.
- `skinPad`: preto/cinza-escuro pintado na lataria não é mais confundido com o fundo do molde (traseira preta saía manchada).

## Atualização 250 · 01/01/2027 — G7 1050 O500RS com molde de skin (teste dos exclusivos)
- `rodoviario_2e` (normal e leve): lataria, portas, bagageiros, tampa do motor e retrovisores numa folha só (4096×2048, leve 2048×1024), no desenho dos outros moldes. Saíram as skins próprias (`g7_skins` continua na pasta porque o G7 1200 ainda usa) e as peças que só elas ligavam (rodas de aço, logos).
- Ficha: `skinMolde`, `vidroMolde`, `skinMat:["farbschema_tex1"]` e `vidroPinta:["farbschema_tex7"]` (vidro lateral de fora aceita pintura; para-brisa e janelas da cabine não).
- `exclusivo(def)` agora é só quem ainda usa skins próprias. Cabine, portas e animações seguem pela ficha `exclusivo`/`cabPropria`.

## Atualização 251 · 01/01/2027 — molde de skin em todos os exclusivos
- G7 1200, G6 K380, Paradiso G6 e os 6 Invictus DD: `MOLDEX`/`moldeX()` reendereça a pintura ao abrir o modelo para a folha no desenho padrão (`modelos/onibus/moldes/<id>.webp` e `_leve.webp`). Os .glb não mudam. O G7 1050 continua com o .glb da 250.
- Ônibus com `skinMolde`: camadas, textos e logos salvos no sistema antigo não são mais desenhados (`aplicarLogo0`).
- `skinPad`: nas folhas `moldeX`, o que é escuro no molde fica (janela do banheiro, grades), não é trocado pela cor do lado.
- Invictus DD: a película de dentro não cobre mais a pintura do vidro; a camada de poeira (sujeira) saiu.

## Atualização 252 · 02/01/2027 — luzes dos caminhões e portas da van
- Caminhões com desenho próprio de luz (farol baixo/alto, seta, lanterna, freio e ré), como nos ônibus: 1113, 1518, 1620, 1618, Atego, Actros/4144, Cargo, Scania, Volvo, Volkswagen, Delivery, Hino, Isuzu, Tector, Kenworth. Medidas em `LUZDES` (bloco "252: caminhões").
- A faixa refletiva e as lentes brancas/âmbar da traseira não acendem mais em vermelho.
- Cabines brancas (1518, 1620, 4144, VW): sumiram as manchas pretas serrilhadas em volta do farol (`farolCabLimpa`).
- Van de carga: freio de cima, letreiro e placa acompanham as portas de trás (`vanPortas`, `placaPorta`); placa no encaixe da porta; lado de dentro da porta liso.

## Atualização 253 · 02/01/2027 — Viaggio 800 fora do jogo
- `rodoviario_viaggio_800` entrou na lista `REMOV` (some da loja, da garagem e dos NPCs); os dois arquivos 3D dele (38 MB) saem do repositório. As peças avulsas "G8 Viaggio 800" (faróis, lanternas e vidros do painel) continuam.
- Este pacote traz junto tudo da 252.
- Irizar i6: luzes desenhadas pelas fotos reais (farol, filete de LED que vira seta, lanterna em J, seta, ré, luz do para-choque e freio de cima).

## Atualização 254 · 02/01/2027 — vidro preto com skin
- O vidro com pintura da skin ficava preto quando o efeito de vidro embaçado ligava (ar ligado em tempo úmido). O embaçado por fora saiu; ficou só o de dentro (chuva com o ar desligado), visto na câmera do motorista, e ele mantém a pintura.

## Atualização 255 · 02/01/2027 — Dois andares G8 1800 DD: vidros e molde de skin
- Vidros recortados pela marcação do dono (vermelho), com a skin podendo pintar por cima; parede de dentro atrás do vidro retirada.
- As 71 imagens da lataria viraram uma folha só (4096×2048, leve 2048×1024) no molde padrão, com retrovisores em quadro próprio. Aceita skin.
- Letreiro de LED na frente (`prof.letr`, `letrFora`): mostra o destino da viagem; sem viagem, SIMULABR. Apaga com o ônibus desligado.

## Atualização 256 · 02/01/2027 — Comil Invictus 1050 na largura certa
- `rodoviario_invictus_1200` agora se chama Comil Invictus 1050 (o id continua o mesmo). Largura de 2,95 m para 2,60 m por `prof.escX` / `escLarg()`: encolhe de lado a lado ao abrir o modelo; luzes, portas e vidros acompanham.
- A versão leve carregada junto com o ônibus do jogador passa pelos mesmos consertos do modelo normal.

## Atualização 257 · 02/01/2027 — letreiro de LED em todos os ônibus
- `LETR` guarda o lugar marcado pelo dono em cada frente (44 modelos; o Optimus DD tem dois). Mostra a cidade de destino (rodoviário), ou linha + ponto (urbano); nome comprido corre na tela; ônibus do trânsito mostram uma cidade sorteada.
- Corrigido: o letreiro do G8 DD e o painel da cabine não mostravam o destino da viagem (`letrDest`).

## Atualização 258 · 02/01/2027 — G7 Viaggio 1050 refeito e G6 exclusivo branco
- **G7 Viaggio 1050** (`rodoviario_09`): vidros separados da lataria (marcação em verde), farol, seta, neblina, lanterna, freio e ré próprios, pintura branca sem "FATOR RP" e molde de skin no padrão dos outros (4096 × 2048).
- As skins antigas desse modelo (formato quadrado 2048 × 2048) são convertidas pelo jogo na hora (`skinVelha`), sem reenviar nada.
- **G6 exclusivo** (`rodoviario_03`): a versão leve, usada no trânsito e de longe, não recebia o molde branco e continuava com os logos antigos. Corrigido em `aiLeve`; vale para todos os exclusivos com molde próprio.
- **G8 1800 DD**: a vista do teto na folha de skin estava espelhada; corrigida nos dois arquivos.

## Atualização 259 · 02/01/2027 — largura de três modelos e Audace no molde padrão
- Largura de 2,60 m: G8 1800 DD (era 2,81), New Road 380 (2,79) por `prof.escX`; Marcopolo Audace 2 eixos (2,78) gravada no próprio arquivo (`prof.escA` guarda a proporção). Altura e comprimento iguais.
- **Audace 2 eixos** (`rodoviario_audace`): passa a usar o molde padrão (`skinMolde`, `vidroMolde`), com os vidros na folha; o desenho da folha é o mesmo de antes, então skin antiga continua valendo. Farol, seta, neblina, lanterna, ré e freio alto desenhados.
- Ajuste de luz salvo no painel antes desta atualização é trazido para a largura nova (`escAjuste`).
