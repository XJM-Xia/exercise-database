# MoveKit Exercise Database

<p align="center">
  <a href="https://movekit-dev.github.io/exercise-database/"><img src="https://img.shields.io/badge/697-Exercises-0ea5e9?style=for-the-badge" alt="697 Exercises" /></a>
  <a href="./data/i18n/index.json"><img src="https://img.shields.io/badge/13-Languages-10b981?style=for-the-badge" alt="13 Languages" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-CC_BY_4.0-6366f1?style=for-the-badge" alt="CC BY 4.0 License" /></a>
  <a href="https://movekit-dev.github.io/exercise-database/setup.html"><img src="https://img.shields.io/badge/Zero_API_Key-Static_CDN-f59e0b?style=for-the-badge" alt="Zero API Key" /></a>
  <a href="https://movekit.com/docs/agents/mcp?utm_source=github&utm_medium=readme&utm_campaign=exercise-database"><img src="https://img.shields.io/badge/MCP-Ready-ec4899?style=for-the-badge" alt="MCP Ready" /></a>
</p>

Open JSON and CSV dataset of <!-- movekit:count -->697<!-- /movekit:count --> exercises across **13 languages** (English + `pt-BR`, `es`, `de`, `fr`, `it`, `tr`, `pl`, `ko`, `ja`, `hi`, `ar`, `zh-CN`) with canonical names, gym aliases, <!-- movekit:muscles -->16<!-- /movekit:muscles --> primary muscles, <!-- movekit:equipment -->29<!-- /movekit:equipment --> equipment types, <!-- movekit:patterns -->14<!-- /movekit:patterns --> movement patterns, MET estimates, mechanic/force tags, legacy ExerciseDB & `free-exercise-db` ID crosswalks, and watermarked 3D MP4 evaluation previews. An open, zero-key ExerciseDB alternative backed by MoveKit's commercial 3D animation library.

<p align="center">
  <strong>
    <a href="https://movekit-dev.github.io/exercise-database/">Live Interactive 3D Exercise Browser</a>
    &nbsp;|&nbsp;
    <a href="https://movekit-dev.github.io/exercise-database/setup.html">Setup: starter code, agent prompt, data files, SQL export</a>
    &nbsp;|&nbsp;
    <a href="https://movekit.com/packs?utm_source=github&utm_medium=readme&utm_campaign=exercise-database">Clean Commercial 3D Packs</a>
    &nbsp;|&nbsp;
    <a href="https://github.com/movekit-dev/movekit">TypeScript SDK &amp; CLI</a>
    &nbsp;|&nbsp;
    <a href="https://github.com/movekit-dev/agent-skills">Agent Skills &amp; MCP</a>
  </strong>
</p>

<table>
  <tr>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/barbell-bench-press/poster-thumb.webp" alt="Barbell Bench Press 3D evaluation preview" width="100%" /><br />
        <sub><b>Barbell Bench Press</b></sub>
      </a>
    </td>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/barbell-squat/poster-thumb.webp" alt="Barbell Squat 3D evaluation preview" width="100%" /><br />
        <sub><b>Barbell Squat</b></sub>
      </a>
    </td>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/barbell-deadlift/poster-thumb.webp" alt="Barbell Deadlift 3D evaluation preview" width="100%" /><br />
        <sub><b>Barbell Deadlift</b></sub>
      </a>
    </td>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/pull-ups/poster-thumb.webp" alt="Pull Ups 3D evaluation preview" width="100%" /><br />
        <sub><b>Pull Ups</b></sub>
      </a>
    </td>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/dumbbell-lateral-raise/poster-thumb.webp" alt="Dumbbell Lateral Raise 3D evaluation preview" width="100%" /><br />
        <sub><b>Dumbbell Lateral Raise</b></sub>
      </a>
    </td>
    <td align="center" width="16.6%">
      <a href="https://movekit-dev.github.io/exercise-database/">
        <img src="https://previews.movekit.com/exercises/kettlebell-swing/poster-thumb.webp" alt="Kettlebell Swing 3D evaluation preview" width="100%" /><br />
        <sub><b>Kettlebell Swing</b></sub>
      </a>
    </td>
  </tr>
</table>

