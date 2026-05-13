# JustLease — 30” online commercial (NL)

## Render (animatic‑MP4 op deze machine)

### Linux / macOS / Git Bash

```bash
cd justlease-commercial
chmod +x scripts/render-animatic.sh
./scripts/render-animatic.sh
```

### Windows (PowerShell)

1. Ga naar de map **`justlease-commercial`** binnen de repo waar die map staat (niet automatisch in een andere projectmap zoals `Bambelo Marketeer`, tenzij je de map daar hebt gekloond/gekopieerd).
2. Installeer **FFmpeg** en zorg dat `ffmpeg` in je PATH staat (bijv. `winget install ffmpeg` of [gyan.dev builds](https://www.gyan.dev/ffmpeg/builds/)).
3. Voer uit:

```powershell
Set-Location "C:\volledig\pad\naar\justlease-commercial"
.\scripts\render-animatic.ps1
```

Optioneel eigen fonts (Noto Sans):

```powershell
$env:FONT_BOLD = "C:\pad\NotoSans-Bold.ttf"
$env:FONT_REG  = "C:\pad\NotoSans-Regular.ttf"
.\scripts\render-animatic.ps1
```

Zonder `FONT_*` gebruikt het script **Segoe UI** uit `C:\Windows\Fonts`.

**Let op:** in PowerShell bestaan **`chmod`** en **`./script.sh`** niet; gebruik **`render-animatic.ps1`**, of draai het `.sh`-script in **WSL** of **Git Bash**.

Levert `output/justlease-30s-animatic.mp4` (1920×1080, 30 s): typografie en vlakken zoals de briefing; echte autofootage moet je nog in monteren — zie het hero‑vlak in scène 3.

---
**Formaat:** 16:9 landscape · **Duur:** 30 seconden · **Doel:** private lease voelt overzichtelijk, transparant en zonder onverwachte kosten (geen specifieke maandprijs noemen).

**Visuele stijl:** Moderne automotive spot met clean motion design; veel witruimte; grote leesbare NL-typo; helder blauw + warm oranje; grote oranje vlakken zoals referentie; geen luxe sportauto-aesthetic, geen rommelige BG’s, geen snelle cuts.

**Hero:** Witte Renault Twingo (zoals referentie) + JustLease-kenteken / subtiele branding. **Geen andere automerken.**

**Muziek:** Moderne, optimistische commerciële bed; licht “automotive” maar vriendelijk en toegankelijk. **SFX:** zachte whoosh bij scene-transities; subtiele “tick/check” bij vinkjes; zachte UI-“pop” bij tekst-in; geen overdreven FX.

---

## Voice-over (Nederlands, rustig en betrouwbaar)

> “Altijd weer stress over onverwachte autokosten? Bij JustLease ruil je losse rekeningen in voor één vast maandbedrag. Met zeven zekerheden weet je precies waar je aan toe bent. Ook aan het einde: eerlijk en transparant. JustLease. De slimme deal voor je nieuwe Renault Twingo.”

**Timing-notitie:** Laat de laatste zin iets vallen op het eindframe (27–30 s) zodat de pay-off leesbaar blijft. Bij te korte inspreekduur: iets langzamer articuleren + korte pauzes na de eerste twee zinnen (na “maandbedrag” en na “toe bent”).

---

## Beat-by-beat (AV-script)

| Tijd | Beeld | Tekst in beeld | Audio |
|------|--------|----------------|--------|
| **0:00–0:05** | **Scène 1 — Pijnpunt.** Oudere auto langs de weg, motorkap open. Bestuurder gestresst, kijkt naar **hoge reparatierekening** (prop / close-up). Motion graphics: simpele kapotte tandwielen, waarschuwingssymbolen, losse facturen met **“€800”**, **“€1.200”** (geen andere bedragen nodig). | **STRESS OVER WÉÉR EEN REPARATIE?** — daarna **DIE TIJD IS VOORBIJ.** | VO start; zachte onrustige bed-ondergrond; SFX: papier/scan-lijn weg bij transitie. |
| **0:05–0:10** | **Scène 2 — Één vast maandbedrag.** **Split-screen.** Links: chaotische stapel losse kostenposten (animatie). Rechts: strak **blauw-oranje blok** met één helder **JustLease-maandbedrag** (typografisch, geen getal/prijsclaim). Losse rekeningen **smelten** naar één strak bedrag. Labels links (animatie, leesbaar): Verzekering · Wegenbelasting · Onderhoud · Reparaties · Banden · Pechhulp. | Rechts: **ÉÉN VAST MAANDBEDRAG** · extra: **GEEN CHAOS. WEL OVERZICHT.** | VO: “losse rekeningen… één vast maandbedrag”; whoosh + “clean snap” SFX. |
| **0:10–0:17** | **Scène 3 — 7 zekerheden.** Witte Twingo in **heldere studio**; groot **oranje vlak** in BG (en optioneel zacht lichtblauw accent zoals referentie). Naast auto: **7 checkboxes** die **één voor één** oplichten met vinkje. Subtiele badge: **Keurmerk Private Lease**. | **7 ZEKERHEDEN** · **ALLES HELDER. ALLES INBEGREPEN.** Checklist: 1 Verzekering · 2 Wegenbelasting · 3 Onderhoud · 4 Reparatie · 5 Banden · 6 Pechhulp · 7 Vervangend vervoer | VO: “zeven zekerheden… waar je aan toe bent”; tick-SFX per item (subtiel). |
| **0:17–0:22** | **Scène 4 — Einde lease.** Nette **eindinspectie**: onafhankelijke inspecteur loopt rustig rond de auto met **tablet**. **Vergelijking in beeld:** Links kolom **VAGE INSPECTIE?** met **rode kruizen**; rechts **EERLIJKE INNAMEMATRIX** met **blauwe vinkjes**. Tablet toont duidelijke **goedkeuring** (check / “helder” scherm — geen kleine type). | **GEEN VERRASSINGEN AAN HET EINDE.** | VO: “Ook aan het einde… transparant”; zachte bevestigings-SFX op goedkeuring. |
| **0:22–0:27** | **Scène 5 — Slimme consument.** Ontspannen bestuurder laadt **weekendtassen** in de witte Twingo; licht, zonnig, positief. Glimlach, instappen, rustig wegrijden (geen snelle actie). | **SLIMMER MET JE GELD.** · **MEER VRIJHEID.** | VO: “JustLease. De slimme deal…” kan hier starten of doorlopen naar eindshot — kies één vloeiende montage. |
| **0:27–0:30** | **Scène 6 — CTA.** **Hero shot** Twingo op **wit** met **groot oranje vlak**; **JustLease-logo** of **kenteken** duidelijk in beeld. | **DIT IS DE SLIMME DEAL.** · **GA NAAR JUSTLEASE.NL** | VO eindigt op merknaam + Twingo; muziek piekt licht; optioneel laatste tick op logo. |

---

## Art direction (kort)
- **Type:** Zwaar, geometrisch sans (bijv. condensed variant voor koppen); voldoende regelafstand; **geen kleine copy**.
- **Kleuren:** Wit dominant; **donkerblauw** voor primaire tekst/UI; **oranje** voor vlakken en accenten; rood alleen voor kruizen scène 4.
- **Pace:** Rustige montage; **geen** snelle stroboscopische cuts.
- **Negatief:** Geen donkere “sport” grade, geen drukke straten als BG, geen prijs in euro in beeld, geen vergelijking met concurrenten, geen extra automerken.

---

## Levering checklist (voor editor)
- [ ] 16:9 master, 30:00s exact of eindframe hold tot 30:00s
- [ ] Veilige titelzone voor social crop (tekst binnen centrale 90% breedte)
- [ ] NL spelling gecontroleerd (o.a. “wéér”, “één”, “innamematrix”)
- [ ] Eindkaart: merk + URL leesbaar min. 2 seconden
