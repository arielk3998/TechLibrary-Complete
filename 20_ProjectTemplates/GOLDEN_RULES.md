# Project Templates Golden Rules

1. **Secure by default.** Templates must ship with secret storage, dependency pinning, and least-privilege IAM enabled.
2. **Automate everything.** CI/CD, linting, tests, and deployment workflows must execute without manual steps after cloning.
3. **Document customization points.** Highlight where teams can safely modify configs without breaking compliance.
4. **Track provenance.** Every template README lists upstream dependencies, version matrix, and verification date.
5. **No hidden drift.** Changes flow through pull requests with code reviews; never edit generated scaffolding out-of-band.
6. **AI contributions logged.** When AI updates templates, capture prompt references and human approvals in the PR.
7. **Sunset responsibly.** Archive deprecated templates with migration guidance and redirect links.
