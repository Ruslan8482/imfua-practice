#!/usr/bin/env python3
"""Generate ci-cd/GITHUB-ACTIONS.md and ci-cd/README.md from real GitHub Actions runs."""
import json, subprocess, sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path('/tmp/opencode/rus-imfua-practice')
REPO = 'Ruslan8482/imfua-practice'
TOKEN = sys.argv[1]
H = ['-H', f'Authorization: token {TOKEN}', '-H', 'Accept: application/vnd.github+json']

def api(path, default=None):
    for _ in range(3):
        r = subprocess.run(['curl', '-s', '--max-time', '20', *H,
                            f'https://api.github.com/repos/{REPO}/{path}'],
                           capture_output=True, text=True)
        try:
            return json.loads(r.stdout)
        except Exception:
            pass
    return {} if default is None else default

runs = api('actions/runs?per_page=100').get('workflow_runs', [])
rels = api('releases?per_page=30')
if not isinstance(rels, list):
    rels = []
pages = api('pages')
packages = []
for _ in range(3):
    pr = subprocess.run(['curl', '-s', '--max-time', '20', *H,
                         'https://api.github.com/user/packages?package_type=container&per_page=100'],
                        capture_output=True, text=True)
    try:
        data = json.loads(pr.stdout)
        if isinstance(data, list):
            packages = data
            break
    except Exception:
        pass

by_name = {}
for run in runs:
    n = run['name']
    cur = by_name.get(n)
    # prefer successful completed run, then latest
    if cur is None:
        by_name[n] = run
    elif cur.get('conclusion') != 'success' and run.get('conclusion') == 'success':
        by_name[n] = run
    elif (cur.get('conclusion') == run.get('conclusion')) and run['created_at'] > cur['created_at']:
        by_name[n] = run

items = [
 ('01','ci-hello.yml','hello','Первый Pipeline','hello.md'),
 ('02','ci-python.yml','python','Пайплайн для Python','Python.md'),
 ('03','ci-nodejs.yml','nodejs','Node.js / TypeScript — REST API с тестами','NodeJS.md'),
 ('04','ci-go.yml','go','Go','Go.md'),
 ('05','ci-rust-cli.yml','rust-cli','Rust — консольная утилита с тестами и линтингом','Rust_CI_1.md'),
 ('06','ci-php-mysql.yml','php-mysql','PHP с MySQL — приложение с базой данных','PHP.md'),
 ('07','ci-cpp.yml','cpp','C++','cpp.md'),
 ('08','ci-java.yml','java','Hello Java!','hello_java.md'),
 ('09','ci-rust-cli-1.yml','rust-cli-1','Pipeline CI на Rust в GitHub Actions 1','Rust_CI_1.md'),
 ('10','cd-rust-ghcr.yml','rust-ghcr','CI/CD на Rust CLI → GHCR','CI_CD_Rust.md'),
 ('11','cd-go-ghcr.yml','go-ghcr','CI/CD на Go CLI → GHCR','CI_CD_Go.md'),
 ('12','cd-go-bin.yml','go-bin','CI/CD на Go CLI → GitHub Releases','Go_bin.md'),
 ('13','cd-python-pyinstaller-bin.yml','python-pyinstaller-bin','Python + PyInstaller → GitHub Releases','Python_PyInstaller_bin.md'),
 ('14','cd-dotnet-bin.yml','dotnet-bin','C#/.NET CLI → GitHub Releases','Dotnet.md'),
 ('15','cd-go-gui-bin.yml','go-gui-bin','Go GUI (Fyne) → GitHub Releases','CD_Go_GUI.md'),
 ('16','cd-hexloader-bin.yml','hexloader-bin','Hex Loader → GitHub Releases','HexLoader.md'),
 ('17','cd-arduino-manager-bin.yml','arduino-manager-bin','Arduino Manager GUI → GitHub Releases','ArduinoManager.md'),
 ('18','cd-static-site-pages.yml','static-site-pages','Статический сайт (HTML/CSS/JS) → GitHub Pages','CI_CD_static_site_Deploy.md'),
 ('19','cd-github-pages.yml','github-pages','CI/CD на GitHub Pages (вариант 2)','CI_Deploy_GitHub_Pages.md'),
]

