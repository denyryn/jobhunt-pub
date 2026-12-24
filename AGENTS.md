# AGENTS.md — Job Hunt Project Guide

> Rules for AI agents working on job application materials in this repo.

---

## Project Structure

```
.
├── AGENTS.md                       # This file
├── core/
│   ├── FULL_CONTENT.md             # Master CV reference (read first)
│   └── TRACKING.md                 # Application status tracker
├── docs/                           # Strategy and analysis notes
│   └── STRATEGY.md                 # Application strategy
├── emails/                         # Per-company application folders
│   ├── README.md                   # Structure guide
│   └── <Company> - <Year>/
│       ├── flyer.md                # Job posting + company research
│       ├── emails.md               # Email thread with recruiter
│       └── polished-cv/            # Tailored CV for this role
└── resume-ats/                     # Master ATS resume (LaTeX, Letter)
    └── Your_Name_Resume.tex        # ATS-optimized content
```

---

## Onboarding (fresh clone)

If `core/FULL_CONTENT.md` still contains placeholders (e.g. `<Full Name>`), the repo is not set up yet. Before doing any application work:

1. Run an onboarding interview with the user: contact details, target roles, work history with the exact tech stack per project, projects, education, certifications. Ask in one batch, never invent facts, and leave unknowns as placeholders.
2. Fill `core/FULL_CONTENT.md`, create the master resume from `resume-ats/Your_Name_Resume.tex` with the user's name and target role, and update the **Key Facts** table below.
3. Run `bash scripts/check-prereqs.sh`, compile the resume with `xelatex`, and verify the page count with `pdfinfo`.
4. Ask whether an email MCP sending account is available and record the account name.
5. Confirm the setup with the user before their first flyer.

---

## ⚠️ Hard Rule — No Fabrication

**It's OK to:**
- Rephrase bullets for impact
- Reorder skills to match a job description
- Emphasize different parts of experience for different roles
- Remove irrelevant items per role

**It's NOT OK to:**
- Add frameworks, languages, or tools not actually used
- Add certifications, education, or tenure not actually held
- Change dates, companies, or titles

### Tech stacks per project are GROUND TRUTH

Each experience entry in `core/FULL_CONTENT.md` lists exact tech stacks per project. They are NOT interchangeable. Do not assign a stack from one project to another, add databases or frameworks a project did not use, or swap one backend for another.

When in doubt, check `core/FULL_CONTENT.md`. If it's not there, don't include it.

---

## Prerequisites

