#!/usr/bin/env bash
# Publish site/ to cblevins.com. Pass --dry-run to preview the changes.
set -euo pipefail
cd "$(dirname "$0")"

# The bucket keeps its name from the app it used to serve.
BUCKET="glass-to-glass"
DISTRIBUTION_ID="E2364N1GKLPY0"

case "${1:-}" in
  "") ;;
  --dry-run)
    aws s3 sync site/ "s3://$BUCKET" --delete --exclude "*.DS_Store" --dryrun
    exit
    ;;
  *)
    echo "Usage: ./deploy.sh [--dry-run]" >&2
    exit 2
    ;;
esac

aws s3 sync site/ "s3://$BUCKET" --delete --exclude "*.DS_Store"
aws cloudfront create-invalidation --distribution-id "$DISTRIBUTION_ID" \
  --paths "/*" --no-cli-pager
