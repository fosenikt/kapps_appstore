# Kapps.no

Kapps.no is closed. This repository now holds one static page that says so: `index.html`, served by nginx.
No login, form, database, tracking or external resources.

- Try it: `docker compose up -d --build`, then open port 8070.
- A push to `main` builds `fosenikt/kapps-site`. Production is the `kapps` stack in `fosenikt/docker-internal`.
- The old app store (API, frontend and scheduler) is retired and must not be started again.
  The code is in the git history, last in commit `169e7d1`.
