# script_inf_cit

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
