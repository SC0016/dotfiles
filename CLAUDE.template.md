# PROJECT_NAME

## Overview
Brief one-liner about what this project does.

## Tech Stack
- Language: Python 3.12 / Node 22 / Go 1.22 / Rust
- Framework: (FastAPI / React / etc.)
- Database: (PostgreSQL / SQLite / none)
- Infrastructure: Docker / bare metal

## Project Structure
```
src/          # main source code
tests/        # test files
docs/         # documentation
scripts/      # build/utility scripts
```

## Conventions
- Branch naming: `feature/xxx`, `fix/xxx`, `chore/xxx`
- Commit style: conventional commits (`feat:`, `fix:`, `chore:`)
- Code style: ruff (Python) / prettier (Node/JS) / gofmt (Go)

## Commands
```bash
# Run tests
make test

# Run linter
make lint

# Build
make build

# Deploy
make deploy
```

## Environment Variables
| Variable | Purpose |
|----------|---------|
| DATABASE_URL | Database connection string |
| API_KEY | External API key |

## Notes
- Any gotchas or special considerations
