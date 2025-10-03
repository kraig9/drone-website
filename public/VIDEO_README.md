Place background video files in `public/videos/` so the homepage can reference them directly. The view will prefer `public/videos/background.*` and fall back to `public/background.*` for compatibility.

Files (preferred location)
- public/videos/background.mp4  (H.264 baseline/main, ~720p or 480p recommended)
- public/videos/background.webm (VP9/VP8 optional for better compression)
- public/videos/poster.jpg (optional poster image shown while the video loads)

Fallback (legacy)
- public/background.mp4
- public/background.webm

Recommendations
- Keep clips short (10-20s) and loop friendly.
- Aim for 2-8MB per video for good load times; compress using HandBrake or ffmpeg.
- Ensure videos are muted if you want autoplay to work reliably across browsers.

If you prefer not to host a video, remove the <video> element from `app/views/home/index.html.erb` or rely on the poster image located in `public/`.
