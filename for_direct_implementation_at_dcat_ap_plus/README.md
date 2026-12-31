# The version in the prefix of DCAT-AP+

Files for [dcat-ap-plus](https://github.com/nfdi-de/dcat-ap-plus), ready to copy. They put the version into the prefix `dp`
of each published schema file:

```yaml
version: "0.1.0rc6"
prefixes:
  dp: https://w3id.org/nfdi-de/dcat-ap-plus/v0.1.0rc6/
```

So `dp` always stands for one version. Another profile declares the version that it builds on as `dp`, and imports
`dp:schema/dcat_ap_plus`. LinkML only accepts this if both files give `dp` the same meaning. That is why DCAT-AP+ has to
publish its version in the same form.

On `main`, nothing changes: `dp` has no version there. The release workflow writes it, nobody has to do it by hand.

## How to use these files

Copy the content of [`copy_to_repo_root`](copy_to_repo_root) into the root folder of dcat-ap-plus, before its next release:

| File | Change |
|---|---|
| `.github/workflows/deploy-docs.yaml` | For a version tag, it runs `just prepare-website` instead of `just gen-doc`. |
| `.github/workflows/pypi-publish.yaml` | It writes the version into the prefix before it builds the Python package. |
| `project.justfile` | Two new commands, `prepare-website` and `prepare-package`. |
| `docs/versioning.md` | A new section explains this to others. |
| `versioning.toml` | New. The prefix and the address of the schema. |
| `scripts/freeze_imports.py` | New. The same script as in chem-dcat-ap, where its tests are. |

The first four are based on `main` at commit 173b4cd3. If one of them has changed since then, merge both versions. In
`docs/versioning.md`, only the section *Versions in addresses* is new.

Everything else stays as it is, also the release itself: push a tag.

- Copy
  [the files for chem-dcat-ap](https://github.com/HendrikBorgelt/test_chemDCAT_ap_versioning_freeze/tree/main/for_direct_implementation_at_chemdcat_ap)
  before the next release of DCAT-AP+ as well. So far, chem-dcat-ap imports `latest`, and declares `dp` without a version.
- `dcat_ap_linkml.yaml` is published without changes, because no other schema imports it.
- Classes and slots without a term from another vocabulary get a new address with each release, for example
  `https://w3id.org/nfdi-de/dcat-ap-plus/v0.1.0rc6/SupportiveEntity`. The same applies to the SHACL shapes.
- To see the result before, run for example `just prepare-website v0.1.0rc6`. It writes to `docs/` and `tmp/`, to files that
  Git ignores.

[The Docker test in the test repository of chem-dcat-ap](https://github.com/HendrikBorgelt/test_chemDCAT_ap_versioning_freeze/tree/main/tests/docker)
plays through the releases of both repositories with these files.
