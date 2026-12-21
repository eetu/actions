# actions

GitHub Actions shared by eetu's repositories. Pin each by commit, with its version beside it,
and let Dependabot's `github-actions` updates move the pin.

## release-notes

A tag's GitHub release notes are its version's section of `CHANGELOG.md`
([Keep a Changelog](https://keepachangelog.com/en/1.1.0/)) and the compare link from the
changelog's link reference, ending at the tag:

```markdown
### Fixed

- `thing` crashed on an empty file.

**Full Changelog**: https://github.com/owner/repo/compare/v1.0.0...v1.0.1
```

A prerelease (`v1.1.0-rc.1`) gets its own section if the changelog has one, else its base
version's. A version whose link reference is no compare link, as the first release's is, gets no
link. The action fails when the changelog has no section for the tag, so a step that only reads
the notes is a check a release can stop at.

| input       | default            | what                                                                                  |
| ----------- | ------------------ | ------------------------------------------------------------------------------------- |
| `tag`       | `github.ref_name`  | the release's tag                                                                     |
| `changelog` | `CHANGELOG.md`     | the changelog, relative to the workspace                                              |
| `create`    | `false`            | create the release, titled with the tag, a prerelease for a `-` version, unless it exists |
| `token`     | `github.token`     | the token that creates it (`contents: write`)                                         |

Its output `notes-file` names a file holding the notes.

Before publishing, a check:

```yaml
- uses: actions/checkout@<sha> # v7.0.1
- uses: eetu/actions/release-notes@<sha> # v1.0.0
```

After publishing, the release:

```yaml
github-release:
  needs: publish
  runs-on: ubuntu-latest
  permissions:
    contents: write
  steps:
    - uses: actions/checkout@<sha> # v7.0.1
    - uses: eetu/actions/release-notes@<sha> # v1.0.0
      with:
        create: true
```

A release made with assets passes `steps.<id>.outputs.notes-file` to its own
`gh release create --notes-file`.

On a machine, `release-notes/release-notes.sh <tag> [changelog]` prints the notes, so a
release already published can be rewritten from the changelog:

```sh
release-notes.sh v1.0.1 | gh release edit v1.0.1 --notes-file -
```

## dependabot

On every pull request, holds `.github/dependabot.yml` to the house defaults, and lets a
Dependabot pull request merge itself:

- Every update waits out a cooldown of `default-days: 7` or more. A code ecosystem (npm,
  cargo, pip, uv, terraform…) also has `groups` and `semver-major-days: 14`,
  `semver-minor-days: 7` and `semver-patch-days: 5` or more. docker, docker-compose and
  github-actions take `default-days` alone: the `semver-*` keys break their parsing.
- A Dependabot pull request gets GitHub's auto-merge (squash), so it merges once the required
  checks pass. Auto-merge has to be allowed on the repository
  (`gh api -X PATCH repos/<owner>/<repo> -F allow_auto_merge=true`).
- A GitHub Actions bump changes a workflow file, which `GITHUB_TOKEN` can't merge. With a
  GitHub App (Contents, Pull requests and Workflows read and write, installed on the
  repository), the App turns on auto-merge and these merge themselves too. Its client ID and
  private key go in the repository's **Dependabot** secrets, as a workflow Dependabot starts
  reads no other secrets. Without them, an Actions bump is merged by hand.

```yaml
name: Dependabot

on:
  pull_request:

jobs:
  dependabot:
    runs-on: ubuntu-latest
    timeout-minutes: 5
    permissions:
      contents: write
      pull-requests: write
    steps:
      - uses: actions/checkout@<sha> # v7.0.1
        with:
          persist-credentials: false
      - uses: eetu/actions/dependabot@<sha> # v1.3.0
        with:
          app-client-id: ${{ secrets.AUTOMERGE_APP_CLIENT_ID }}
          app-private-key: ${{ secrets.AUTOMERGE_APP_PRIVATE_KEY }}
```

`automerge: false` keeps the check alone. On a machine, `dependabot/check.sh [file]` runs the
check (it needs [yq](https://github.com/mikefarah/yq) 4).

## renovate

`renovate/default.json`, a preset with the same defaults for a repository Renovate updates:
`config:recommended`, a release age of 7 days (14 for a major, 5 for a patch) before an update
is proposed, and the Dependabot groups, opened on Mondays. An ecosystem's patches and its minors
from 1.0 on come in one pull request, while a major or a minor below 1.0 comes alone; families that must move together (svelte, vite, test, axum,
tokio, utoipa, opentelemetry) and an ecosystem's formatters each come in their own, majors
included; every GitHub Actions update comes in one. New pull requests have no hourly limit,
which would hold a repository that runs Renovate once on a Monday to 2 a week. Images from a registry that publishes no
release times (GHCR, Quay, ECR) come without a release age. Pin it to a tag, which Renovate
then keeps up to date:

```json
{ "extends": ["github>eetu/actions//renovate/default#v1.2.0"] }
```

## License

MIT
