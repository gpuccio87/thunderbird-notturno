# Notturno — a dark theme for Thunderbird

A calm, modern dark theme for Thunderbird 128+ (Supernova UI): blue‑graphite surfaces, a single indigo accent (`#7C8CFF`), floating panels with 12px corners, and a message list that shows only what matters.

![Notturno preview](img/preview.jpg)

*Illustrative mock-up of the palette and layout (invented data).*

## What it does

Notturno has two parts:

- **`Notturno.xpi`** — a regular Thunderbird theme (colours of the frame, tabs, toolbars, sidebar, popups).
- **`chrome/userChrome.css`** — the parts a theme cannot reach:
  - three surface levels and three text levels, so hierarchy comes from brightness and weight, not from extra colours;
  - message list as cards (best with *View › Message List › Cards* and *View › Layout › Vertical*), rounded rows, no focus outline;
  - read messages in secondary text, unread in semibold; label colour kept only on the subject;
  - inactive stars hidden until hover, row icons dimmed until needed;
  - folder pane with uniform icons, quiet counts for Trash and Junk;
  - message header on a raised surface, near‑invisible pane dividers;
  - calendar with the same surfaces as mail: softer event colours, cleaner mini‑month, accent on today.

Selectors marked `[DA VERIF.]` in the CSS are plausible for TB 128 but not verified on every build: if one does nothing it is harmless.

## Install (Windows)

1. Close Thunderbird.
2. Right‑click `install.ps1` › *Run with PowerShell*. It copies `userChrome.css` into your default profile (backing up any existing one) and enables `toolkit.legacyUserProfileCustomizations.stylesheets`.
3. Open Thunderbird › *Add-ons and Themes* › gear › *Install Add-on From File…* › choose `Notturno.xpi`.
4. Optional: *View › Message List › Cards* and *View › Layout › Vertical*.

On macOS or Linux, copy `chrome/userChrome.css` into `<profile>/chrome/` by hand and set the preference above to `true` in the Config Editor.

To uninstall, remove the theme from *Add-ons and Themes* and delete `<profile>/chrome/userChrome.css`.

## Italiano

Tema scuro per Thunderbird 128+: grafite blu, un solo accento indaco, pannelli flottanti. Chiudi Thunderbird, tasto destro su `install.ps1` › *Esegui con PowerShell*, poi installa `Notturno.xpi` da *Componenti aggiuntivi e temi* › ingranaggio › *Installa componente aggiuntivo da file*. Facoltativo: *Visualizza › Elenco messaggi › Schede* e *Visualizza › Disposizione › Verticale*.

## Support

If Notturno makes your inbox nicer, you can buy me a coffee on [Ko-fi](https://ko-fi.com/gpuccio87).

## License

MIT — see [LICENSE](LICENSE).
