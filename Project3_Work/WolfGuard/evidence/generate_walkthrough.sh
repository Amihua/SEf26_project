#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "${script_dir}/../../.." && pwd)"
media_dir="${script_dir}/media"
output="${1:-${repo_root}/Project2/docs/videos/WolfGuard Project3 Walkthrough.webm}"

gst-launch-1.0 -q -e \
  concat name=walk ! videoconvert ! \
    vp8enc deadline=1 cpu-used=8 target-bitrate=2500000 keyframe-max-dist=125 ! \
    webmmux ! filesink location="${output}" \
  filesrc location="${media_dir}/m4_rehearsal.png" ! pngdec ! \
    imagefreeze num-buffers=300 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="WOLFGUARD · PROJECT 3 DELTA WALKTHROUGH" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Inherited WolfBite, extended—not rewritten · Group 12" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m4_rehearsal.png" ! pngdec ! \
    imagefreeze num-buffers=450 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="BEFORE · PRODUCT LOOKUP + BASKET" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Fork 7b55bf1 · 377 inherited Flutter tests · old behavior preserved" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m1_report.png" ! pngdec ! \
    imagefreeze num-buffers=625 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M1 · WHOLE-BASKET CHECKOUT PREFLIGHT" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Every line classified: covered · self-pay · blocked · unknown" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m2_repair_preview.png" ! pngdec ! \
    imagefreeze num-buffers=625 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M2 · PREVIEW BEFORE MUTATION" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Before vs projected-after · Cancel is a no-op · Apply is atomic" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m3_catalog_candidate.png" ! pngdec ! \
    imagefreeze num-buffers=625 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M3 · EVIDENCE-SAFE APL REPLACEMENT" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Concrete provider + inherited AplService · exact UPC · package size stays unknown" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m4_rehearsal.png" ! pngdec ! \
    imagefreeze num-buffers=500 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M4 · CREDENTIAL-FREE REHEARSAL" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Public /wolfguard-rehearsal route · synthetic data only · no account required" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m4_rehearsal_after_apply.png" ! pngdec ! \
    imagefreeze num-buffers=500 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M4 · RECALCULATE + SAFE HANDOFF" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="After explicit apply: 0 blocked · 0 unknown · reviewed before QR" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m4_rehearsal_after_apply.png" ! pngdec ! \
    imagefreeze num-buffers=625 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="ENGINEERING EVIDENCE · CURRENT SIHAO SHA" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="674/674 Flutter tests · 92.98% coverage · analyzer 0 · web release build PASS" \
      valignment=bottom halignment=center font-desc="Sans Bold 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m1_report.png" ! pngdec ! \
    imagefreeze num-buffers=625 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="M0 · OLD INSTRUMENT PRESERVED, NEW CLAIM MEASURED" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Inherited M0 13/13 · M0-WG 42/42 · fixture +20 pp · participant claim: NOT VERIFIED" \
      valignment=bottom halignment=center font-desc="Sans Bold 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m3_catalog_candidate.png" ! pngdec ! \
    imagefreeze num-buffers=500 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="AUDIENCE · WIC SHOPPERS BEFORE CHECKOUT" \
      valignment=top halignment=center font-desc="Sans Bold 14" \
      shaded-background=true ypad=12 ! \
    textoverlay text="Catch conflicts early · explain uncertainty · never claim official benefit approval" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk. \
  filesrc location="${media_dir}/m4_rehearsal_after_apply.png" ! pngdec ! \
    imagefreeze num-buffers=250 ! videoconvert ! videoscale add-borders=true ! \
    video/x-raw,width=1280,height=720,framerate=25/1,pixel-aspect-ratio=1/1 ! \
    textoverlay text="WOLFGUARD — FIX THE BASKET BEFORE THE REGISTER" \
      valignment=center halignment=center font-desc="Sans Bold 16" \
      shaded-background=true ! \
    textoverlay text="Repository · evidence · runbook linked from README" \
      valignment=bottom halignment=center font-desc="Sans 10" \
      shaded-background=true ypad=12 ! queue ! walk.

printf 'Created %s\n' "${output}"
