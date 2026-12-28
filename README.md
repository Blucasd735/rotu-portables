# The Incredibles: Rise of the Underminer (GameCube) — ARM64 Port

[English](#english) | [Português](#português)

---

## English

**ARM64 Port | R36S / RK3326**

A native Linux ARM64 port based on the Nintendo GameCube version (`seilc/rotu` decompilation reference), using SDL2, OpenGL ES, and NEON optimizations.

### Requirements

* Your own `.iso` or `.rvz` disc image of *The Incredibles: Rise of the Underminer* (**GameCube — USA / NTSC-U**).
* **PortMaster** installed.
* ARM64 hardware with a compatible OpenGL ES GPU (tested on RK3326 / R36S, 640×480).

### Installation

1. Extract the release ZIP directly into your `ports` folder:
   * **dArkOS / ArkOS:** `EASYROMS/ports`
   * **ROCKNIX / AmberELEC:** `roms/ports`
   * **muOS / Knulli:** use your CFW's standard PortMaster `ports` directory.
2. Place your USA (NTSC-U) `.iso` or `.rvz` file inside `ports/rotu/gamedata/`.
3. Refresh your gamelist and launch *The Incredibles: Rise of the Underminer* from **Ports**.
4. On first launch, the launcher extracts the game files automatically with on-screen feedback; subsequent boots reuse the extracted files.

### Controls

* **D-Pad / Left Analog:** Move
* **A:** Jump / Confirm in menus
* **X:** Attack / Ability (`X` on Frozone, strikes)
* **B:** Action / Secondary ability
* **Y:** Back in menus / Grab / Special action
* **L1:** Camera / Block / Left trigger action
* **R1:** Aim / Right trigger ability
* **R2:** Pause (default extra `PAUSE` mapping in Quick Menu)
* **START:** Pause / Confirm / Join as Player 2 (on controller 2)
* **SELECT + START:** Exit cleanly

### CFW Compatibility

- [x] dArkOS
- [ ] AmberELEC
- [x] muOS
- [ ] ROCKNIX
- [x] Knulli

### Additional Information

* Pre-release / release-candidate build.
* **R36S (1296 MHz):** ~XX–XX FPS across gameplay and in-game cutscenes.
* Automatic display resolution detection in the launcher.
* **Logs:** `ports/rotu/logs` (and profile log when enabled).

### Credits & Acknowledgments

* Documentation style and release formatting inspiration: **NextOS**
* Decompilation reference: [seilc/rotu](https://github.com/seilc/rotu)
* PortMaster community, SDL2, OpenGL ES / Mali-G31 drivers, and the RK3326 / R36S testing community.

### Support & Sponsors

If you'd like to support ongoing open-source ARM64 ports and testing infrastructure, consider sponsoring via [GitHub Sponsors](https://github.com/sponsors/Blucasd735).

### Releases

Check the **Releases** tab in this repository for the latest PortMaster ZIP builds.

---

## Português

**Port ARM64 | R36S / RK3326**

Port nativo para Linux ARM64 baseado na versão de Nintendo GameCube (referência de decompilação `seilc/rotu`), utilizando SDL2, OpenGL ES e otimizações NEON.

### Requisitos

* Sua própria imagem de disco `.iso` ou `.rvz` de *The Incredibles: Rise of the Underminer* (**GameCube — EUA / NTSC-U**).
* **PortMaster** instalado.
* Hardware ARM64 com GPU compatível com OpenGL ES (testado em RK3326 / R36S, 640×480).

### Instalação

1. Extraia o ZIP do release diretamente na pasta `ports` do seu sistema:
   * **dArkOS / ArkOS:** `EASYROMS/ports`
   * **ROCKNIX / AmberELEC:** `roms/ports`
   * **muOS / Knulli:** utilize a pasta `ports` padrão do PortMaster na sua CFW.
2. Coloque o arquivo `.iso` ou `.rvz` (USA / NTSC-U) dentro de `ports/rotu/gamedata/`.
3. Atualize a lista de jogos e abra *The Incredibles: Rise of the Underminer* em **Ports**.
4. Na primeira execução, o launcher extrai os arquivos automaticamente com feedback na tela; as próximas inicializações reaproveitam os arquivos extraídos.

### Controles

* **D-Pad / Analógico Esquerdo:** Mover
* **A:** Pular / Confirmar nos menus
* **X:** Ataque / Habilidade (`X` no Gelado, golpes)
* **B:** Ação / Habilidade secundária
* **Y:** Voltar nos menus / Agarrar / Ação especial
* **L1:** Câmera / Bloqueio / Ação de gatilho esquerdo
* **R1:** Mirar / Habilidade de gatilho direito
* **R2:** Pausar (mapeamento extra padrão de `PAUSE` no Quick Menu)
* **START:** Pausar / Confirmar / Entrar como Player 2 (no controle 2)
* **SELECT + START:** Sair com segurança

### Compatibilidade com CFW

- [x] dArkOS
- [ ] AmberELEC
- [x] muOS
- [ ] ROCKNIX
- [x] Knulli

### Informações Adicionais

* Build em pré-lançamento / release candidate.
* **R36S (1296 MHz):** ~XX–XX FPS em gameplay e cutscenes in-game.
* Detecção automática de resolução de tela no launcher.
* **Logs:** `ports/rotu/logs` (e log de perfil quando ativado).

### Créditos e Agradecimentos

* Inspiração de documentação e formatação de release: **NextOS**
* Referência de decompilação: [seilc/rotu](https://github.com/seilc/rotu)
* Comunidade PortMaster, SDL2, drivers OpenGL ES / Mali-G31 e comunidade de testes RK3326 / R36S.

### Apoio e Patrocínio

Se quiser apoiar o desenvolvimento contínuo de ports ARM64 open-source e a infraestrutura de testes, considere patrocinar pelo [GitHub Sponsors](https://github.com/sponsors/Blucasd735).

### Releases

Acesse a aba **Releases** deste repositório para baixar os pacotes ZIP mais recentes do PortMaster.