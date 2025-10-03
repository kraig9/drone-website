# README

This README would normally document whatever steps are necessary to get the
application up and running.

Notes about background video
---------------------------

Place your background video files in `public/videos/` named `background.mp4` and/or `background.webm` (preferred). The view will prefer `public/videos/background.*` and fall back to `public/background.*`.
Use short, optimized clips (10-20s), H.264 or VP9, and provide a poster image (for example `public/videos/poster.jpg` or the existing `public/dji_fly_20250928_191658_0434_1759103042791_timed.jpg`) to improve perceived load time. Ensure videos are sized for web (720p or 480p) and compressed to keep them under ~5-10MB for acceptable load times.

The homepage now includes a blurred autoplay, muted, looped background video. If you don't want a video, remove the `video` element from `app/views/home/index.html.erb` or place a lightweight poster image only.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Cloudflare Tunnel (local dev)

To expose your local app on port 3001 via a Cloudflare tunnel for testing:

- Install cloudflared (see Cloudflare docs).
- Authenticate with Cloudflare: `cloudflared tunnel login`.
- Create a named tunnel if desired: `cloudflared tunnel create dev-tunnel`.
- Optionally edit `.cloudflared/example-config.yml` to set hostname and credentials-file.
- Run the helper which will try a named tunnel and fall back to a quick tunnel:

```bash
./scripts/run_cloudflared_tunnel.sh --name dev-tunnel --port 3001
```

Notes:
- You must have a Cloudflare account and appropriate permissions. This script does not create DNS records for you.
- If you prefer a quick temporary tunnel without creating a named tunnel, omit `--name` and the script will run `cloudflared tunnel --url` pointed at localhost:3001.
