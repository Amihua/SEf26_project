# WolfGuard Project 3 poster

The submission-ready PDF is `WolfGuard_Project3_Poster.pdf`. Its editable
source is the neighboring SVG and uses only repository evidence assets.

Regenerate the three QR codes from `Project2`:

```bash
dart --packages=.dart_tool/package_config.json \
  ../Project3_Work/WolfGuard/poster/generate_qr.dart
```

The generator also writes exact grayscale pixels under
`/tmp/wolfguard_qr_raw`. Encode those without resizing so every QR module stays
an integer number of pixels:

```bash
gst-launch-1.0 -q filesrc location=/tmp/wolfguard_qr_raw/qr_repo.gray ! rawvideoparse format=gray8 width=444 height=444 framerate=1/1 ! videoconvert ! pngenc snapshot=true ! filesink location=../Project3_Work/WolfGuard/poster/assets/qr_repo.png
gst-launch-1.0 -q filesrc location=/tmp/wolfguard_qr_raw/qr_forum.gray ! rawvideoparse format=gray8 width=492 height=492 framerate=1/1 ! videoconvert ! pngenc snapshot=true ! filesink location=../Project3_Work/WolfGuard/poster/assets/qr_forum.png
gst-launch-1.0 -q filesrc location=/tmp/wolfguard_qr_raw/qr_walkthrough.gray ! rawvideoparse format=gray8 width=636 height=636 framerate=1/1 ! videoconvert ! pngenc snapshot=true ! filesink location=../Project3_Work/WolfGuard/poster/assets/qr_walkthrough.png
```

Embed all raster assets, then convert the self-contained SVG with LibreOffice
Draw:

```bash
dart ../Project3_Work/WolfGuard/poster/embed_poster_assets.dart \
  ../Project3_Work/WolfGuard/poster/WolfGuard_Project3_Poster.svg \
  /tmp/WolfGuard_Project3_Poster.embedded.svg
libreoffice --headless --convert-to pdf \
  --outdir /tmp /tmp/WolfGuard_Project3_Poster.embedded.svg
```

Copy the resulting PDF to `WolfGuard_Project3_Poster.pdf` after visual and QR
validation.

The PDF must remain one US Letter landscape page. Before submission, scan all
three QR codes and confirm that the walkthrough URL resolves after the Sihao
branch is merged to `main`.
