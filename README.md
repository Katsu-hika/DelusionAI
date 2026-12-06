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

Expression sheets belong to the **character**, not to an individual visual novel
scenario. A character can have any number of sheets. Each VN scenario only stores
which sheet it starts with; the player can switch to any other character sheet
from the chat drawer.

Manage sheets from the character profile: **Edit Character Expressions**.
Each VN scenario stores its starting sheet; change it from the scenario menu
(**Initial Expression Sheet**) or while editing the scenario script. The sheet
chosen from the chat drawer is saved for that chat and restored when the chat is
continued.

Every sheet is a zip containing PNG files named exactly:

```
neutral.png, happy.png, sad.png, angry.png, surprised.png, flustered.png, smug.png
```

When importing a **character package**, expression zips are matched by name:

| Zip file name                | Expression sheet |
| ---------------------------- | ---------------- |
| `expressions.zip`            | Character Sheet 1 (legacy standard set) |
| `expressions +18.zip`        | Character Sheet 2 (legacy NSFW set) |
| `expressions sheet 3.zip`    | Character Sheet 3 |
| ...                          | ... |
| `expressions sheet 11.zip`   | Character Sheet 11 |

`expressions_sheet_3.zip`, `expressions-sheet-3.zip` and
`expressionssheet3.zip` are also accepted. There is no fixed upper sheet limit.

Visual novel **scenario packages ignore expression archives entirely**. Scenario
imports only restore the background and JSON greeting; expressions are managed on
the character.

Group chats use the expressions owned by each participating character; group
scenarios no longer need their own uploaded expression sheets. Each group
scenario has an **Initial Expression Sheet**, and each character's sheet chosen
inside the group chat is saved and restored per chat (falling back to the initial
sheet or that character's first available sheet when needed).

Existing expressions are migrated from scenarios to characters on database
upgrade. Different sheets with the same number are preserved under new sheet
numbers, and scenarios keep their original starting sheet.

## CG Scenes

Each single-character visual novel scenario can store multiple CG scenes. A CG
scene is a static image with a name, shown as a layer above the character sprite
and background but below the dialogue box.

- Manage CGs from the scenario menu: **Edit CG Scenes**.
- In a VN chat, open the drawer and choose **CG Scene** to select one CG or
  **None** to hide the layer.
- Only one CG is visible at a time. The selection is session-only and is never
  sent to the AI or written into the chat history.
- Deleting a CG or its scenario also removes the associated image files.

## OpenRouter Models and Providers

When the OpenRouter API profile is selected, use **Browse OpenRouter Models** to search the model catalog by name, id or description. After choosing a model, the **Provider** dropdown lists every provider that serves that model.

Selecting a provider whitelists only that provider for requests (`provider.only` with `allow_fallbacks: false`). Selecting **Auto** omits provider routing so OpenRouter chooses automatically.
