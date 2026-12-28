# KeyReMap v2.0.3

Transform a MacBook's built-in Japanese (JIS) keyboard to type like US ANSI from the login screen to iPad Universal Control, while external keyboards stay untouched.

- **Official Website:** [wskncode.github.io/keyremap](https://wskncode.github.io/keyremap/?utm_source=github&utm_medium=readme&utm_campaign=yearend)
- **Official Download ($0+ Freeware):** [Get KeyReMap on Gumroad ($0+)](https://wskncode.gumroad.com/l/keyremap?utm_source=github&utm_medium=readme&utm_campaign=yearend)
- **Latest Package:** `downloads/KeyReMap-2.0.3.zip` (`11,110` bytes)
- **SHA-256:** `8eee48aeffe0b5e97480497bccaa9455281a26aa1e6310e79baf68dfcc92f2a3`
- **Support:** `wskncode@gmail.com`

## Install Steps (Terminal Script, No App Bundle)

KeyReMap installs a native macOS `.keylayout` file and one `hidutil` startup job running as root rather than a background `.app` bundle, so it does not trigger the Gatekeeper "Open Anyway" app prompt:

1. Download and unzip `downloads/KeyReMap-2.0.3.zip`.
2. In Terminal, run:
   ```bash
   cd ~/Downloads/KeyReMap-2.0.3
   sudo ./install.sh
   ```
3. Restart once (or log out and in), then select **[US]®** in **System Settings > Keyboard > Input Sources**.

Full details, verification commands, iPad Universal Control setup, and uninstall steps live on the [official KeyReMap page](https://wskncode.github.io/keyremap/?utm_source=github&utm_medium=readme&utm_campaign=yearend).

## More Mac Tools by wskncode (Year-End Sale through Dec 31, 2026 PST)

- **RuleKeys ($3.00 Pro with code `YEAREND`, 70% off $9.99 regular):** Pair with KeyReMap to turn extra JIS keys (`ろ`, Right Command, Caps Lock) into hold/tap Mac shortcuts with separate rules per keyboard. 1 rule free forever + 14-day Pro trial. [Explore RuleKeys](https://wskncode.github.io/rulekeys/?utm_source=github&utm_medium=readme&utm_campaign=yearend) | [Get Pro for $3.00](https://wskncode.gumroad.com/l/rulekeys/YEAREND?wanted=true&utm_source=github&utm_medium=readme&utm_campaign=yearend)
- **Magical Touch ($3.00 Pro with code `YEAREND`, 70% off $10 regular):** Add silent tap-to-click, 2-finger right-click, 3-finger middle-click (Free forever), plus 3-finger drag and window swipes (14-day Pro trial) to Apple Magic Mouse. [Explore Magical Touch](https://wskncode.github.io/magicaltouch/?utm_source=github&utm_medium=readme&utm_campaign=yearend) | [Get Pro for $3.00](https://wskncode.gumroad.com/l/magicaltouch/YEAREND?wanted=true&utm_source=github&utm_medium=readme&utm_campaign=yearend)
- **All wskncode Apps:** [wskncode.github.io/magicaltouch/apps](https://wskncode.github.io/magicaltouch/apps/?utm_source=github&utm_medium=readme&utm_campaign=yearend)

## Copyright & License

Copyright (c) 2026 wskncode. All rights reserved.

KeyReMap is proprietary closed-source freeware for personal use only. Rebranding, commercial redistribution, or resale is strictly prohibited (see [LICENSE](LICENSE)). If someone charged you for this software, request a refund from that seller and report it to `wskncode@gmail.com`.

