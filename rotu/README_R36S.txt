The Incredibles: Rise of the Underminer — R36S / PortMaster (Fase 1)
======================================================================

Visao Geral
-----------
Port nativo em C++ para R36S (ArkOS aarch64) e portateis PortMaster,
baseado na decompilacao GameCube `seilc/rotu` + `librw` (OpenGL ES 3.0).

Hardware-Alvo
-------------
- CPU: Rockchip RK3326 (4x ARM Cortex-A35 @ 1296 MHz)
- GPU: Mali-G31 MP2 (OpenGL ES 3.0/3.2 via KMSDRM / Wayland / X11)
- Resolucao interna minima: >= 640 de largura (FBO escalavel separado do drawable)
- Taxa logica original: 30 FPS

Extracao Automatica (`nxextract`)
---------------------------------
- Coloque sua imagem GameCube (`.rvz`, `.iso`, `.gcm`, `.wia`, `.gcz` ou `.ciso`)
  das regioes `GIQE78` / `GIQX78` / `GIQY78` / `GIQJ8P` em `ports/rotu/gamedata/`.
- No primeiro boot, `runtime/nxextract/rotu-extract` + `nxextract-ui` extraem
  automaticamente o disco para `ports/rotu/disc/` (`sys/` + `files/`).

Controles e Quick Menu
----------------------
- SELECT + START (em qualquer ordem): encerrar o jogo imediatamente
- SELECT (2x rapido, <= 450 ms): abrir/fechar o R36S Quick Menu
  Opcoes persistidas em `config/r36s_options.txt`:
  FPS LIMIT, ASPECT RATIO, RESOLUTION, DRAW DISTANCE, SHOW FPS,
  LOGS, CHANGE BUTTONS, RESTORE DEFAULTS.

Logs e Cache de Shaders
-----------------------
- `rotu_log.txt`: log principal (tee de stderr, controlado pelo Quick Menu)
- `rotu_profile.log`: perfilamento de frames/shader cache
- `cache/progcache.bin` e `cache/progbin/<hash64>.bin`: cache de programas GLES
- `cache/mesa/`: cache de driver Mesa (`MESA_SHADER_CACHE_DIR`)

Status Atual (Fase 1)
---------------------
- Compilacao ARM64 completa (`aarch64-linux-gnu.2.28`, Cortex-A35, ThinLTO).
- Extrator `rotu-extract` + `nxextract-ui` integrado com suporte a `.rvz` e `.iso`.
- Pendencias planejadas para a Fase 2:
  1. Teste de boot e gameplay em hardware real R36S.
  2. Integracao final da arena < 4 GiB em `iMemMgr.cpp` e auditoria 64-bit de `.HIP`.
  3. Decodificacao completa de audio GC-DSP ADPCM no shim FMOD (`iSnd.cpp`).
  4. Reproducao de videos Bink FMV (`iFMV.cpp`).
