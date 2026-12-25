#!/usr/bin/env bash
set -euo pipefail
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"
helm lint --strict ./extra-objects -f extra-objects-values/k8s1bu.yaml --set tsidpAuthKey=TEST_ONLY
helm template tsidp ./extra-objects -n tsidp -f extra-objects-values/k8s1bu.yaml --set tsidpAuthKey=TEST_ONLY >/dev/null
python3 -c 'import yaml; d=yaml.safe_load(open("secrets.yaml")); assert d.get("tsidpAuthKey","").startswith("ENC[AES256_GCM,"), "tsidpAuthKey must be SOPS-encrypted"'
echo "OK"
