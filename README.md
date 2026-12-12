# cblevins.com

Content served from [cblevins.com](https://cblevins.com).

## Layout

- `site/`: everything in this folder is published to the site
- `deploy.sh`: uploads `site/` to S3 and clears the CloudFront cache

## Deploy

Sign in with `aws login`, then preview and publish:

```bash
./deploy.sh --dry-run
./deploy.sh
```

Deploying deletes any file in the bucket that isn't in `site/`.
