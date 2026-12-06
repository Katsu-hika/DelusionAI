# DelusionAI

Another interactive AI-powered roleplay app but with visual novel style.
Warning: That github page is still on barebones, you won't find a complete information here.

## Getting Started

This project is made entirely on Flutter and half of it is vibecoded because... yeah, I have no much free time to put effort on that.

## Expression Sheets

Expression sheets belong to the **character**, and a character can have any number of sheets. Think of them as different outfits for the same character.

An expression sheet contains a maximum of 7 expressions:
```
Neutral, happy, sad, angry, surprised, flustered, smug
```

Expression sheets can be managed from the character profile: **Edit Character Expressions**.

Every sheet is a zip containing PNG files named exactly:

```
neutral.png, happy.png, sad.png, angry.png, surprised.png, flustered.png, smug.png
```

When importing a **character package**, expression zips are matched by name:

| Zip file name                | Expression sheet |
| ---------------------------- | ---------------- |
| `expressions.zip`            | Character Sheet 1 (legacy standard set) |
| `expressions +18.zip`        | Character Sheet 2 (legacy nsfw set) |
| `expressions sheet 3.zip`    | Character Sheet 3 |
| ...                          | ... |
| `expressions sheet 11.zip`   | Character Sheet 11 |

`expressions_sheet_3.zip`, `expressions-sheet-3.zip` and
`expressionssheet3.zip` are also accepted. There is no fixed upper sheet limit.

## Visual Novel Scenarios
They are the starting point—the context for the interaction with a character. A character can have an unlimited number of scenarios, and each scenario can include its own background image as well as a specific expression sheet for the character to use.

Visual Novel Scenarios can be imported from a zip containing the JSON greeting and the background image.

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


As for the rest, I’ll leave it to you to discover on your own for now. The app is very easy and simple to use. Someday I will add more info for that page.
