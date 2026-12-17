# Notice 101 — Project Prototype & Assessment Specification

> Source: `assessment_brief.pdf`

## 1. Project Goal
Build **Notice 101**, a calm, clear, scannable single-screen notice board for students:
- Students see a list of notices where **unread items stand out** (obvious without colour alone) and **read items fade back**.
- Tapping a notice **expands it in place** to show the full text (no separate detail screen) and **marks it read immediately** (optimistic UI update, unread badge counts down at once).
- A failed save **rolls back kindly** to unread and shows a friendly snackbar/banner with a **Retry** action (no raw error messages).

---

## 2. Design Direction & Visual Tokens
- **Mood**: Calm, clear, and scannable.
- **Suggested Palette**:
  - Primary Accent (Teal): `#0891B2`
  - Light Tint / Surface Accent: `#E6F6FA`
  - Dark Ink / Text: `#0F2530`
  - Error / Alert: `#E5484D`
- **Theming**: Colours and spacing sourced from the app theme, supporting **Light and Dark mode**.

---

## 3. Screens & Required States

### Core Flows (Page 1 Wireframes)
1. **Notices List**:
   - Top bar: `Notices` title + `Mark all read` action.
   - Filter chips: `All`, `Unread` (with unread count badge), plus category chips (`Exams`, `Classes`).
   - Notice cards: Category icon tile, bold title (unread) / muted title (read), metadata (`<time> · <category>`), and `New` indicator on unread cards.
   - Pull to refresh.
2. **Notice Opened (In Place)**:
   - Tapping a card expands it smoothly in place to reveal the full body text.
   - Immediately marks the notice as read and decrements the unread count.
3. **Save Failed (Rollback)**:
   - If saving fails, the item rolls back to unread and a dark floating snackbar/banner appears: `"Couldn't mark as read"` with a `RETRY` button.

### Fetch / List States (Page 2 Wireframes)
1. **Loading State**:
   - Display **skeleton placeholders** (matching card rows).
   - Keep Mock API delay enabled (5-second delay for visual verification).
2. **Empty State**:
   - Global empty: circular icon badge + `"No notices yet"` + `"New notices from your school show up here"`.
   - Unread filter empty: friendly empty view (`"You're all caught up"`).
3. **Error State**:
   - Circular warning icon badge + `"Couldn't load notices"` + `"Check your connection and try again."` + `Retry` button.

---

## 4. Functional Requirements

### Must Have
- **Repository + Mock API**: Fetch notices through a repository backed by a mock API (Dio mock adapter or fake class serving local JSON with configurable delay, e.g., 5s for loading state verification).
- **Filter & Refresh**: `All` / `Unread` filter chips, unread count badge, and pull-to-refresh.
- **Optimistic Updates & Rollback**:
  - Optimistic mark-as-read on card open and `Mark all read`.
  - Roll back state and show Retry snackbar if the mock save fails.
  - **Protect against double taps** during in-flight actions.
- **Persistence**:
  - Keep read flags in memory inside the mock API so subsequent `GET` calls return the updated state.
  - Persist read flags in local storage (`SharedPreferences`) so read state survives an app restart.
- **Deterministic Debug Error Switch**: No random errors; provide a small debug toggle that forces the next load or save to fail once so error state and rollback can be reliably demonstrated.

### Bonus (Optional)
- Category filter chips (`Exams`, `Classes`, `General`).
- Swipe to mark read or unread with undo.
- Attachment chip when a notice includes a link.

---

## 5. Mock API Contract

| Method & Endpoint | Response (`200`) | Notes |
| :--- | :--- | :--- |
| `GET /notices` | `{ "server_time": "...", "notices": [...] }` | Returns all notices |
| `GET /notices?filter=unread` | `{ "server_time": "...", "notices": [...] }` | Returns only `is_read: false` |
| `POST /notices/{id}/read` | `{ "id": "...", "is_read": true }` | Marks one notice as read |
| `POST /notices/read-all` | `{ "updated": <count> }` | Marks all notices as read |

---

## 6. Mock Data Schema & Starter Records
- Target: **12 fictional notices** in English & Bangla (`id`, `category`, `title_en`, `title_bn`, `body_en`, `body_bn`, `published_at`, `is_read`).
- Categories: `classes`, `general`, `exams`.
- Starter entries from `assessment_brief.pdf`:
  - `n_001` (`classes`, `09:45:00`, `is_read: false`): `"Class rescheduled"` / `"ক্লাসের সময় পরিবর্তন"`
  - `n_002` (`general`, `11:59:59`, `is_read: true`): `"Holiday notice"` / `"ছুটির বিজ্ঞপ্তি"`
  - `n_003` (`exams`, `16:00:01`, `is_read: false`): `"Exam reminder"` / `"পরীক্ষার অনুস্মারক"`
  - `n_004` (`general`, `17:30:00`, `is_read: true`): `"App update available"` / `"অ্যাপের নতুন সংস্করণ এসেছে"`
  - `n_005` (`classes`, `19:00:00`, `is_read: true`): `"Live class recording available"` / `"লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে"`

---

## 7. Architecture, Stack & Deliverables
- **Stack**: Latest stable Flutter, Dart 3, `flutter_riverpod` + `riverpod_annotation` codegen, `go_router`, `dio`, `freezed`, `easy_localization` (Bangla & English, no hard-coded user text).
- **Layering**: `features/<name>/{data,domain,presentation}` — **screens must never import the data layer**.
- **Security**: Mock data only, no real API keys.
- **Deliverables**:
  - Git repository with at least 3 meaningful commits.
  - `flutter analyze` clean and code formatted (`dart format`).
  - `README.md` covering how to run, key decisions, what was cut, future improvements, and an AI usage log (all prompts one by one).
  - Screenshots of every screen on one phone + a 30-second screen recording.