- **Email MCP (optional):** the `email` MCP server ([codefuturist/email-mcp](https://github.com/codefuturist/email-mcp)) configured with a sending account (`email.list_accounts` returns an account, write tools such as `email.send_email` enabled). Required only to send approved application emails.
- **LaTeX:** XeLaTeX toolchain (`texlive-basic`, `texlive-latexextra`, `texlive-fontsextra`, `texlive-langenglish`, `texlive-xetex`) plus `adobe-source-serif-fonts` and Arial (`ttf-ms-fonts`) for `fontspec`.
- **PDF inspection:** `poppler` (`pdfinfo`, `pdftotext`) to verify page count and ATS-readable text.
- **Skills:** `no-ai-slop` (mandatory audit before delivering any CV, email, or flyer; `npx skills add https://github.com/petergyang/no-ai-slop --skill no-ai-slop`), `copywriting` (writing guidance for outreach and application copy; `npx skills add https://github.com/coreyhaines31/marketingskills --skill copywriting`).

---

## Flyer to Application Workflow

When the user shares a job flyer:

1. Research the company; read `core/FULL_CONTENT.md`, `core/TRACKING.md`, and the master ATS CV.
2. Create `emails/<Company> - <Year>/` with `flyer.md`, the tailored CV (`polished-cv/<Name>_<Role_Name>_<Company>.tex` and compiled `.pdf`), and `emails.md`; add a row to `core/TRACKING.md`.
3. If the flyer lists an email address, draft the application email in `emails.md`. Then **show the full email body in the session chat** (To, Subject, body, attachments) and **ask the user whether to send it via the email MCP**.
4. **Always attach the tailored polished CV** (`polished-cv/<Name>_<Role_Name>_<Company>.pdf`) to every application email. Never send an application email without the CV, and never substitute the master resume for the tailored one. If the PDF is missing, compile it before sending.
5. If the flyer asks for other documents (portfolio, transcript, certificates, photo), include them as requested. Use a portfolio link or attach a portfolio file when one exists; if a required document is missing, ask the user for it before sending.
6. Send only after explicit user approval, attaching the tailored PDF and any other documents the flyer requires. Afterwards update `emails.md` and the `core/TRACKING.md` status.
7. If the flyer has no email address (website, DM, WhatsApp, form), do not send through the email MCP; show the application text if useful and explain how to submit.

---

## Progress Check-ins

When there is a natural opening (a recruiter reply, a follow-up window coming due, or the user returns to an existing application), ask the user how that application is progressing and update `core/TRACKING.md` with the latest status. Ask only when there is a real reason to; don't interrupt unrelated work.

---

## First Steps (always)

1. **Read `core/FULL_CONTENT.md`** — contains the candidate's complete CV facts
2. **Read `core/TRACKING.md`** — check application status and follow-ups due
3. **Read the master resume in `resume-ats/`** before modifying
4. **Compile after every edit** to verify the PDF still fits its target length

---

## Editing Rules

### Master ATS Resume (`resume-ats/`)

- Compile with `xelatex` (uses `fontspec`; requires `texlive-xetex` and the fonts in the template)
- Page limit: **1 page is the hard default**. Allow 2 pages only when the real content reasonably needs it, and never exceed 2 pages (Letter size)
- Single-column, no graphics, machine-parseable
- Keep `glyphtounicode` guarded for XeTeX and `\pdfgentounicode` enabled for ATS text encoding
- Clean aux files and recompile after edits

### Per-company CV files (`emails/<Company> - <Year>/polished-cv/`)

- Named `<Name>_<Role_Name>_<Company>.tex` and `.pdf` (spaces in role/company names become underscores)
- `.tex` and `.pdf` share the same basename
- Compile with `xelatex -interaction=nonstopmode <Name>_<Role_Name>_<Company>.tex`

### Both CVs

- **Page limit:** 1 page is the hard default. Allow 2 pages only when the real content reasonably needs it. Never exceed 2 pages.
- **No em-dashes (—) in body text.** Use comma, colon, period, or parentheses instead. Em-dashes in headings and structural markers (file titles, section headers, date labels, role lines) are fine.
- **Audit every CV/email/flyer edit with the `no-ai-slop` skill before delivering.** Fix what it flags: binary contrasts, colon reveals, importance puffery, summary-recap endings, and cringe one-liners or fake-profound kickers. Keep bullet prose plain and factual.

---

## Key Facts

Fill this table with the candidate's real facts before applying anywhere.

| Fact | Value |
|---|---|
| Years of experience | `<years>` |
| Location | `<city, country>` |
| Education | `<degree, institution, GPA>` |
| Core project / stack | `<project> — <stack>` |
| Applications sent | `<count>` (see `core/TRACKING.md`) |

---

## Common Tasks

### Add/remove a skill
- **Master resume:** Update the Technical Skills section
- **`core/FULL_CONTENT.md`:** Update both the table and ratings sections
- **Compile** after changes

### Add a new experience or project
- **Master resume:** Add a new entry block
- **`core/FULL_CONTENT.md`:** Add the corresponding section
- **Compile and verify** it still fits the page limit (1 page default, 2 max if reasonable)

### Tailor for a specific role
- Copy the master `.tex` into the company folder with the role-based filename
- Mention the role more prominently
- Reorder or rephrase skills/bullets to match job description keywords
- Do NOT change factual content (dates, companies, titles)

---

## What NOT to Do

- Don't change page size or margins without checking the PDF still fits the page limit (1 page default, 2 max if reasonable)
- Don't add frameworks or libraries that weren't actually used
- Don't inflate tenure, contribution percentages, or proficiency ratings
- Don't edit `core/FULL_CONTENT.md` without also updating the resume and vice versa
