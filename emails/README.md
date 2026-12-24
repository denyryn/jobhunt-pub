# emails/

One folder per company applied, named `<Company> - <Year>`.

```
emails/
└── <Company> - <Year>/
    ├── flyer.md          # Job posting details, company research, fit notes
    ├── emails.md         # Email thread / draft with recruiter
    └── polished-cv/      # Tailored CV for this specific role
```

## Folder structure

### `flyer.md`
Capture the job posting: what the company does, role title, key requirements, preferred skills, and why the candidate is a fit. Paste the JD verbatim.

### `emails.md`
Email thread with the recruiter/HM. Chronological, latest on top. Include subject line, sender, date, body. Keep latest application email as a ready-to-send draft when not sent yet.

### `polished-cv/`
Role-specific CV. Copy the master ATS resume from `resume-ats/` and tweak bullets/keywords to match the JD. Compile the PDF here.

```
polished-cv/
├── <Name>_<Role_Name>_<Company>.tex   # tailored
└── <Name>_<Role_Name>_<Company>.pdf   # compiled
```

**File naming rule:** `<Name>_<Role_Name>_<Company>.tex` / `.pdf`, where `<Role_Name>` is the role applied for and `<Company>` is the folder prefix, with spaces in either replaced by underscores (e.g. `Jane_Doe_Junior_Developer_Acme.pdf`). `.tex` and `.pdf` share the same basename. Compile with:

```bash
xelatex -interaction=nonstopmode <Name>_<Role_Name>_<Company>.tex
```

**Attachment rule:** every application email must attach this tailored `polished-cv/<Name>_<Role_Name>_<Company>.pdf`. Never send without it, and never attach the master resume instead. If the flyer asks for a portfolio or other documents, include them too (or ask the user if a required file is missing).

## Agents — first steps

1. Check `../core/TRACKING.md` for overall status
2. Check if `emails.md` has interview dates or follow-ups due
3. Read `flyer.md` to understand the role
4. Compare `polished-cv/<Name>_<Role_Name>_<Company>.tex` against the JD and tune keywords/bullets
5. Recompile if changes were made
6. If the flyer has an email address and the email is not sent yet: show the full email body in chat and ask the user whether to send it via the email MCP
