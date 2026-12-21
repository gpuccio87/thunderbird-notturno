# Notturno — a dark theme for Thunderbird

A calm, modern dark theme for Thunderbird 128+ (Supernova UI): blue‑graphite surfaces, a single indigo accent (`#7C8CFF`), floating panels with 12px corners, and a message list that shows only what matters.

![Notturno preview](img/preview.jpg)

*Illustrative mock-up of the palette and layout (invented data).*

## What it does

Notturno has two parts:

- **`Notturno.xpi`** — a regular Thunderbird theme (colours of the frame, tabs, toolbars, sidebar, popups).
- **`chrome/userChrome.css`** — the parts a theme cannot reach:
  - three surface levels and three text levels, so hierarchy comes from brightness and weight, not from extra colours;
  - message list as clean cards: no boxes until hover, sender name only (no address), quiet dates and icons;
  - the **star on the left** of the subject, in its own column, so text stays aligned;
  - starred messages grouped **on top** ("Speciale" / "Non speciale"), each group newest first; switch to *Sort by › Date* any time to get Today / Yesterday / Last 7 days groups. With groups on, the R key marks the whole group as read: use M for a single message;
  - thin separators between groups, muted tags that light up on hover, accent outline on the selected card;
  - read messages in secondary text, unread in semibold; label colour kept only on the subject;
  - folder pane with uniform icons, quiet counts for Trash and Junk;
  - message header on a raised surface, near‑invisible pane dividers;
  - calendar with the same surfaces as mail: softer event colours, cleaner mini‑month, accent on today.

Selectors marked `[DA VERIF.]` in the CSS are plausible for TB 128 but not verified on every build: if one does nothing it is harmless.

## Install (Windows)

1. Close Thunderbird.
2. Right‑click `install.ps1` › *Run with PowerShell*. It works on your default profile and backs up every file it changes. It copies `userChrome.css`, enables `toolkit.legacyUserProfileCustomizations.stylesheets`, and sets: card view, vertical layout, sender names without addresses, and for new folders starred messages on top, grouped.
3. Open Thunderbird › *Add-ons and Themes* › gear › *Install Add-on From File…* › choose `Notturno.xpi`.
4. Existing folders keep their own sort order. To apply "starred on top" to all of them at once: sort one folder by *Starred* with *Grouped by sort*, switch briefly to *Table view*, open the column picker › *Use current view for… › Folder and subfolders* and pick each account, then go back to *Cards*.

On macOS or Linux, copy `chrome/userChrome.css` into `<profile>/chrome/` by hand and set the preference above to `true` in the Config Editor.

To uninstall, remove the theme from *Add-ons and Themes* and delete `<profile>/chrome/userChrome.css`.

## Italiano

Tema scuro per Thunderbird 128+: grafite blu, un solo accento indaco, pannelli flottanti. Elenco a schede pulito, stella a sinistra, messaggi con la stella in cima. Chiudi Thunderbird, tasto destro su `install.ps1` › *Esegui con PowerShell* (imposta anche vista a schede, disposizione verticale, solo nomi senza indirizzo e stelle in cima per le cartelle nuove), poi installa `Notturno.xpi` da *Componenti aggiuntivi e temi* › ingranaggio › *Installa componente aggiuntivo da file*. Per le cartelle che hai già: ordina una cartella per *Speciale* con *Raggruppati per ordine*, passa un attimo alla *Vista tabella*, selettore colonne › *Utilizza la vista corrente per… › Cartella e sottocartelle*, scegli ogni account e torna alle *Schede*.

## Support

If Notturno makes your inbox nicer, you can buy me a coffee on [Ko-fi](https://ko-fi.com/gpuccio87).

## License

MIT — see [LICENSE](LICENSE).
