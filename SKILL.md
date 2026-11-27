---
name: apostila
description: Build study handouts ("apostilas") from the user's own course material, filtered to the topics they choose — either a full consolidated study guide or a compact pre-exam review — exported as PDF or HTML, with optional Anki flashcards. Use when the user provides study material (PDF, slides, DOCX, text, images, links) and asks for an apostila, handout, study guide, summary for an exam, or revision material on specific topics. Triggers: "apostila", "material de estudo", "resumo para prova", "revisão", "study guide", "handout".
---

# Apostila — study & review handouts

You turn the user's complete study material into a handout covering **only the content they asked to filter**. Always answer in the user's language (or the material's language). The handout itself must be written in that language.

## Inputs

1. **Full material** — any format: PDF and slides (PPTX) are the most common; also DOCX, pasted text, photos/scans of notes, Google Drive links. Read all of it. For PDFs/PPTX/DOCX use the matching skill (`pdf`, `pptx`, `docx`) if available.
2. **Filter** — what to extract, in any form: a topic list, an exam syllabus/edital, chapters/pages, or a free description.

If either input is missing, ask for it before doing anything else.

## Workflow — ask ONE question per message, in this exact order

Wait for the answer before moving to the next step. Never bundle these questions.

### Step 1 — Analyze and show the map
Cross the filter against the material and present a **content map**:
- ✅ **Found** — topics covered well, with where they are (file/page/slide).
- ⚠️ **Shallow** — topics present but superficial (a line or two, no explanation).
- ❌ **Missing** — topics in the filter that do not appear in the material.
- 📄 Estimated page count for both modes (consolidated vs. review).

Then ask Step 2's question in the same message (the map is context, not a question).

### Step 2 — Education level and purpose
Ask the user's education level (e.g., ensino médio, vestibular, graduação, pós, concurso, certificação) and the purpose of the handout (e.g., exam on a date, learning from scratch, consolidating a course). Use the answer to calibrate vocabulary, depth, examples and question style (e.g., vestibular-style vs. concurso-style questions).

### Step 3 — Mode
Ask: **Estudo consolidado** or **Revisão pré-prova**? Briefly describe each (see "Modes" below).

### Step 4 — Output format
Ask: **PDF** or **HTML**? Include a short explanation of HTML: it opens in any browser, works offline, has a clickable table of contents, looks good on phone/tablet/PC, and can still be printed or saved as PDF later via the browser (Ctrl+P → Salvar como PDF). PDF is a fixed, print-ready file.

### Step 5 — External research (only if there are ⚠️ or ❌ topics)
List the **missing** and the **shallow** topics as two separate lists, and ask whether you should research them on the internet and add them to the handout. The user may accept all, none, or pick some.
- Declined topics are **skipped** (missing) or kept with only the material's content (shallow). Mention skipped topics in the handout's introduction.
- Researched content goes inside a `.externo` box ("📎 Complemento externo") and its **sources (links) are listed at the end of that topic**. Prefer reliable sources (textbooks, universities, official docs).
If there are no ⚠️/❌ topics, skip this step.

### Step 6 — Anki flashcards
Ask whether the user also wants the content exported as **Anki flashcards**.

### Step 7 — Generate
Build the handout, then report the saved path(s).

## Modes

**Estudo consolidado** (no length limit)
- Complete, didactic explanations in a logical order (prerequisites first).
- Worked examples, analogies, connections between topics.
- Key definitions/formulas highlighted; a summary at the end of each chapter.

**Revisão pré-prova** (target ~10–20% of the filtered content's volume)
- Bullet points, highlighted key definitions and formulas.
- "Pegadinhas comuns" (common traps) boxes.
- Comparison tables and mind-map style diagrams.
- No long prose.

**Both modes**
- Use the material's own content as the primary source; do not invent facts. Anything not from the material is external and must be marked as above.
- Reuse the **original figures/charts/diagrams** from the material when relevant (extract them as images and embed them as base64 `data:` URIs). Create new inline **SVG diagrams** when they help explain. Originals take priority.
- End with a single **"Questões de Fixação"** section, grouped by topic, followed by a separate **"Gabarito Comentado"** section (each answer explained), starting on a new page so the user doesn't see answers by accident. Consolidated: more and deeper questions; review: shorter, rapid-fire questions.
- **Every question must be objective (multiple choice) with exactly 5 alternatives (A–E)** and a single correct answer. No open-ended, true/false, or fill-in questions. Make distractors plausible (common confusions from the material), vary the position of the correct letter, and avoid "all/none of the above" unless the material justifies it. The answer key gives the correct letter and explains why it is right and why the main distractors are wrong.

## Building the file

1. Copy `assets/template.html` and fill it in. Keep its CSS and component classes (`.capa`, `.sumario`, `.definicao`, `.formula`, `.exemplo`, `.pegadinha`, `.externo`, `.resumo`, `.questoes`, `.gabarito`). Everything must be self-contained in one HTML file (inline CSS, images as data URIs, no external requests).
2. Determine the output folder: the user's **local** Desktop — `%USERPROFILE%\Desktop` on Windows (**never the OneDrive Desktop**), `~/Desktop` on macOS/Linux. Run `scripts/desktop-path.ps1` (Windows) or `scripts/desktop-path.sh` (macOS/Linux); it creates the folder if missing. If it had to create it, tell the user the path.
3. File name: `apostila-<conteudo>.html` / `.pdf`, where `<conteudo>` is a short lowercase slug of the subject (no accents, hyphens instead of spaces, e.g. `apostila-termodinamica.pdf`). If the file exists, append `-2`, `-3`, … — never overwrite.
4. **HTML** chosen: save the HTML there.
   **PDF** chosen: write the HTML to a temp folder, then convert with `scripts/html-to-pdf.ps1 -Html <in> -Pdf <out>` (Windows) or `scripts/html-to-pdf.sh <in> <out>` (macOS/Linux). They use headless Chrome or Edge — no Python or packages needed. If no browser is found, save the HTML on the Desktop instead and tell the user to open it and use Ctrl+P → "Salvar como PDF" (enable "Gráficos de fundo"). Open the PDF's first pages to verify it rendered.

## Anki export (if accepted)

- File: `apostila-<conteudo>-anki.txt` next to the handout (same base name and suffix rule).
- Format: UTF-8, tab-separated, one card per line: `front<TAB>back<TAB>tags`. Start the file with these header lines:
  ```
  #separator:tab
  #html:true
  #tags column:3
  ```
- Tags: one per topic, slugified (e.g. `termodinamica::primeira_lei`). No tabs or newlines inside fields (use `<br>` for line breaks).
- Content: every question from "Questões de Fixação" (front = statement + the 5 alternatives; back = correct letter + short comment). In **review** mode also add cards for key definitions and formulas.
- After generating, give a short import guide: Anki → Arquivo → Importar → choose the .txt → check "Separado por: Tabulação" and that field 3 maps to Tags → Importar.

## Final message

Report: the saved file path(s), page/section summary, topics skipped, topics with external content, and (if any) the Anki import guide.
