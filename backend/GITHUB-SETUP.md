# GitHub verification setup

1. Create a GitHub fine-grained personal access token owned by the GitHub account that can read the company repository.
2. Give it access to the target repository and set **Contents** to **Read-only**.
3. Copy `backend/.env.example` to `backend/.env` and set:

```env
GITHUB_ORG=your-company-org
GITHUB_REPO=your-repository
GITHUB_TOKEN=github_pat_your_token
PYTHON_EXECUTABLE=C:/Python314/python.exe
```

`GITHUB_REPO` may also be `owner/repository`. Restart the Node server after changing `.env`.
If both `GITHUB_TOKEN` and a token saved in the manager settings are configured, `GITHUB_TOKEN` takes precedence. GitHub verification uses this token; `GEMINI_API_KEY` is a separate key used only for code assessment.
If verification reports GitHub API `401 Bad credentials`, update the GitHub personal access token (not the Gemini key). The token must belong to an account with access to the repository and have **Contents: Read-only** permission. On a `401`, the backend also tries the manager-saved GitHub token if one is configured.

When assigning a task, enter the exact repository path in **GitHub file path**, for example `src/components/Feature.jsx`. Moving a task to `in_progress` or `completed` then checks that file through the GitHub Contents API. Once the company account is configured, a task without a file path cannot be verified and cannot be marked `completed`.