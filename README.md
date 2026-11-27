# 📘 apostila — Claude Code skill

**[Português](#português) · [English](#english)**

---

## Português

Skill do Claude Code que gera **apostilas de estudo ou revisão** a partir do seu próprio material, filtrando apenas o conteúdo que você precisa.

### Como funciona
1. Você envia o **material completo** (PDF, slides, DOCX, texto, fotos, links) e o **conteúdo a filtrar** (tópicos, edital, capítulos…).
2. O Claude mostra um **mapa**: tópicos encontrados, superficiais e ausentes.
3. Ele pergunta, uma coisa por vez: nível de ensino e finalidade → modo (**estudo consolidado** ou **revisão pré-prova**) → formato (**PDF** ou **HTML**) → se deve pesquisar na internet os tópicos ausentes/superficiais → se quer **flashcards do Anki**.
4. A apostila é salva na sua **Área de Trabalho** como `apostila-<conteudo>.pdf` (ou `.html`).

Toda apostila termina com **Questões de Fixação** e um **Gabarito Comentado** separado. Conteúdo vindo da internet é marcado como "📎 Complemento externo", com fontes.

### Instalação
```sh
git clone https://github.com/barboprado/SKILL-Apostila.git ~/.claude/skills/apostila
```
No Windows: `%USERPROFILE%\.claude\skills\apostila`. Depois, basta pedir ao Claude: *"faça uma apostila deste material sobre X"*.

### Requisitos
- Claude Code
- Google Chrome, Chromium ou Microsoft Edge (para gerar PDF). Sem eles, a apostila é entregue em HTML.

---

## English

A Claude Code skill that builds **study or review handouts** from your own material, filtered to only the content you need.

### How it works
1. You provide the **full material** (PDF, slides, DOCX, text, photos, links) and the **content to filter** (topics, syllabus, chapters…).
2. Claude shows a **map**: topics found, shallow, and missing.
3. It asks, one at a time: education level and purpose → mode (**consolidated study** or **pre-exam review**) → format (**PDF** or **HTML**) → whether to research missing/shallow topics online → whether you want **Anki flashcards**.
4. The handout is saved to your **Desktop** as `apostila-<content>.pdf` (or `.html`).

Every handout ends with **practice questions** and a separate **commented answer key**. Content from the web is marked as "📎 External supplement", with sources.

### Install
```sh
git clone https://github.com/barboprado/SKILL-Apostila.git ~/.claude/skills/apostila
```

### Requirements
- Claude Code
- Google Chrome, Chromium or Microsoft Edge (for PDF output). Without them, the handout is delivered as HTML.

## License
[MIT](LICENSE)
