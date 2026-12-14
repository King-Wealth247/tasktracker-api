# Contributing to TaskTracker API

## 1. Team Workflow

We use GitHub Flow to manage contributions.

1. All development starts from the latest `main` branch.
2. Each issue must have an assigned team member.
3. Create a separate feature branch for each issue.
4. Use descriptive branch names:
   - `feat/delete-task`
   - `feat/list-filter`
5. Make small, meaningful commits using conventional commit messages.
6. Push the feature branch to GitHub.
7. Open a Pull Request (PR) targeting `main`.
8. Link the corresponding issue in the PR description.
9. The other team member reviews the code.
10. Address review comments before merging.
11. Merge only after the changes have been reviewed and checks have passed.

## 2. Work-in-Progress Limits

Our team follows these WIP limits:

| Stage | Limit |
|---|---:|
| Backlog | Unlimited |
| Ready | 4 |
| In progress | 2 |
| Review | 2 |
| Done | Unlimited |

Each team member should work on no more than one active issue at a time.

When the In progress column is full, team members should help review existing work or resolve blockers instead of starting another issue.

## 3. Definition of Done (DoD)

A user story is considered Done only when:

- [ ] The implementation satisfies all acceptance criteria.
- [ ] Relevant automated tests have been written and pass.
- [ ] Code passes the configured linting checks.
- [ ] Code follows the project's coding conventions.
- [ ] The feature has been committed and pushed to GitHub.
- [ ] A Pull Request has been opened and linked to its issue.
- [ ] The other team member has reviewed and approved the changes.
- [ ] All review comments have been resolved.
- [ ] The Pull Request has been merged into `main`.
- [ ] The associated GitHub issue has been closed.
- [ ] Relevant documentation has been updated.

## 4. Commit Message Convention

We use conventional commit messages:

- `feat:` New functionality
- `fix:` Bug fixes
- `test:` Adding or modifying tests
- `docs:` Documentation changes
- `chore:` Maintenance and configuration

Examples:

- `feat(api): add task deletion endpoint`
- `feat(api): add task filtering`
- `test(api): add deletion endpoint tests`
- `docs(api): update endpoint documentation`

## 5. Pull Request Rules

Every Pull Request must:

- Have a descriptive title.
- Explain what was changed.
- Reference the related GitHub issue.
- Include relevant test information.
- Receive approval from the other team member before merging.
