#!/usr/bin/env bash
# Checks every example: terraform fmt, then terraform init (without a backend)
# and terraform validate. To check against a provider that is not published
# yet, point PIRATETM_PROVIDER_DIR at a checkout of piratetm-tf-provider: it is
# built into a local provider mirror that terraform init installs it from.
set -euo pipefail

cd "$(dirname "$0")/.."
terraform fmt -recursive -check .

if [[ -n "${PIRATETM_PROVIDER_DIR:-}" ]]; then
  version="0.1.0"
  work="$(mktemp -d)"
  target="$(go env GOOS)_$(go env GOARCH)"
  dir="$work/mirror/registry.terraform.io/piratetm/piratetm/$version/$target"
  mkdir -p "$dir"
  (cd "$PIRATETM_PROVIDER_DIR" && GOWORK=off go build -o "$dir/terraform-provider-piratetm_v$version" .)
  export TF_CLI_CONFIG_FILE="$work/terraformrc"
  cat > "$TF_CLI_CONFIG_FILE" <<EOF
provider_installation {
  filesystem_mirror {
    path    = "$work/mirror"
    include = ["registry.terraform.io/piratetm/piratetm"]
  }
  direct {
    exclude = ["registry.terraform.io/piratetm/piratetm"]
  }
}
EOF
fi

status=0
data="$(mktemp -d)"
while IFS= read -r dir; do
  echo "==> $dir"
  # Providers go to a throw-away data directory, never into the examples.
  export TF_DATA_DIR="$data/$(echo "$dir" | tr '/.' '__')"
  if ! (cd "$dir" && terraform init -backend=false -upgrade -input=false -no-color >/dev/null && terraform validate -no-color); then
    status=1
  fi
done < <(find . -name '*.tf' -not -path '*/.terraform/*' -not -path './modules/*' -exec dirname {} \; | sort -u)

exit "$status"