If this dataset saves you time, [star it on GitHub](https://github.com/movekit-dev/exercise-database) to help other developers find it.

<p align="center">
  <em>Structured exercise metadata and 12-language i18n packs in <code>data/</code> are free for commercial and indie apps under CC BY 4.0 (see <a href="./ATTRIBUTION.md">ATTRIBUTION.md</a>). Watermarked 3D MP4 <code>preview</code> and WebP <code>poster</code> URLs on <code>previews.movekit.com</code> are for development, staging, and evaluation only; clean unwatermarked high-resolution H.264 MP4s and audited coaching cues ship via MoveKit.</em>
</p>

[Live Exercise Browser](https://movekit-dev.github.io/exercise-database/) | [Setup](https://movekit-dev.github.io/exercise-database/setup.html) | [Explore in Datasette Lite](https://lite.datasette.io/?csv=https://raw.githubusercontent.com/movekit-dev/exercise-database/main/data/exercises.csv) | [Live JSON source](https://movekit.com/catalog.json) | [Attribution Guide](./ATTRIBUTION.md)

## Free vs. Paid

| | Free (`exercise-database`) | Paid Packs (one-time) |
| --- | --- | --- |
| **Exercise metadata** | All <!-- movekit:count -->697<!-- /movekit:count --> exercises + 12-language i18n + crosswalks (CC BY 4.0) | All owned exercises + audited coaching cues (no attribution needed) |
| **3D MP4 videos & posters** | Watermarked 480p evaluation previews on `previews.movekit.com` (dev/staging only, no SLA) | Clean unwatermarked loopable high-resolution H.264 MP4s + exact first-frame posters (self-host offline or on your own CDN) |
| **Pricing** | US$0 | One-time purchase: Starter US$<!-- movekit:price-starter -->199<!-- /movekit:price-starter -->, Home US$<!-- movekit:price-home -->269<!-- /movekit:price-home -->, Gym US$<!-- movekit:price-gym -->329<!-- /movekit:price-gym -->, Complete US$<!-- movekit:price-complete -->399<!-- /movekit:price-complete --> (localized by country; API included) |
| **Upgrade path** | Build against canonical `id` and `slug` | Run `npx movekit import` or unzip pack; flip `mode: "local"` |

---

## Quickstart (no API key)

Every JSON and CSV file is mirrored on jsDelivr CDN and refreshed automatically as the MoveKit library grows:

| Endpoint | Contents |
| --- | --- |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/exercises.json` | All <!-- movekit:count -->697<!-- /movekit:count --> exercises with MET, mechanic, forceType, and isUnilateral (JSON) |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/exercises.csv` | All <!-- movekit:count -->697<!-- /movekit:count --> exercises (CSV) |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/taxonomies.json` | All <!-- movekit:muscles -->16<!-- /movekit:muscles --> muscles, <!-- movekit:equipment -->29<!-- /movekit:equipment --> equipment types, <!-- movekit:difficulties -->3<!-- /movekit:difficulties --> difficulties, and <!-- movekit:patterns -->14<!-- /movekit:patterns --> patterns |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/i18n/index.json` | Manifest of all 12 localized packs (`pt-BR, es, de, fr, it, tr, pl, ko, ja, hi, ar, zh-CN`) |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/i18n/{locale}.json` | Translated exercise names, localized aliases, 1-line summaries, muscles, equipment, patterns, and difficulties |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/crosswalk-exercisedb.json` | Equipment-guarded legacy ExerciseDB ID -> MoveKit `id` / `slug` crosswalk |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/crosswalk-free-exercise-db.json` | Equipment-guarded `yuhonas/free-exercise-db` ID -> MoveKit `id` / `slug` crosswalk |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/muscles/{slug}.json` | Exercises by primary muscle (`chest.json`, `quadriceps.json`, `back.json`, ...) |
| `https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/equipment/{slug}.json` | Exercises by equipment (`barbell.json`, `dumbbell.json`, `bodyweight.json`, ...) |

The [setup page](https://movekit-dev.github.io/exercise-database/setup.html) has starter code for Next.js, React Native, Flutter, SwiftUI and Python, a prompt for coding agents, every data file with its address, a PostgreSQL, SQLite, MySQL or SQL Server `.sql` export built in your browser, and a tester for legacy ID crosswalk lookups.

Pin a release tag like `@v1.0.20261206` in production for an immutable metadata snapshot. Use the `preview` and `poster` URLs in development and staging only, then switch to self-hosted media before launch.

**JavaScript / React (dev & staging preview, 1-line switch to paid)**

```tsx
import { createExerciseMediaResolver } from "movekit";

const res = await fetch(
  "https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/muscles/chest.json",
);
const catalog = await res.json();

// Dev/staging only: watermarked previews from previews.movekit.com.
// When you upgrade, swap `catalog` to `./movekit/catalog.json` and flip `mode` to "local".
const media = createExerciseMediaResolver({ mode: "preview", catalog });
const { videoUrl, posterUrl } = media.resolve("barbell-bench-press");

// <video src={videoUrl} poster={posterUrl} autoPlay loop muted playsInline />
console.log(videoUrl, posterUrl);
```

**Look up legacy IDs from ExerciseDB or `free-exercise-db`**

The maps cover a subset of each dataset. [Check your IDs and current coverage](https://movekit-dev.github.io/exercise-database/setup.html#migrate) before migrating workout logs.

| ID map | Source IDs matched | Exact | Alias | Close |
| --- | ---: | ---: | ---: | ---: |
| [ExerciseDB](./data/crosswalk-exercisedb.json) | 340 (25.7%) | 114 | 64 | 162 |
| [`free-exercise-db`](./data/crosswalk-free-exercise-db.json) | 281 (31.9%) | 128 | 73 | 80 |

Unmatched IDs return `undefined` in the lookup below. Keep the original ID for those entries and review `close` matches before replacing any IDs.

```ts
const crosswalk = await fetch(
  "https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/crosswalk-exercisedb.json",
).then((r) => r.json());

// O(1) lookup from legacy 4-digit ExerciseDB ID to canonical MoveKit slug
const match = crosswalk.byLegacyId["0025"];
// -> { movekitId: "19", movekitSlug: "barbell-bench-press", confidence: "exact", ... }
```

**Python**

```python
import json, urllib.request

url = "https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/exercises.json"
with urllib.request.urlopen(url) as res:
    db = json.load(res)

dumbbell_chest = [
    (e["id"], e["name"], e["met"], e["preview"]) for e in db["exercises"]
    if "Chest" in e["primaryMuscles"] and "Dumbbell" in e["equipment"]
]
print(len(dumbbell_chest), dumbbell_chest[:3])
```

<details>
<summary>Swift, Flutter, and SQLite / Postgres seed examples</summary>

**Swift (iOS / SwiftUI)**

```swift
struct ExerciseCatalog: Decodable {
    let count: Int
    let exercises: [Exercise]
}

struct Exercise: Decodable, Identifiable {
    let id: String
    let slug: String
    let name: String
    let aliases: [String]
    let primaryMuscles: [String]
    let secondaryMuscles: [String]
    let equipment: [String]
    let difficulty: String
    let durationSeconds: Double
    let met: Double
    let mechanic: String?
    let forceType: String
    let isUnilateral: Bool
    let url: String
    let poster: String
    let preview: String
}

let url = URL(string: "https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/exercises.json")!
let (data, _) = try await URLSession.shared.data(from: url)
let catalog = try JSONDecoder().decode(ExerciseCatalog.self, from: data)
```

**Dart / Flutter**

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

final res = await http.get(Uri.parse(
  'https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/equipment/bodyweight.json',
));
final data = jsonDecode(res.body) as Map<String, dynamic>;
final first = (data['exercises'] as List).first as Map<String, dynamic>;
print('${first['name']} (MET ${first['met']}): ${first['preview']}');
```

**SQLite (one-liner from CSV)**

```bash
curl -fsSL https://cdn.jsdelivr.net/gh/movekit-dev/exercise-database@main/data/exercises.csv -o exercises.csv
sqlite3 exercises.db ".mode csv" ".import exercises.csv exercises"
sqlite3 exercises.db "SELECT id, name, met, equipment FROM exercises WHERE primaryMuscles LIKE '%Chest%' LIMIT 5;"
```

</details>

## 12-Language i18n Pack (13 Languages Total)

Unlike legacy datasets that only translate instructions while leaving exercise names and equipment in English, MoveKit ships full localized canonical names, localized gym aliases, 1-line catalog descriptions, muscles, equipment labels, movement patterns, and difficulty labels in 12 additional languages (plus English):

<!-- movekit:i18n-table:start -->

| Locale | Native Name | Direction | Exercises | Static JSON |
| --- | --- | --- | ---: | --- |
| `pt-BR` | Português (Brasil) | LTR | 697 / 697 | [`data/i18n/pt-BR.json`](./data/i18n/pt-BR.json) |
| `es` | Español | LTR | 697 / 697 | [`data/i18n/es.json`](./data/i18n/es.json) |
| `de` | Deutsch | LTR | 697 / 697 | [`data/i18n/de.json`](./data/i18n/de.json) |
| `fr` | Français | LTR | 697 / 697 | [`data/i18n/fr.json`](./data/i18n/fr.json) |
| `it` | Italiano | LTR | 697 / 697 | [`data/i18n/it.json`](./data/i18n/it.json) |
| `tr` | Türkçe | LTR | 697 / 697 | [`data/i18n/tr.json`](./data/i18n/tr.json) |
| `pl` | Polski | LTR | 697 / 697 | [`data/i18n/pl.json`](./data/i18n/pl.json) |
| `ko` | 한국어 | LTR | 697 / 697 | [`data/i18n/ko.json`](./data/i18n/ko.json) |
| `ja` | 日本語 | LTR | 697 / 697 | [`data/i18n/ja.json`](./data/i18n/ja.json) |
| `hi` | हिन्दी | LTR | 697 / 697 | [`data/i18n/hi.json`](./data/i18n/hi.json) |
| `ar` | العربية | RTL | 697 / 697 | [`data/i18n/ar.json`](./data/i18n/ar.json) |
| `zh-CN` | 简体中文 | LTR | 697 / 697 | [`data/i18n/zh-CN.json`](./data/i18n/zh-CN.json) |

<!-- movekit:i18n-table:end -->

All 12 locales are listed in [`data/i18n/index.json`](./data/i18n/index.json) and can be previewed live in the [Interactive Browser](https://movekit-dev.github.io/exercise-database/). Paid step-by-step coaching cues remain excluded from the open repo.

## How it compares (legal clarity vs legacy datasets)

| | MoveKit `exercise-database` | `yuhonas/free-exercise-db` | `hasaneyldrm/exercises-dataset` | ExerciseDB (AscendAPI) |
| --- | --- | --- | --- | --- |
| **Exercises** | <!-- movekit:count -->697<!-- /movekit:count --> (modern gym, home, mobility & Suspension Straps) | 880 (2012-era static archive) | 1,324 (static mirror) | 1,500 free V1 / paid tiers |
| **Languages** | **13** (EN + 12 full localized names, aliases, muscles, equipment & summaries) | English only | English names (10 instruction languages) | English |
| **Derived metadata** | `aliases`, `met`, `mechanic`, `forceType`, `isUnilateral`, multi-equipment arrays | `force`, `mechanic`, single equipment | Single equipment, body part, target | Single equipment, body part, target |
| **ID crosswalks** | Built-in `crosswalk-exercisedb.json` & `crosswalk-free-exercise-db.json` | None | None | None |
| **Visuals & codec** | Watermarked 480p 3D MP4 evaluation previews; clean loopable high-resolution H.264 MP4s via MoveKit | Static start/end JPG photos only (no animation) | 180x180 GymVisual GIFs/JPGs | 180p GIFs on free V1; paid GIF/video plans |
| **Consistent style** | Single faceless 3D anatomical figure with muscle highlights across all clips | Mixed archival gym photos | Mixed GymVisual illustrations | Mixed illustrations/videos by tier |
| **Commercial rights & legal risk** | **Clear commercial path:** CC BY 4.0 data + direct one-time commercial video license (US$<!-- movekit:price-starter -->199<!-- /movekit:price-starter --> to US$<!-- movekit:price-complete -->399<!-- /movekit:price-complete -->, self-host offline or on your own CDN) | Unlicense (static photos only) | **Media exception warning:** `NOTICE.md` states GymVisual owns media ("cloning this repo is not a license") | Recurring RapidAPI subscription; unofficial GitHub mirrors face DMCA takedowns |

*Third-party rows verified Dec 2026 against public GitHub repositories and official documentation.*

## Sample record

```json
{
  "id": "19",
  "slug": "barbell-bench-press",
  "name": "Barbell Bench Press",
  "aliases": [
    "Bench Press",
    "BB Bench Press",
    "Flat Barbell Bench Press",
    "Flat Barbell Chest Press",
    "Flat Bench Press"
  ],
  "primaryMuscles": ["Chest"],
  "secondaryMuscles": ["Triceps", "Shoulders"],
  "equipment": ["Barbell", "Bench"],
  "implementsNeeded": null,
  "movementPattern": ["Push"],
  "difficulty": "intermediate",
  "durationSeconds": 6.67,
  "met": 5.5,
  "mechanic": "compound",
  "forceType": "push",
  "isUnilateral": false,
  "packs": ["Complete Pack", "Gym Pack"],
  "url": "https://movekit.com/exercises/barbell-bench-press",
  "poster": "https://previews.movekit.com/exercises/barbell-bench-press/poster-thumb.webp",
  "preview": "https://previews.movekit.com/exercises/barbell-bench-press/video.mp4"
}
```

<details>
<summary>Full field reference (JSON Schema Draft 2020-12)</summary>

Validated by [`schema/exercise.schema.json`](./schema/exercise.schema.json):

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` | Stable numeric-string ID (same across `exercise-database`, Paid Pack ZIPs, and API v1) |
| `slug` | `string` | Canonical URL slug (`barbell-bench-press`) |
| `name` | `string` | Canonical display name |
| `aliases` | `string[]` | Alternate names and gym abbreviations (`Bench Press`, `BB Bench Press`) |
| `primaryMuscles` | `string[]` | Primary worked muscles (<!-- movekit:muscles -->16<!-- /movekit:muscles --> canonical groups) |
| `secondaryMuscles` | `string[]` | Supporting muscle groups |
| `equipment` | `string[]` | Required equipment (<!-- movekit:equipment -->29<!-- /movekit:equipment --> canonical types) |
| `implementsNeeded` | `1 \| 2 \| null` | `2` for a matched pair of dumbbells/kettlebells, `1` for one, `null` otherwise |
| `movementPattern` | `string[]` | Movement pattern (`Push`, `Pull`, `Squat`, `Hinge`, `Lunge`, `Core`, ...) |
| `difficulty` | `string` | <!-- movekit:difficulties-inline -->beginner (409), intermediate (239), or advanced (49)<!-- /movekit:difficulties-inline --> |
| `durationSeconds` | `number` | Length of the corresponding 3D animation clip in seconds |
| `met` | `number` | Estimated metabolic equivalent (MET) for calorie burn calculations |
| `mechanic` | `"compound" \| "isolation" \| null` | Movement mechanic classification (`null` for pure stretches, mobility drills, and cyclical cardio) |
| `forceType` | `"push" \| "pull" \| "static" \| "hinge" \| "other"` | Primary biomechanical force profile |
| `isUnilateral` | `boolean` | `true` for single-arm, single-leg, alternating, split-stance, or unilateral core movements |
| `packs` | `string[]` | MoveKit packs containing this exercise |
| `url` | `string` | Public MoveKit exercise page |
| `poster` | `string` | Watermarked WebP evaluation poster on `previews.movekit.com` (dev/staging only, not CC BY) |
| `preview` | `string` | Watermarked 480p 3D MP4 evaluation preview on `previews.movekit.com` (dev/staging only, not CC BY) |

</details>

## Coverage by muscle and equipment

<details open>
<summary>Primary muscles (<!-- movekit:muscles -->16<!-- /movekit:muscles -->) and top equipment slices (<!-- movekit:equipment -->29<!-- /movekit:equipment --> total)</summary>

<!-- movekit:muscles-table:start -->

| Muscle | Exercises | Static JSON |
| --- | ---: | --- |
| Quadriceps | 158 | [`data/muscles/quadriceps.json`](./data/muscles/quadriceps.json) |
| Glutes | 153 | [`data/muscles/glutes.json`](./data/muscles/glutes.json) |
| Shoulders | 114 | [`data/muscles/shoulders.json`](./data/muscles/shoulders.json) |
| Back | 98 | [`data/muscles/back.json`](./data/muscles/back.json) |
| Chest | 80 | [`data/muscles/chest.json`](./data/muscles/chest.json) |
| Core | 77 | [`data/muscles/core.json`](./data/muscles/core.json) |
| Hamstrings | 52 | [`data/muscles/hamstrings.json`](./data/muscles/hamstrings.json) |
| Trapezius | 42 | [`data/muscles/trapezius.json`](./data/muscles/trapezius.json) |
| Triceps | 37 | [`data/muscles/triceps.json`](./data/muscles/triceps.json) |
| Biceps | 35 | [`data/muscles/biceps.json`](./data/muscles/biceps.json) |
| Calves | 28 | [`data/muscles/calves.json`](./data/muscles/calves.json) |
| Forearms | 21 | [`data/muscles/forearms.json`](./data/muscles/forearms.json) |
| Lower Back | 15 | [`data/muscles/lower-back.json`](./data/muscles/lower-back.json) |
| Adductors | 12 | [`data/muscles/adductors.json`](./data/muscles/adductors.json) |
| Tibialis | 5 | [`data/muscles/tibialis.json`](./data/muscles/tibialis.json) |
| Neck | 4 | [`data/muscles/neck.json`](./data/muscles/neck.json) |

<!-- movekit:muscles-table:end -->

Top equipment slices (all <!-- movekit:equipment -->29<!-- /movekit:equipment --> listed in [`data/taxonomies.json`](./data/taxonomies.json)):

<!-- movekit:equipment-list:start -->

- Bodyweight (169): [`data/equipment/bodyweight.json`](./data/equipment/bodyweight.json)
- Dumbbell (138): [`data/equipment/dumbbell.json`](./data/equipment/dumbbell.json)
- Bench (108): [`data/equipment/bench.json`](./data/equipment/bench.json)
- Barbell (91): [`data/equipment/barbell.json`](./data/equipment/barbell.json)
- Machine (82): [`data/equipment/machine.json`](./data/equipment/machine.json)
- Cable Machine (69): [`data/equipment/cable-machine.json`](./data/equipment/cable-machine.json)
- Suspension Straps (50): [`data/equipment/suspension-straps.json`](./data/equipment/suspension-straps.json)
- Kettlebell (38): [`data/equipment/kettlebell.json`](./data/equipment/kettlebell.json)
- Box (31): [`data/equipment/box.json`](./data/equipment/box.json)

<!-- movekit:equipment-list:end -->

</details>

## Upgrade to clean 3D videos and coaching cues

Every MoveKit surface shares the same `id` and `slug` join keys. Prototype with the watermarked previews above, then upgrade without changing your data model or player code:

```bash
# Self-hosted: pull the 12 free sample clips (or every exercise you own with MOVEKIT_API_KEY)
npx movekit import

# Coding agents / AI workout coaches (Claude Code, Cursor, Codex)
npx skills add movekit-dev/agent-skills
claude mcp add --transport http movekit https://movekit.com/mcp
```

Every MoveKit pack or single exercise is a one-time purchase (Starter US$<!-- movekit:price-starter -->199<!-- /movekit:price-starter -->, Home US$<!-- movekit:price-home -->269<!-- /movekit:price-home -->, Gym US$<!-- movekit:price-gym -->329<!-- /movekit:price-gym -->, Complete US$<!-- movekit:price-complete -->399<!-- /movekit:price-complete -->, localized by country; single clips US$<!-- movekit:price-clip -->4.99<!-- /movekit:price-clip -->) that includes API access for self-hosting with no recurring fee. See [movekit.com/packs](https://movekit.com/packs?utm_source=github&utm_medium=readme&utm_campaign=exercise-database) and [movekit.com/docs](https://movekit.com/docs?utm_source=github&utm_medium=readme&utm_campaign=exercise-database).

## Frequently asked questions

### Is this a free ExerciseDB alternative without RapidAPI or rate limits?

Yes. The structured dataset (<!-- movekit:count -->697<!-- /movekit:count --> exercises in JSON and CSV across 13 languages with muscles, equipment, aliases, MET estimates, movement patterns, difficulty, and legacy ID crosswalks) is licensed under CC BY 4.0 and served statically over GitHub, jsDelivr CDN, [GitHub Pages](https://movekit-dev.github.io/exercise-database/), and [GitHub Releases](https://github.com/movekit-dev/exercise-database/releases) with no API key, no signup, and no rate limits. You can also import 12 unwatermarked sample clips keyless with `npx movekit import`.

### Can I use the JSON metadata and preview videos in a commercial fitness app?

You can use the structured metadata and i18n files in commercial and non-commercial apps under CC BY 4.0 with attribution to MoveKit (see [ATTRIBUTION.md](./ATTRIBUTION.md)). The watermarked previews on `previews.movekit.com` are for development, staging, and evaluation only. Commercial apps license clean, unwatermarked loopable high-resolution H.264 MP4 clips, exact first-frame posters, print-grade stills, and audited coaching cues via a one-time MoveKit pack (Starter US$<!-- movekit:price-starter -->199<!-- /movekit:price-starter -->, Home US$<!-- movekit:price-home -->269<!-- /movekit:price-home -->, Gym US$<!-- movekit:price-gym -->329<!-- /movekit:price-gym -->, Complete US$<!-- movekit:price-complete -->399<!-- /movekit:price-complete -->, localized by country) with no recurring fee to keep your files.

### Why use H.264 MP4 loops instead of animated GIFs in React Native, Flutter, or SwiftUI?

Loopable H.264 MP4 clips are typically 15x to 25x smaller than equivalent animated GIFs, decode in hardware instead of CPU, and pair with exact first-frame posters to avoid layout shift on workout screens. Self-host owned clips offline or from your own CDN with `expo-video`, Flutter `video_player`, SwiftUI `AVPlayer`, or HTML5 `<video autoPlay loop muted playsInline>`.

### How do I upgrade from free previews to paid MoveKit clips without rewriting my app?

Every MoveKit surface shares the same `id` and `slug` join keys. Wire your UI with `createExerciseMediaResolver({ mode: "preview", catalog })` from the `movekit` npm package while building. After buying a pack, run `npx movekit import` and switch `mode` to `"local"` (either bundled offline or pointed at your own storage/CDN via `localBaseUrl`).

### Can AI coding agents and AI workout coaches use MoveKit via MCP?

Yes. Connect the keyless remote MCP server at `https://movekit.com/mcp/catalog` (`com.movekit/exercise-catalog` in the Official MCP Registry) to search exercises and check catalogue coverage, or install the coding-agent skill with `npx skills add movekit-dev/agent-skills` for Claude Code, Cursor, and Codex.

## Refresh locally

```bash
node scripts/sync-from-catalog.mjs
node scripts/build-crosswalks.mjs
node scripts/validate.mjs
```

## License and attribution

- **Exercise metadata, crosswalks & i18n (`data/`, `schema/`):** [CC BY 4.0](./LICENSE). Free to use in commercial and non-commercial production apps with attribution (copy-paste snippets in [ATTRIBUTION.md](./ATTRIBUTION.md)):
  > Exercise data by [MoveKit](https://movekit.com), licensed under CC BY 4.0.
  (`rel="nofollow"` is fine.)
- **Scripts & static browser (`scripts/`, `index.html`, `setup.html`):** [MIT License](./LICENSE-CODE).
- **Watermarked previews (`previews.movekit.com`) and excluded media:** MoveKit 3D videos, posters, watermarked `preview` and `poster` media on `previews.movekit.com`, promotional README images, and licensed coaching instructions are **not** covered by CC BY 4.0 or MIT. Previews on `previews.movekit.com` are provided on a best-effort basis for development, staging, and evaluation only (no uptime SLA). Do not ship watermarked previews in production apps, remove watermarks, mirror or redistribute raw media, or train AI models on MoveKit animations. Coaching text readable on `movekit.com` or via the catalogue MCP server is for interactive display only and requires a MoveKit license to ship in an app. See [NOTICE](./NOTICE) and the [MoveKit License Agreement](https://movekit.com/license).
