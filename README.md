# Bambuddy with the camera on printer cards

An unofficial build of [Bambuddy](https://github.com/maziggy/bambuddy) (AGPL-3.0)
with one change: a button on the Printers page that shows the live camera inside
M/L/XL printer cards. Proposed upstream in
[#2519](https://github.com/maziggy/bambuddy/issues/2519); this repo goes away if
it lands there. Please don't report problems with this image to Bambuddy.

- `card-camera.patch` is the whole change.
- The workflow checks for a new stable release every 6 hours. It applies the
  patch, builds the interface, runs its tests, and puts it on top of the
  official image (arm64 only): `ghcr.io/sandcheeeez/bambuddy-card-camera:latest`.
- If the patch stops applying, the run fails and `latest` stays as it was.
- To go back to the official build, set the image in `docker-compose.yml` to
  `ghcr.io/maziggy/bambuddy:latest`, then `docker compose pull && docker compose up -d`.
