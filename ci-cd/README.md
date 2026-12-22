### [Вернуться на Главную](../README.md)

## Навигация

- [Быстрая навигация](../README.md#быстрая-навигация-1-клик-до-решения)
- [Реестр заданий](../TASKS.md)
- [Результаты GitHub Actions](GITHUB-ACTIONS.md)

# CI/CD в GitHub Actions

19 пайплайнов из [раздела CI/CD преподавателя](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/README.md)
**в порядке преподавателя**. Первый столбец ведёт сразу к workflow, рядом — исходники,
условие и реальный запуск в GitHub Actions.

| № | Workflow (1 клик) | Исходники | Условие | Запуск |
|---:|---|---|---|---|
| 01 | [Первый Pipeline](../.github/workflows/ci-hello.yml) | [`hello/`](pipelines/hello/) | [hello.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello.md) | ✅ [#50989894157](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989894157) (success) |
| 02 | [Пайплайн для Python](../.github/workflows/ci-python.yml) | [`python/`](pipelines/python/) | [Python.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python.md) | ✅ [#50989039546](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039546) (success) |
| 03 | [Node.js / TypeScript — REST API с тестами](../.github/workflows/ci-nodejs.yml) | [`nodejs/`](pipelines/nodejs/) | [NodeJS.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/NodeJS.md) | ✅ [#50989039573](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039573) (success) |
| 04 | [Go](../.github/workflows/ci-go.yml) | [`go/`](pipelines/go/) | [Go.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go.md) | ✅ [#50989039431](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039431) (success) |
| 05 | [Rust — консольная утилита с тестами и линтингом](../.github/workflows/ci-rust-cli.yml) | [`rust-cli/`](pipelines/rust-cli/) | [Rust_CI_1.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | ✅ [#50989039676](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039676) (success) |
| 06 | [PHP с MySQL — приложение с базой данных](../.github/workflows/ci-php-mysql.yml) | [`php-mysql/`](pipelines/php-mysql/) | [PHP.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/PHP.md) | ✅ [#50989039520](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039520) (success) |
| 07 | [C++](../.github/workflows/ci-cpp.yml) | [`cpp/`](pipelines/cpp/) | [cpp.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/cpp.md) | ✅ [#50989894173](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989894173) (success) |
| 08 | [Hello Java!](../.github/workflows/ci-java.yml) | [`java/`](pipelines/java/) | [hello_java.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/hello_java.md) | ✅ [#50989894110](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989894110) (success) |
| 09 | [Pipeline CI на Rust в GitHub Actions 1](../.github/workflows/ci-rust-cli-1.yml) | [`rust-cli-1/`](pipelines/rust-cli-1/) | [Rust_CI_1.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Rust_CI_1.md) | ✅ [#50989894058](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989894058) (success) |
| 10 | [CI/CD на Rust CLI → GHCR](../.github/workflows/cd-rust-ghcr.yml) | [`rust-ghcr/`](pipelines/rust-ghcr/) | [CI_CD_Rust.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Rust.md) | ✅ [#50989039571](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039571) (success) |
| 11 | [CI/CD на Go CLI → GHCR](../.github/workflows/cd-go-ghcr.yml) | [`go-ghcr/`](pipelines/go-ghcr/) | [CI_CD_Go.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_Go.md) | ✅ [#50989039507](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039507) (success) |
| 12 | [CI/CD на Go CLI → GitHub Releases](../.github/workflows/cd-go-bin.yml) | [`go-bin/`](pipelines/go-bin/) | [Go_bin.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Go_bin.md) | ✅ [#50989056166](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989056166) (success) |
| 13 | [Python + PyInstaller → GitHub Releases](../.github/workflows/cd-python-pyinstaller-bin.yml) | [`python-pyinstaller-bin/`](pipelines/python-pyinstaller-bin/) | [Python_PyInstaller_bin.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Python_PyInstaller_bin.md) | ✅ [#44942714430](https://github.com/Ruslan8482/imfua-practice/actions/runs/44942714430) (success) |
| 14 | [C#/.NET CLI → GitHub Releases](../.github/workflows/cd-dotnet-bin.yml) | [`dotnet-bin/`](pipelines/dotnet-bin/) | [Dotnet.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/Dotnet.md) | ✅ [#50989056095](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989056095) (success) |
| 15 | [Go GUI (Fyne) → GitHub Releases](../.github/workflows/cd-go-gui-bin.yml) | [`go-gui-bin/`](pipelines/go-gui-bin/) | [CD_Go_GUI.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CD_Go_GUI.md) | ✅ [#44943816639](https://github.com/Ruslan8482/imfua-practice/actions/runs/44943816639) (success) |
| 16 | [Hex Loader → GitHub Releases](../.github/workflows/cd-hexloader-bin.yml) | [`hexloader-bin/`](pipelines/hexloader-bin/) | [HexLoader.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/HexLoader.md) | ⏳ [#50989916089](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989916089) (queued) |
| 17 | [Arduino Manager GUI → GitHub Releases](../.github/workflows/cd-arduino-manager-bin.yml) | [`arduino-manager-bin/`](pipelines/arduino-manager-bin/) | [ArduinoManager.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/ArduinoManager.md) | ✅ [#44943814710](https://github.com/Ruslan8482/imfua-practice/actions/runs/44943814710) (success) |
| 18 | [Статический сайт (HTML/CSS/JS) → GitHub Pages](../.github/workflows/cd-static-site-pages.yml) | [`static-site-pages/`](pipelines/static-site-pages/) | [CI_CD_static_site_Deploy.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_CD_static_site_Deploy.md) | ✅ [#50989039501](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039501) (success) |
| 19 | [CI/CD на GitHub Pages (вариант 2)](../.github/workflows/cd-github-pages.yml) | [`github-pages/`](pipelines/github-pages/) | [CI_Deploy_GitHub_Pages.md](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/CI_Deploy_GitHub_Pages.md) | ✅ [#50989039416](https://github.com/Ruslan8482/imfua-practice/actions/runs/50989039416) (success) |

## Публикация артефактов

- **Releases:** https://github.com/Ruslan8482/imfua-practice/releases
- **GHCR:** https://github.com/Ruslan8482/imfua-practice/pkgs
- **GitHub Pages:** https://ruslan8482.github.io/imfua-practice/
- Пайплайны `*bin*` публикуют бинарники по тегу `v*` (тег `v1.0.0` уже отправлен).
- Обновить сводку: `GH_TOKEN=... python3 scripts/gen_cicd_docs.py` (или `bash scripts/collect-actions-results.sh`).

> Если вы обнаружите ошибку в этом тексте - сообщите пожалуйста автору!
