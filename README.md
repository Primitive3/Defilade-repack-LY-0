# Defilade — Repack por LY-0 (todo desbloqueado)

Repack del juego **Defilade** (Steam app 5246700) con **todo desbloqueado**, listo para jugar **sin Steam**.

- ✅ Todo el contenido desbloqueado (build completa, no demo)
- ✅ Traducción al español incluida
- ✅ Funciona sin Steam (no requiere iniciar sesión)
- 🎮 Lanzador: `INSTALAR.bat`

## Instalación

1. Descargá las **5 partes** de la release ([v1.0](../../releases/tag/v1.0)) y ponelas en la misma carpeta.
2. Ejecutá **`unir_y_extraer.ps1`** (clic derecho → *Ejecutar con PowerShell*). Une las partes, verifica el SHA-256 y extrae con 7-Zip.
   - ¿PowerShell bloquea scripts? Abrí PowerShell en la carpeta y corre: `powershell -ExecutionPolicy Bypass -File .\unir_y_extraer.ps1`
   - ¿Preferís a mano? Uní las partes con `copy /b Defilade_repack_LY-0.7z.part* Defilade_repack_LY-0.7z` y extraé el .7z con 7-Zip.
3. Doble clic en **`INSTALAR.bat`** y a jugar.

## Requisitos

- Windows 10 64-bit (mín.) — GPU con Vulkan, ~4 GB de RAM
- [Visual C++ Redistributable](https://aka.ms/vs/17/release/vc_redist.x64.exe) si el juego no arranca a la primera

## Verificación

SHA-256 del archivo principal: `2A7541D42DA4AD25D7D2965B070ADA7739C14DAB46647BA01CD29463E10E367B`

## El juego original

Defilade es un RTS de guerra moderna con soldados que piensan. Su página oficial en Steam:
**<https://store.steampowered.com/app/5246700/Defilade/>**

Web del repack: (deploy en Vercel — ver repo privado de la web)
