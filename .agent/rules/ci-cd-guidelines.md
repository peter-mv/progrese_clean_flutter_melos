# CI/CD & Git Workflow

- **Version Control:** Commits must follow the [Conventional Commits](www.conventionalcommits.org) standard.
- **GitHub Actions:** 
  - The pipeline must run on every Pull Request.
  - It must include: `melos run analyze`, `melos run test`, and `supabase db verify`.
- **Deployment:** Production deployment is automatic only if the GitHub Actions pipeline finishes successfully (green).
