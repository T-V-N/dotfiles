# Мануал по консоли

Что стоит, что работает само, а что надо вызывать руками. Все примеры можно
копировать как есть.

## 1. Первые шаги после установки

1. Откройте **новую вкладку** терминала (или `exec zsh`). Старая вкладка живёт со
   старым окружением и не знает про тулы.
2. Войдите в аккаунты, это руками:
   ```sh
   gh auth login
   glab auth login
   ```
3. Проверьте себя:
   ```sh
   mise doctor project     # gh и glab залогинены
   mise bootstrap status   # всё должно быть installed/applied
   ```
4. Секреты (токены, ключи) складывайте в `~/.config/zsh/local.zsh`. Это единственный
   файл шелла, которого нет в репе. Репа публичная, секретам там не место.

## 2. Что работает само

Эти замены включаются без ваших действий.

| Вы вводите | Что происходит |
|---|---|
| `cd папка` | `zoxide`: учит вас. После нескольких заходов `cd dotfiles` прыгает в `~/dotfiles` из любого места, достаточно части имени |
| `cdi` | то же, но с интерактивным выбором из списка (fzf) |
| `..`, `src/` | переход без `cd`: достаточно имени папки |
| `ls`, `ll`, `la` | `eza`: цвета и git-статус файлов |
| `git diff`, `git log -p`, `git show` | вывод через `delta`: подсветка и навигация по `n` / `N` |
| `Ctrl-R` | поиск по истории команд через fzf, печатаете часть команды |
| `Ctrl-T` | вставляет в строку путь к файлу, выбранному через fzf |
| `Alt-C` | переход в папку, выбранную через fzf |
| приглашение командной строки | `starship`: папка, ветка git, статус |
| ввод команды | подсветка: правильная команда зелёная, неправильная красная |
| начало прежней команды | серая подсказка из истории, `→` или `End` принимает её (`zsh-autosuggestions`) |
| `cat файл`, `top` | алиасы на `bat --paging=never` и `btm` |
| `Tab` | автодополнение для команд и флагов почти всех тулов |

Заметки:
- На Mac `Ctrl` это Control (не Command), а `Alt` это Option. В Ghostty левый Option уже
  работает как Alt (настроено в `~/.config/ghostty/config.ghostty`), правый по-прежнему
  печатает символы вроде `ç`. В другом терминале можно нажать `Esc`, затем `C`, либо в
  Terminal.app включить Settings → Profiles → Keyboard → Use Option as Meta key.
- `**` и `Tab` открывают выбор через fzf прямо в команде: `bat src/**`, затем `Tab`.
- Vi-режим убран. `Esc` в командной строке ничего не переключает.

## 3. Алиасы git и eza

Своих алиасов в репе нет. Все они приходят из плагинов oh-my-zsh `git` и `eza`.

**git:**
| Алиас | Команда |
|---|---|
| `gst` | `git status` |
| `gaa` | `git add --all` |
| `gc` | `git commit --verbose` |
| `gcmsg "текст"` | `git commit --message "текст"` |
| `gd`, `gds` | `git diff`, `git diff --staged` |
| `gco`, `gcb`, `gsw` | `git checkout`, `git checkout -b`, `git switch` |
| `gb` | `git branch` |
| `gf`, `gl`, `gp` | `git fetch`, `git pull`, `git push` |
| `gpr`, `gpra` | `git pull --rebase`, то же с `--autostash` |
| `gm`, `grb` | `git merge`, `git rebase` |
| `gsta`, `gstp` | `git stash push`, `git stash pop` |
| `glog` | `git log --oneline --decorate --graph` |
| `gwip` | временный коммит `--wip--` без хуков и подписи |

**eza:**
| Алиас | Что делает |
|---|---|
| `ls` | обычный список (`eza`) |
| `ll` | подробный список |
| `la` | подробный, со скрытыми файлами |
| `l` | `ls -lah` |
| `lS` | подробный, по размеру |
| `lT` | подробный, по дате (новые внизу) |
| `lD` | только папки |
| `lsd` | сама папка, а не её содержимое |

Полный список: `alias | grep -E '^g'`.

## 4. Что вызывать руками

Это замены знакомых команд. Подменены только `cat` (на `bat`) и `top` (на `btm`), для
остальных нужно набирать новое имя.

