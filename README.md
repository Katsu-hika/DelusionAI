# chatia_proj

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Expression Sheets

Each visual novel scenario supports up to **10 optional expression sheets**.
Every sheet is a zip containing PNG files named exactly:

```
neutral.png, happy.png, sad.png, angry.png, surprised.png, flustered.png, smug.png
```

When importing a character or scenario package, expression sheet zips are
matched by name:

| Zip file name                | Expression sheet |
| ---------------------------- | ---------------- |
| `expressions.zip`            | Sheet 1 (legacy standard set) |
| `expressions +18.zip`        | Sheet 2 (legacy NSFW set) |
| `expressions sheet 3.zip`    | Sheet 3 |
| ...                          | ... |
| `expressions sheet 10.zip`   | Sheet 10 |

`expressions_sheet_3.zip`, `expressions-sheet-3.zip` and
`expressionssheet3.zip` are also accepted. Missing sheets are simply skipped,
so a package may contain only Sheet 1, only Sheets 1 and 2, or any combination
up to Sheet 10.

Group visual novels use the same sheet system. In the group expression editor, choose a sheet and save it to copy that sheet from each character scenario into the group scenario.

## OpenRouter Models and Providers

When the OpenRouter API profile is selected, use **Browse OpenRouter Models** to search the model catalog by name, id or description. After choosing a model, the **Provider** dropdown lists every provider that serves that model.

Selecting a provider whitelists only that provider for requests (`provider.only` with `allow_fallbacks: false`). Selecting **Auto** omits provider routing so OpenRouter chooses automatically.
