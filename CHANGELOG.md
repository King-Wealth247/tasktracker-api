# Changelog

All notable changes to this project are documented in this file.

The format is based on Keep a Changelog
(https://keepachangelog.com/en/1.1.0/) and this project adheres to
Semantic Versioning (https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2027-01-02

### Added
- GET /health reports the status and version of the service.
- Create, list and complete tasks (GET, POST /tasks, PATCH complete).
- Delete a task with DELETE /tasks/<id> (#1).
- Filter the list with GET /tasks?done=true or false (#2).
- API section in the README, contribution guide, definition of done,
  issue and pull request templates.

[Unreleased]: https://github.com/King-Wealth247/tasktracker-api/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/King-Wealth247/tasktracker-api/releases/tag/v0.1.0