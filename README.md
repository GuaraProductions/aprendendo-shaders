# Aprendendo Shaders no Godot

> Repositório de estudos e experimentos com **GDShader** e **Visual Shaders** na **Godot Engine**, reunindo exemplos práticos de *fragment shaders*, *vertex shaders* 2D e efeitos 3D (*cel shading*, portal, movimento browniano e deformação).

**Versão do Godot:** Godot 4.8 (`GL Compatibility`)

![Animação dos Shaders 2D](docs/media/shaders-2d.gif)

## Estrutura do projeto

- **[`2d/`](2d/)** — shaders, visual shaders, scripts e cena de testes 2D:
  - [`2d/shaders/fragment/`](2d/shaders/fragment/):
    - [`Fire.gdshader`](2d/shaders/fragment/Fire.gdshader) — efeito de fogo procedural com ruído
    - [`RGB.gdshader`](2d/shaders/fragment/RGB.gdshader) — variação cromática RGB animada
    - [`MovimentoBrowniano.gdshader`](2d/shaders/fragment/MovimentoBrowniano.gdshader) — onda / movimento browniano
    - [`water.gdshader`](2d/shaders/fragment/water.gdshader) e [`water2.gdshader`](2d/shaders/fragment/water2.gdshader) — experimentos de água 2D
  - [`2d/shaders/vertex/`](2d/shaders/vertex/):
    - [`Sway.gdshader`](2d/shaders/vertex/Sway.gdshader) — balanço de sprite (efeito vento)
    - [`Transition.gdshader`](2d/shaders/vertex/Transition.gdshader) — transição via vértices
  - [`2d/visual_shaders/`](2d/visual_shaders/) — Visual Shaders equivalentes ([`Fire.tres`](2d/visual_shaders/fragment/Fire.tres), [`RGB.tres`](2d/visual_shaders/fragment/RGB.tres), [`Sway.tres`](2d/visual_shaders/vertex/Sway.tres))
  - [`2d/scenes/node_2d.tscn`](2d/scenes/node_2d.tscn) e [`2d/scripts/`](2d/scripts/) — cena e scripts de teste 2D
- **[`3d/`](3d/)** — shaders e cena de testes 3D:
  - [`3d/shaders/Espinho.gdshader`](3d/shaders/Espinho.gdshader) — deformação de vértices em malha 3D
  - [`3d/test/CellShading.gdshader`](3d/test/CellShading.gdshader) e [`cell-shading.gdshader`](3d/test/cell-shading.gdshader) — *cel shading* (iluminação estilizada)
  - [`3d/test/Portal.gdshader`](3d/test/Portal.gdshader) — efeito de borda/portal
  - [`3d/test/BrownianMotion.gdshader`](3d/test/BrownianMotion.gdshader) — ruído browniano em 3D
  - [`3d/test/Test.tscn`](3d/test/Test.tscn) — cena de laboratório 3D (visualize diretamente no viewport 3D do editor)
- **[`assets/`](assets/)** — modelos e texturas usados nos testes 3D
- **[`docs/media/`](docs/media/)** — GIF animado deste README

## Como executar

1. Clone o repositório:
   ```bash
   git clone https://github.com/GuaraProductions/aprendendo-shaders.git
   ```
2. Abra o **Godot 4.8**, clique em **Importar** e selecione o arquivo [`project.godot`](project.godot).
3. Abra [`2d/scenes/node_2d.tscn`](2d/scenes/node_2d.tscn) (2D) ou [`3d/test/Test.tscn`](3d/test/Test.tscn) (3D) no editor para inspecionar os materiais e editar os arquivos `.gdshader` em tempo real.

## Licença

Consulte o arquivo [LICENSE](LICENSE) para mais detalhes.