# map workflow name from YAML
name_map = {}
for wf in (ROOT / '.github/workflows').glob('*.yml'):
    for line in wf.read_text(encoding='utf-8').splitlines():
        if line.startswith('name:'):
            name_map[wf.name] = line.split(':',1)[1].strip().strip('"')
            break

def run_cell(wf_file):
    run = by_name.get(name_map.get(wf_file))
    if not run:
        return '—'
    status = run.get('conclusion') or run.get('status')
    emoji = '✅' if status == 'success' else ('❌' if status == 'failure' else '⏳')
    return f'{emoji} [#{run["id"]}]({run["html_url"]}) ({status})'

ok = sum(1 for r in by_name.values() if r.get('conclusion') == 'success')
now = datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
site = pages.get('html_url', f'https://ruslan8482.github.io/{REPO.split("/")[1]}/')

# GITHUB-ACTIONS.md
lines = [
 '### [Вернуться на Главную](../README.md)', '',
 '## Навигация', '',
 '- [CI/CD (порядок преподавателя)](README.md)',
 '- [Реестр заданий](../TASKS.md)', '',
 '# Результаты GitHub Actions', '',
 f'Репозиторий: https://github.com/{REPO}', '',
 f'Последний сбор: {now}. Успешных workflow: **{ok} из {len(items)}**.', '',
 '| № | Workflow | Файл | Последний успешный запуск |',
 '|---:|---|---|---|',
]
for num, wf, pipe, title, src in items:
    lines.append(f'| {num} | {title} | `{wf}` | {run_cell(wf)} |')
lines += ['', '## Публикация', '']
if rels:
    lines.append('Releases: ' + ', '.join(f'[{r["tag_name"]}]({r["html_url"]})' for r in rels[:5]))
else:
    lines.append('Releases: пока нет (создаются по тегу `v*`).')
if packages:
    lines.append('')
    lines.append('GHCR: ' + ', '.join(f'[{p["name"]}]({p["html_url"]})' for p in packages[:10])
                 + ' · [все пакеты](https://github.com/' + REPO.split('/')[0] + '?tab=packages)')
lines += ['', f'GitHub Pages: {site}', '',
          '> Если вы обнаружите ошибку в этом тексте - сообщите пожалуйста автору!', '']
(ROOT / 'ci-cd/GITHUB-ACTIONS.md').write_text('\n'.join(lines), encoding='utf-8')

# ci-cd/README.md
lines = [
 '### [Вернуться на Главную](../README.md)', '',
 '## Навигация', '',
 '- [Быстрая навигация](../README.md#быстрая-навигация-1-клик-до-решения)',
 '- [Реестр заданий](../TASKS.md)',
 '- [Результаты GitHub Actions](GITHUB-ACTIONS.md)', '',
 '# CI/CD в GitHub Actions', '',
 '19 пайплайнов из [раздела CI/CD преподавателя](https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/README.md)',
 '**в порядке преподавателя**. Первый столбец ведёт сразу к workflow, рядом — исходники,',
 'условие и реальный запуск в GitHub Actions.', '',
 '| № | Workflow (1 клик) | Исходники | Условие | Запуск |',
 '|---:|---|---|---|---|',
]
base = 'https://github.com/rurewa/imfua/blob/main/content/DevOps/CI_CD/Pipelines/'
for num, wf, pipe, title, src in items:
    lines.append(f'| {num} | [{title}](../.github/workflows/{wf}) | [`{pipe}/`](pipelines/{pipe}/) | [{src}]({base}{src}) | {run_cell(wf)} |')
lines += [
 '', '## Публикация артефактов', '',
 f'- **Releases:** https://github.com/{REPO}/releases',
 f'- **GHCR:** https://github.com/{REPO}/pkgs',
 f'- **GitHub Pages:** {site}',
 '- Пайплайны `*bin*` публикуют бинарники по тегу `v*` (тег `v1.0.0` уже отправлен).',
 '- Обновить сводку: `GH_TOKEN=... python3 scripts/gen_cicd_docs.py` (или `bash scripts/collect-actions-results.sh`).', '',
 '> Если вы обнаружите ошибку в этом тексте - сообщите пожалуйста автору!', '',
]
(ROOT / 'ci-cd/README.md').write_text('\n'.join(lines), encoding='utf-8')
print(f'OK: {ok}/{len(items)} успешных, releases={len(rels)}, packages={len(packages)}, pages={site}')
