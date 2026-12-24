# Onboarding — Fresh Clone Setup

Do this once after cloning the repo. You can also let your AI agent do it: open the repo in your agent, say "onboarding", and it will follow the section in `AGENTS.md`.

## 1. Check prerequisites

```bash
bash scripts/check-prereqs.sh
```

Install anything missing (example for Arch/Omarchy):

```bash
sudo pacman -S --needed texlive-basic texlive-latexextra texlive-fontsextra texlive-langenglish texlive-xetex adobe-source-serif-fonts poppler
# Arial for the default template:
paru -S ttf-ms-fonts
```

Agent skills used by the workflow:

```bash
npx skills add https://github.com/petergyang/no-ai-slop --skill no-ai-slop
npx skills add https://github.com/coreyhaines31/marketingskills --skill copywriting
```

Optional: an email MCP server with a sending account if you want the agent to send application emails. See [codefuturist/email-mcp](https://github.com/codefuturist/email-mcp).

## 2. Fill your master CV facts

Replace every `<...>` placeholder in `core/FULL_CONTENT.md` with your real details:

- Contact and target roles
- Work experience, with the exact tech stack per project (this file is the ground truth; agents must not invent stacks)
- Projects, education, certifications, proficiency notes

Leave anything you don't have as a placeholder, or delete the section.

## 3. Create and compile your master resume

```bash
cd resume-ats
cp Your_Name_Resume.tex Your_Name_<Target_Role>.tex
# edit Your_Name_<Target_Role>.tex with your details
xelatex -interaction=nonstopmode Your_Name_<Target_Role>.tex
pdfinfo Your_Name_<Target_Role>.pdf | grep Pages
```

Update the filename references in `AGENTS.md` if you rename the template. Update the **Key Facts** table in `AGENTS.md` with your real facts. Keep the resume to 1 page by default; 2 pages only when the real content reasonably needs it (hard max 2).

## 4. Set up tracking

`core/TRACKING.md` is ready to use; add a row for every application. You can delete the example row.

## 5. Optional: email MCP

If your agent has an email MCP server ([codefuturist/email-mcp](https://github.com/codefuturist/email-mcp)) configured with a sending account, the workflow drafts application emails, shows the full body in chat, and asks for approval before sending. If you don't use it, delete the email sending steps from `AGENTS.md` or ignore them; emails stay as drafts in `emails/<Company> - <Year>/emails.md`.

## 6. First application

Share a job flyer with the agent. It will:

1. Research the company and create `emails/<Company> - <Year>/` with `flyer.md`, a tailored CV (`polished-cv/<Name>_<Role_Name>_<Company>.tex` + `.pdf`), and `emails.md`
2. Add a row to `core/TRACKING.md`
3. Show the draft email in chat and ask whether to send it

## Privacy reminder

Keep your filled repo private: `core/FULL_CONTENT.md`, CV PDFs, and `emails/` contain personal data. This upstream template is public and sanitized; push your changes to your own private repo.
