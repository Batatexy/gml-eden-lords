# gml-eden-lords

Jogo 2D desenvolvido como Trabalho de Conclusão de Curso (TCC) do Bacharelado em Ciência da Computação da Universidade Paulista (UNIP), Araraquara, 2026, com o título **"Desenvolvimento de um Jogo Utilizando Inteligência Artificial"**.

## Sobre o jogo

É um jogo de plataforma do gênero *Metroidvania*, com elementos de *Soulslike*, feito em *Pixel Art*. O jogador explora cenários interligados, enfrenta inimigos em um combate que exige precisão e desbloqueia habilidades ao longo do jogo:

- **Escalada:** agarrar-se a quinas mais altas e subir.
- **Salto em paredes:** usar as paredes do cenário para saltar.
- **Pulo duplo:** dar um segundo salto no ar.

No combate, o jogador pode atacar, defender (aparando o golpe no momento certo), rolar e pular.

## Inteligência Artificial

A IA deste projeto é uma funcionalidade **dentro do próprio jogo**, responsável por controlar o comportamento dos inimigos durante a partida. Ela é composta por dois sistemas:

- **Árvore de decisão adaptativa:** o jogo registra, para cada inimigo, quantas vezes o jogador evadiu com sucesso cada tipo de ataque:
  - ataques rasteiros, evitados pulando;
  - ataques frontais, evitados defendendo;
  - ataques superiores, evitados rolando.

  Antes de atacar, o inimigo consulta esses valores. Em 75% das vezes ele escolhe o tipo de ataque que o jogador menos evadiu; nos 25% restantes, escolhe um ataque qualquer. Assim, os inimigos passam a usar com mais frequência os golpes que o jogador ainda não domina.
- **Busca em profundidade (DFS):** inimigos que perseguem o jogador navegam por pontos distribuídos pelo mapa. Cada ponto indica seus vizinhos e a habilidade necessária para alcançá-los (por exemplo, escalada), e o inimigo só segue pelos caminhos que suas habilidades permitem.

## Como abrir o projeto

1. Instale o [GameMaker](https://gamemaker.io) (versão LTS 2026.0).
2. Abra o arquivo `tcc-game.yyp`.

## Ferramentas utilizadas

| Software | Uso |
| --- | --- |
| GameMaker (LTS 2026.0) | *Engine* e linguagem GML |
| Paint.NET (5.1.12) | Criação e edição de *sprites* e imagens |
| Audacity (3.7.9) | Edição dos efeitos sonoros |
| Visual Studio Code (1.126) | Editor de código-fonte auxiliar |

## Créditos

Os recursos de terceiros pertencem aos seus respectivos autores e foram usados de acordo com as licenças indicadas na página de cada pacote.

### Recursos visuais

| Pacote | Autor | Link |
| --- | --- | --- |
| 2D Pixel Art Character Template Asset Pack | zegley | https://zegley.itch.io/2d-platformermetroidvania-asset-pack |
| Legacy Fantasy | anokolisa | https://anokolisa.itch.io/sidescroller-pixelart-sprites-asset-pack-forest-16x16 |
| Pixel Fantasy Caves | szadiart | https://szadiart.itch.io/pixel-fantasy-caves |
| Pine Hills Background | myaumya | https://myaumya.itch.io/pine-hills-background |
| Campfire | jekgg | https://jekgg.itch.io/campfire |
| Free Effect and Bullet 16x16 | bdragon1727 | https://bdragon1727.itch.io/free-effect-and-bullet-16x16 |
| Free Sky with Clouds Background Pixel Art Set | CraftPix.net | https://craftpix.net/freebies/free-sky-with-clouds-background-pixel-art-set/ |
| FREE: Chest Animations | admurin | https://admurin.itch.io/free-chest-animations |
| Treasure Hunters | pixelfrog-assets | https://pixelfrog-assets.itch.io/treasure-hunters |

### Efeitos sonoros

Os efeitos sonoros foram obtidos no [Freesound](https://freesound.org), a partir de sons de diversos autores da comunidade, e ajustados no Audacity.

## Autor

Gabriel Carrascosa
