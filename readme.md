<div align="center">

# ❄️ Bony's NixOS

Тёмный минималистичный конфиг: всё нужное под рукой, лишнее спрятано.

`NixOS` · `Hyprland` · `Waybar` · `Rofi` · `Stylix` · `Home Manager`

<img src="SKR/desktop.png" alt="Рабочий стол" width="100%">

<img src="SKR/fastfetch.png" alt="Терминал с fastfetch" width="100%">

</div>

## ✨ Что здесь есть

- **Панель из «таблеток»** с выдвижными меню:
  - значок NIX: сон, перезагрузка, выключение;
  - значок звука: громкость отдельных приложений (колесо мыши);
  - часы: дни недели с выделенным сегодняшним.
- **Запущенные программы на панели**: клик переносит к окну.
- **Текст песни** по центру панели.
- **Скрытые пространства** для музыки и VPN.
- **Игровой стол** для Steam, чтобы тайлинг не мешал играм.
- **Rofi** по центру: узкий, без значков.
- **Тема black-metal** через Stylix.

## 🧩 Компоненты

| Что | Чем |
| --- | --- |
| Оконный менеджер | Hyprland |
| Панель | Waybar |
| Лаунчер | Rofi |
| Терминал | kitty + zsh (Powerlevel10k) |
| Редактор | Neovim (nixvim) |
| Оформление | Stylix, Hack Nerd Font |

## ⌨️ Горячие клавиши

| Клавиши | Действие |
| --- | --- |
| `Super + Q` | Терминал |
| `Super + R` | Меню приложений |
| `Super + C` | Закрыть окно |
| `Super + E` | Файлы |
| `Super + X` | Firefox |
| `Super + F` | Полный экран |
| `Super + V` | Плавающее окно |
| `Super + H J K L` | Переход между окнами |
| `Super + 1…0` | Рабочие столы |
| `Super + S` | Скрытое пространство (музыка) |
| `Super + W` | Пространство VPN |
| `Super + A` | Игровой стол |
| `Print` | Скриншот области |

С `Shift` клавиши `S`, `W`, `A` и цифры переносят туда активное окно.

## 📁 Структура

```
.
├── flake.nix          # точка входа
├── home.nix           # пользователь
├── hardware/          # системная часть
├── home-manager/      # программы и оформление
└── SKR/               # скриншоты
```

## 🚀 Установка

> [!WARNING]
> Это мой личный конфиг. Перед сборкой замените `hardware/hardware-configuration.nix` на свой, имя `bony` на своё и проверьте настройки загрузчика и дисков.

```bash
git clone https://github.com/bonyrx2006-byte/nixos-config ~/NixOS-dotfiles
cd ~/NixOS-dotfiles
cp /etc/nixos/hardware-configuration.nix hardware/
sudo nixos-rebuild switch --flake .#nixos
home-manager switch --flake .#bony
```

## 🔐 Secure Boot

Конфиг использует [lanzaboote](https://github.com/nix-community/lanzaboote). Перед включением прочитайте [инструкцию](https://github.com/nix-community/lanzaboote/blob/master/docs/QUICK_START.md).

```bash
bootctl status                        # поддержка UEFI
sudo sbctl create-keys                # создать ключи
sudo sbctl verify                     # проверить подписи
sudo sbctl enroll-keys --microsoft    # записать ключи
```

## 🙏 Благодарности

- Основа конфига: [Andrey0189/nixos-config](https://github.com/Andrey0189/nixos-config)
- Использованный вариант: [gemakfy/NixOS-dotfiles](https://github.com/gemakfy/NixOS-dotfiles)

Лицензия в файле [LICENSE](LICENSE).
