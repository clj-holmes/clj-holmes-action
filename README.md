# clj-holmes action

Action to execute [clj-holmes](https://github.com/clj-holmes/clj-holmes) in Clojure/Clojurescript projects.

> Requires a Linux runner with Docker available (e.g. `ubuntu-latest`).

# Getting Started
Simply add the following snippet to your GitHub actions workflow.

```yaml
- name: Scan
  uses: clj-holmes/clj-holmes-action@main
```

## Inputs
It's also possible to specify the following:
- `rules-repository`: public or private git repository [Default: `git://clj-holmes/clj-holmes-rules#main`]
- `output-type`: `json`, `sarif` or `stdout` [Default: `sarif`]
- `output-file`: output path relative to the workspace root [Default: `clj_holmes_scan_results.txt`]
- `fail-on-result`: `true` or `false` [Default: `false`]
- `verbose`: `true` or `false` [Default: `false`]
- `path`: relative directory within the repository to scan [Default: `.`]

```yaml
- name: Scan
  uses: clj-holmes/clj-holmes-action@main
  with:
    rules-repository: 'git://org/private-rules-repo#main'
    output-type: 'json'
    output-file: 'scan-results.json'
    fail-on-result: 'true'
  env:
    # For a private rules repository in another repo, use a PAT or GitHub App token with read access.
    GITHUB_TOKEN: ${{ secrets.RULES_REPO_TOKEN }}
```
