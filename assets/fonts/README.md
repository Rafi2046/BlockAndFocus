# Fonts

Both families are licensed under the SIL Open Font License 1.1. Each license
ships in `assets/licenses/` and is registered with `LicenseRegistry` in
`lib/core/licenses.dart`, so it appears on the app's licenses page.

| Family | Files | Source | License |
|---|---|---|---|
| Baloo Da 2 (Ek Type) | `BalooDa2-SemiBold.ttf`, `BalooDa2-Bold.ttf` | google/fonts `ofl/balooda2/BalooDa2[wght].ttf` | `BalooDa2-OFL.txt` |
| Hind Siliguri (Indian Type Foundry) | `HindSiliguri-{Regular,Medium,SemiBold}.ttf` | google/fonts `ofl/hindsiliguri/` (static, unmodified) | `HindSiliguri-OFL.txt` |

## Reserved Font Name

Neither license declares a Reserved Font Name: the copyright lines contain no
"with Reserved Font Name" clause. The generated Baloo Da 2 statics may
therefore keep the name "Baloo Da 2". Re-check this if a font is updated.

## Regenerating the Baloo Da 2 statics

Flutter does not reliably map `fontWeight` to a variable font's `wght` axis,
so two static weights are generated once with fontTools (not a project
dependency):

```sh
python3 -m venv /tmp/fontenv && /tmp/fontenv/bin/pip install fonttools==4.60.2
fonttools varLib.instancer 'BalooDa2[wght].ttf' wght=600 --update-name-table -o BalooDa2-SemiBold.ttf
fonttools varLib.instancer 'BalooDa2[wght].ttf' wght=700 --update-name-table -o BalooDa2-Bold.ttf
```

## Digits

Baloo Da 2 has tabular figures (`tnum`) for Latin digits only. Its Bangla
digits, and all Hind Siliguri digits, are proportional. Use the
`TabularDigits` approach described in CLAUDE.md for any changing number.
