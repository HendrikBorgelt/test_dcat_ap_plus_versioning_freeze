## Add your own just recipes here. This is imported by the main justfile.

# Overriding recipes from the root justfile by adding a recipe with the same
# name in this file is not possible until a known issue in just is fixed,
# https://github.com/casey/just/issues/2540

# Run Python tests and report test coverage
[group('special dcat-ap-plus model')]
coverage:
  uv run python -m coverage run -m pytest
  uv run python -m coverage html

# Build the website of a release, with its version in the prefix of the schema
[group('versioning')]
prepare-website version:
  rm -rf tmp/release tmp/project
  uv run python scripts/freeze_imports.py release {{version}} --out tmp/release
  uv run gen-project {{config_yaml}} -d tmp/project tmp/release/{{schema_name}}.yaml
  rm -f tmp/project/*.py
  just source_schema_dir=tmp/release dest=tmp/project gen-doc

# Put the same prefix into src/, to build the Python package of a release
[group('versioning')]
prepare-package version: && gen-python
  uv run python scripts/freeze_imports.py release {{version}} --out {{source_schema_dir}}
