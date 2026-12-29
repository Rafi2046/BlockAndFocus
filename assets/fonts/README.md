# Fonts

Both families are licensed under the SIL Open Font License 1.1. Each license
ships in `assets/licenses/` and is registered with `LicenseRegistry` in
`lib/core/licenses.dart`, so it appears on the app's licenses page.

| Family | Files | Source | License |
|---|---|---|---|
| Anek Bangla (EkType) | `AnekBangla-SemiCondensed{SemiBold,Bold,ExtraBold}.ttf` | google/fonts `ofl/anekbangla/AnekBangla[wdth,wght].ttf` | `AnekBangla-OFL.txt` |
| Hind Siliguri (Indian Type Foundry) | `HindSiliguri-{Regular,Medium,SemiBold}.ttf` | google/fonts `ofl/hindsiliguri/` (static, unmodified) | `HindSiliguri-OFL.txt` |

## Reserved Font Name

Neither license declares a Reserved Font Name: the copyright lines contain no
"with Reserved Font Name" clause. The generated Anek Bangla statics may
therefore keep the name "Anek Bangla". Re-check this if a font is updated.

## Regenerating the Anek Bangla statics

Flutter does not reliably map `fontWeight` to a variable font's axes, so
three static weights are generated once, at the named SemiCondensed width
(87.5), with fontTools (not a project dependency):

```sh
python3 -m venv /tmp/fontenv && /tmp/fontenv/bin/pip install fonttools==4.60.2
for w in 600:SemiBold 700:Bold 800:ExtraBold; do
  /tmp/fontenv/bin/fonttools varLib.instancer 'AnekBangla[wdth,wght].ttf' \
    wght=${w%%:*} wdth=87.5 --update-name-table \
    -o AnekBangla-SemiCondensed${w##*:}.ttf
done
```

## Metrics

Anek Bangla's natural line height (hhea ascent + descent) is 1.87; Hind
Siliguri's is 1.62. Heading styles use 1.9 so Bangla conjuncts never clip.

## Digits

Both fonts' default digits are proportional, Latin and Bangla. Any changing
number (the timer) lays out each digit in a fixed-width cell: see
`TimeDisplay`.
