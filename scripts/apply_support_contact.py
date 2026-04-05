#!/usr/bin/env python3
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

if len(sys.argv) != 2:
    print("Usage: apply_support_contact.py <support-email>", file=sys.stderr)
    sys.exit(1)

email = sys.argv[1].strip()
if not email or "@" not in email or "." not in email.split("@")[-1]:
    print(f"Refusing invalid email: {email!r}", file=sys.stderr)
    sys.exit(2)

updates: dict[Path, list[tuple[str, str]]] = {
    ROOT / "docs" / "support.md": [
        (
            "- External dependency: the monitored production inbox has not been created or confirmed in this workspace",
            f"- Production inbox: `{email}` is the monitored support contact for launch",
        ),
        (
            "- Submission rule: do not publish the support page or paste a support email into App Store Connect until inbox ownership is real and monitored",
            "- Submission rule: publish the support page and App Store Connect contact fields only with this monitored inbox",
        ),
        (
            "Production support email: `TBD by launch ops`",
            f"Production support email: `{email}`",
        ),
        (
            "The planned launch target remains an initial response within `3` business days, but that promise should only be published once an owner is assigned to the inbox.",
            f"The launch support inbox is `{email}`. Initial response target remains within `3` business days.",
        ),
    ],
    ROOT / "docs" / "app-store-metadata.md": [
        (
            "- Support inbox: `TBD by launch ops`; the repo does not yet contain a real monitored production contact",
            f"- Support inbox: `{email}`",
        ),
        (
            "Until launch ops finishes the inbox and hosting work, treat these URLs as planned targets, not as already-live submission values.",
            "Treat these URLs as submission values only after the pages are published publicly over HTTPS and verified.",
        ),
    ],
    ROOT / "site" / "index.html": [
        (
            "This checked-in site package is ready for launch ops, but it is not yet the live public\n            support surface. Insert the real monitored support inbox before publishing this page.",
            f"This public support surface uses the monitored launch inbox <strong>{email}</strong>. Publish only after the final hosted URLs are verified.",
        ),
        (
            "Publish this static site to a public HTTPS URL only after the real support inbox has been\n        inserted, then use the live privacy and support links in App Store Connect.",
            "Publish this static site to a public HTTPS URL, verify the live privacy and support pages, then use those live links in App Store Connect.",
        ),
    ],
    ROOT / "site" / "support" / "index.html": [
        (
            "Night Forecast support should be reachable without login walls or account setup. This\n          page is a launch template and should not be published until the monitored production\n          contact has been inserted.",
            f"Night Forecast support is reachable without login walls or account setup. Contact the monitored launch inbox at <strong>{email}</strong>.",
        ),
        (
            "<p><strong>Support email:</strong> add the monitored production inbox before publishing</p>",
            f"<p><strong>Support email:</strong> <a href=\"mailto:{email}\">{email}</a></p>",
        ),
        (
            "Repo package ready. Live support ownership is still an external launch-ops step.",
            "Repo package is live-ready. Keep this inbox monitored during launch.",
        ),
        (
            "<li>create and monitor the production support inbox</li>",
            f"<li class=\"status-ok\">monitor the production support inbox: {email}</li>",
        ),
        (
            "<li>insert that inbox here and on the home page</li>",
            "<li class=\"status-ok\">insert the inbox here and on the home page</li>",
        ),
    ],
}

changed: list[str] = []
for path, replacements in updates.items():
    text = path.read_text()
    original = text
    for old, new in replacements:
        if old not in text:
            print(f"Expected text not found in {path}: {old!r}", file=sys.stderr)
            sys.exit(3)
        text = text.replace(old, new)
    if text != original:
        path.write_text(text)
        changed.append(str(path.relative_to(ROOT)))

print("Updated files:")
for rel in changed:
    print(f"- {rel}")
