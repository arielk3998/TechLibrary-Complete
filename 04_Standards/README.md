# Coding Standards & Style Guides

The Standards domain tracks the policies that keep our source trees readable, secure, and interoperable. It centralizes corporate style guides, RFC mirrors, and the playbooks we use to approve or retire standards across stacks.

## Scope
- Language and framework style manuals (C++, C#, Python, web)
- Protocol and data-format specifications that influence developer experience
- Governance workflows for lint rules, documentation templates, and exceptions
- Accessibility and data-validation rules that ship with every product

## Folder map
| Path | Description |
| --- | --- |
| `04_Standards/CodingStandards` | Mirrored external style guides such as Google C++ or PSR |
| `04_Standards/StyleGuides` | Organization-authored standards and samples |
| `04_Standards/Protocols` | RFC/JEP/IETF specs referenced by platform teams |
| `04_Standards/DataValidation` | Schema and payload validation standards |
| `04_Standards/Accessibility` | WCAG-derived guidance |
| `04_Standards/Guides` | Internal runbooks, templates, and matrices |

## Contribution checklist
1. Mirror upstream sources into the correct subfolder and cite provenance in `_META/RESOURCE_MANIFEST.json`.
2. Update `ResourceIndex.md` and regenerate hashes via `_Tools/automation/verify-manifest.ps1`.
3. Describe any automation changes (lint configs, CI enforcement) in the Update Log.
4. When retiring a guide, move it to `Archive/` and record the decision in `ArchiveIndex.md`.
