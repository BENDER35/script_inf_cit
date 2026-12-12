# Mirror Status
- GitHub: https://github.com/BENDER35/script_inf_cit
- GitLab: https://gitlab.com/BENDER_5000/script_inf_cit

This project is mirrored between GitHub and GitLab for backup and accessibility.


[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentación disponible en español, inglés y bable/asturianu.

## Descripción

Conxuntu de scripts ya ferramientes rellacionaes con script_inf_cit.

## Archivos principales

- `auditar_cita_previa.py`
- `mirror_repos.sh`


## Requisitos

- Git y un terminal con Bash (Linux, macOS o WSL).
- Python 3 o PowerShell según el script.
- Permisos de ejecución: `chmod +x *.sh`.

## Instalación

```bash
git clone https://github.com/BENDER35/script_inf_c.git
cd script_inf_c
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Uso

```bash
python3 auditar_cita_previa.py [archivo_salida.md]
```

Consulta siempre `--help` para ver las opciones reales.

## Espejo automático

Sincronización bidireccional GitHub ↔ GitLab mediante GitHub Actions y GitLab CI. Los tokens se guardan como secretos (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab).

- GitHub: `BENDER35/script_inf_c`
- GitLab: `BENDER_5000/script_inf_c`

Para forzar una sincronización manual, ejecuta `scripts/mirror-to-gitlab.sh` o `scripts/mirror-to-github.sh`.

## Licencia

Consulta el archivo `LICENSE` del repositorio.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`auditar_cita_previa.py`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/script-inf-cit.cmd` / `windows/script-inf-cit.ps1` | `powershell -ExecutionPolicy Bypass -File windows\script-inf-cit.ps1 --list` · `windows\script-inf-cit.cmd` |
| Android (APK) | `android/script-inf-cit.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/script-inf-cit.sh` | `bash termux/script-inf-cit.sh --install` · `bash termux/script-inf-cit.sh --list` · `bash termux/script-inf-cit.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/script_inf_cit · GitLab: https://gitlab.com/BENDER_5000/script_inf_cit
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
