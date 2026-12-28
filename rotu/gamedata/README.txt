The Incredibles: Rise of the Underminer — BYO-DATA (GameCube)
================================================================

Este port NAO inclui arquivos comerciais nem ativos originais do jogo.
Voce deve fornecer uma imagem do disco GameCube ou os arquivos extraidos
da sua propria copia de "The Incredibles: Rise of the Underminer":

  Regioes suportadas (seilc/rotu):
  - GIQE78 (USA)
  - GIQX78 / GIQY78 (EUR)
  - GIQJ8P (JPN)

Opcao 1 — Extracao Automatica (Recomendado):
1. Copie a imagem do disco GameCube diretamente para esta pasta (`ports/rotu/gamedata/`).
   Formatos suportados pelo `rotu-extract` (`nxextract`):
   `.rvz`, `.iso`, `.gcm`, `.wia`, `.gcz`, `.ciso`
2. Na primeira inicializacao pelo PortMaster, o `nxextract` extraira
   automaticamente os dados para `ports/rotu/disc/` com barra de progresso
   e removera a imagem de origem ao concluir (a menos que `ROTU_KEEP_SOURCE=1`).

Opcao 2 — Arquivos Ja Extraidos:
1. Extraia o conteudo da pasta `files/` da ISO/GCM do GameCube.
2. Copie os arquivos extraidos (`IN2.INI`, `boot.hip`, `font.hip`, `mn/`, etc.)
   para `ports/rotu/gamedata/` ou `ports/rotu/disc/files/`.
