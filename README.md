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

## License

MIT
