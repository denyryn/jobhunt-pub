# Job Hunt Workspace Template

A lightweight, AI-agent-friendly setup for running a job search from plain Markdown and LaTeX: one master CV reference, an application tracker, per-company application folders, and a tailored ATS resume.

## What's inside

```
.
├── AGENTS.md              # Rules for AI agents working in this repo
├── core/
│   ├── FULL_CONTENT.md    # Master CV facts (single source of truth)
│   └── TRACKING.md        # Application tracker
├── docs/
│   └── STRATEGY.md        # Application and outreach strategy
├── emails/
│   ├── README.md          # Per-company folder conventions
│   └── <Company> - <Year>/
│       ├── flyer.md       # Job posting + company research
│       ├── emails.md      # Recruiter email thread / draft
│       └── polished-cv/   # Tailored CV (LaTeX + PDF)
└── resume-ats/
    └── Your_Name_Resume.tex   # Master ATS resume
```

## Quick start

1. Fill in `core/FULL_CONTENT.md` with your real experience, skills, education, projects, and certifications. Do not add anything you cannot back up.
2. Copy `resume-ats/Your_Name_Resume.tex` to a name that matches your field, replace the placeholders, and compile.
3. Update `core/TRACKING.md` as you apply.
4. Give an AI agent a job flyer together with `AGENTS.md`; it prepares the company folder, tailored CV, and draft email.

See [ONBOARDING.md](ONBOARDING.md) for the full first-run setup, or let your agent handle it by saying "onboarding".

## Prerequisites

- **LaTeX:** XeLaTeX toolchain (`texlive-basic`, `texlive-latexextra`, `texlive-fontsextra`, `texlive-langenglish`, `texlive-xetex`) plus the fonts referenced in the resume (`adobe-source-serif-fonts` and `ttf-ms-fonts` for Arial, or change the font).
- **PDF inspection:** `poppler` (`pdfinfo`, `pdftotext`) to check page count and ATS-readable text.
- **Agent skills:** `no-ai-slop` (mandatory audit before delivering CVs, emails, or flyers) and `copywriting` (writing guidance for outreach and application copy).
  - `npx skills add https://github.com/petergyang/no-ai-slop --skill no-ai-slop`
  - `npx skills add https://github.com/coreyhaines31/marketingskills --skill copywriting`
- **Optional email MCP:** `email-mcp` ([codefuturist/email-mcp](https://github.com/codefuturist/email-mcp)) with a configured sending account if you want the agent to send approved application emails.

## Compile the ATS resume

```bash
cd resume-ats
xelatex -interaction=nonstopmode Your_Name_Resume.tex
pdfinfo Your_Name_Resume.pdf | grep Pages
```

## Privacy

This template intentionally contains no real personal data. Keep `core/FULL_CONTENT.md`, generated CVs, and `emails/` private in your own copy.