| Вместо | Введите | Пример |
|---|---|---|
| `cat` | `bat` (алиас уже есть) | `cat Makefile` |
| `grep -r` | `rg` | `rg "TODO" src/` |
| `find` | `fd` | `fd config` |
| `du -sh *` | `dust` | `dust ~/Downloads` |
| `top` | `btm` (алиас уже есть) | `top` |
| `sed` | `sd` | `sd 'old' 'new' файл` |
| `curl` | `xh` | `xh httpbin.org/get` |
| `man` | `tldr` | `tldr tar` |
| `diff` | `delta` | `delta a.txt b.txt` |

Другое:
- **JSON и YAML:** `jq`, `yq`. Пример: `curl -s url | jq .name`.
- **Markdown в терминале:** `glow README.md`.
- **Размер кода:** `tokei`.
- **Замер команды:** `hyperfine 'sleep 1'`.
- **Перезапуск по изменению файлов:** `watchexec -e go -- go test ./...`.
- **Скачать видео:** `yt-dlp ссылка`.
- **Конвертация документов:** `pandoc in.md -o out.pdf`.
- **Поиск по коду по структуре:** `ast-grep`.

## 5. Интерфейсы в терминале

Это полноценные программы, запускаются по имени.

| Команда | Для чего |
|---|---|
| `lazygit` | git с интерфейсом: коммиты, ветки, stash |
| `lazydocker` | контейнеры и логи Docker |
| `k9s` | Kubernetes: поды, логи, шелл в под |
| `btm` | процессы, память, диск |
| `gh` | GitHub: `gh pr create`, `gh pr checkout 12`, `gh run list` |
| `glab` | то же для GitLab |

## 6. Управление тулами (mise)

Все тулы ставит и обновляет mise. Список тулов лежит в
[config.toml](home/.config/mise/config.toml).

```sh
mise ls                        # что стоит и откуда
mise use -g tool@latest        # добавить тул в глобальный конфиг
mise upgrade                   # обновить только тулы
mise run upgrade               # обновить тулы и brew, приложения с автообновлением обновляются сами
mise bootstrap status          # состояние всех деклараций
mise doctor project            # проверка gh и glab
mise run clean                 # почистить docker, brew, кэши
```

Чтобы добавить тул насовсем: строка в `[tools]` в `config.toml`, потом `mise install`.
Чтобы добавить приложение: `mise bootstrap packages use brew-cask:название`.

## 7. Если что-то не работает

| Симптом | Что делать |
|---|---|
| `command not found` для тула | вы в старой вкладке: откройте новую или `exec zsh` |
| установка стоит на `docker-desktop` или `zoom` | спиннер скрыл запрос пароля: введите пароль вслепую и нажмите Enter. `make install` спрашивает его заранее |
| `cannot adopt '/Applications/….app'` | это другая сборка, обычно из App Store: перенесите приложение в корзину и запустите bootstrap снова |
| тул есть в `mise ls`, но не находится вне `~/dotfiles` | проверьте, что `~/.config/mise` это ссылка на `~/dotfiles/home/.config/mise` |
| `mise WARN github.credential_command ... ignored` | то же самое, ссылка `~/.config/mise` отсутствует |
| 429 при установке или `mise upgrade` | `gh auth login`: токен берётся из `gh` |
| `ls` выглядит по-старому | в `~/.zshrc` не подключён `rc.zsh`: должна быть строка `source ~/.config/zsh/rc.zsh` |
| приглашение рисуется дважды или странно | в `~/.zshrc` остался старый oh-my-zsh, оставьте там только строку с `rc.zsh`. На машине с готовым `.zshrc` mise лишь дописывает эту строку в конец |
| автоскрытие Dock не включилось | `killall Dock` |
| приложение старое, а `mise bootstrap status` пишет `installed` | статус читает запись, а не само приложение: `brew reinstall --cask --force имя`. Если версии очень разные, проверьте, та ли это программа: `defaults read /Applications/Имя.app/Contents/Info.plist CFBundleIdentifier` |
| `mise run upgrade` пишет `task failed` | один упавший пакет останавливает следующие шаги: найдите `Error:` выше, почините или удалите пакет и запустите снова |

## 8. Как это менять

- Настройки шелла: [rc.zsh](home/.config/zsh/rc.zsh). Править файл в репе, а не копию в `$HOME`: это ссылка.
- Что нужно только на этой машине (`PATH`, токены): в `~/.config/zsh/local.zsh`.
- Свои алиасы: добавить `alias cat=bat` и подобное в `rc.zsh` (в репу) или в `~/.config/zsh/local.zsh` (только для этой машины).
- Изменение подхватывается в новой вкладке.
- Файл, который программа переписывает сама (например `~/.claude/settings.json`), лежит в репе как копия. Вернуть правки с машины в репу: `mise bootstrap dotfiles add --changed`.
