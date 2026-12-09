<div align="center">

<img src="public/brand/gyro-symbol-160.png" alt="Gyro logo" width="96" height="96">

# Gyro Web

**Persian-first nutrition and health-tracking web app. Next.js 16 Progressive Web App.**

[![CI](https://github.com/CodeBase-WorkSpace/gyro-web/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/CodeBase-WorkSpace/gyro-web/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/CodeBase-WorkSpace/gyro-web?sort=semver)](https://github.com/CodeBase-WorkSpace/gyro-web/releases)
[![License: AGPL-3.0-only](https://img.shields.io/badge/license-AGPL--3.0--only-blue.svg)](LICENSE)

![Next.js](https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white)
![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-6-3178C6?logo=typescript&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind%20CSS-4-06B6D4?logo=tailwindcss&logoColor=white)
![PWA](https://img.shields.io/badge/PWA-installable-5A0FC8?logo=pwa&logoColor=white)

</div>

---

Gyro Web is the web client for Gyro. It has public nutrition tools and Persian marketing pages. Signed-in users track
foods and meals, set goals, see progress, get notifications and manage a subscription. Users can install it as a PWA.

This repository holds the frontend source, tests, build configuration, public assets and the pinned API contract. The
backend is [CodeBase-WorkSpace/gyro-api](https://github.com/CodeBase-WorkSpace/gyro-api).

## Contents

- [Features](#features)
- [Architecture](#architecture)
- [Quick start](#quick-start)
- [Validate a change](#validate-a-change)
- [Frontend and backend boundaries](#frontend-and-backend-boundaries)
- [Releases and container image](#releases-and-container-image)
- [Contributing](#contributing)
- [License](#license)

## Features

| Area | What users can do |
| --- | --- |
| Public tools | Read Persian marketing pages and use nutrition calculators without an account |
| Diary | Search foods, log meals and see daily totals |
| Goals and coach | Set nutrition goals and get nutrition coach observations |
| Progress | Log weight and follow progress views |
| Subscription | See plans, pay and see billing history |
| PWA | Install the app; manifest, service worker and icons are included |
| Admin | Manage the catalog, users, prices, promotions and notifications (admin role only) |

## Architecture

```mermaid
flowchart LR
    browser["Browser or installed PWA"] --> next
    subgraph next["Gyro Web (Next.js 16)"]
        direction TB
        marketing["(marketing) routes<br/>public pages"]
        app["(app) routes<br/>dashboard, foods, progress, billing"]
        admin["admin routes"]
        lib["lib/api<br/>typed API clients"]
    end
    next -->|"HTTPS /api/v1"| api["Gyro API<br/>(Spring Boot)"]
```

| Part | Choice |
| --- | --- |
| Framework | Next.js 16 (App Router), React 19 |
| Language | TypeScript 6 |
| Styling | Tailwind CSS 4, Vazirmatn font for Persian text |
| Forms and validation | React Hook Form, Zod |
| Auth | JWT from the API, verified with `jose` |
| API contract | Pinned [`openapi/openapi.json`](openapi/openapi.json), checked by `pnpm run contract:check` |
| Tests | Node test runner on compiled TypeScript |

## Quick start

Prerequisites: Node.js with Corepack enabled and a running local [Gyro API](https://github.com/CodeBase-WorkSpace/gyro-api).

```bash
corepack enable
pnpm install --frozen-lockfile
cp .env.example .env.local
pnpm run dev
```

The development server listens on `http://localhost:3002`. The copied environment file points to the API at
`http://localhost:8080/api/v1`. Keep the API's local CORS origin and the frontend's API base URL aligned.

For a complete local journey, start the API's PostgreSQL and Redis services, run its synthetic contributor fixture,
register a fresh local account using log-only verification, and search for `Example Oat Bowl` or `Example Lentil Soup`.
To exercise billing without a payment account, enable `BILLING_DEMO_ENABLED=true` in the API's ignored `.env` file.

## Validate a change

```bash
pnpm run typecheck
pnpm run test
pnpm run contract:check
pnpm run build
```

The contract check validates direct frontend API calls against `openapi/openapi.json`. When the API contract changes,
update the pinned artifact and its recorded digest, then review the affected request and response shapes.

Generate PWA icons on macOS with:

```bash
pnpm run icons:pwa
```

## Frontend and backend boundaries

Make frontend changes here and backend changes in `gyro-api`. The private integration repository contains deployment,
production configuration, operational documentation, and the reviewed pair of application revisions. Do not copy
production data, credentials, or private environment files into this repository.

## Releases and container image

A version tag such as `v0.1.0` starts the [release workflow](.github/workflows/release.yml). It builds the official image
with the public service URLs, pushes it to the GitHub Container Registry, and writes the image digest and the source
commit in the [GitHub release](https://github.com/CodeBase-WorkSpace/gyro-web/releases). The workflow runs only in this
repository, not in forks.

```bash
docker pull ghcr.io/codebase-workspace/gyro-web:v0.1.0
```

To build your own image, use the [`Dockerfile`](Dockerfile) and pass your own `NEXT_PUBLIC_*` build arguments. Read
[docs/rebranding.md](docs/rebranding.md) first.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before you open a change. Every pull request runs the CI checks: contract check,
typecheck, tests, production build, image build and a Gitleaks secret scan.

For security reports, follow [SECURITY.md](SECURITY.md). Do not publish exploit details in an issue.

## License

The application source is licensed under [AGPL-3.0-only](LICENSE). The Gyro name and official artwork have separate
[trademark terms](TRADEMARKS.md) and [brand-asset terms](BRAND_ASSETS.md). Independent forks must rebrand before they
are distributed or hosted as separate products. Vazirmatn remains under its
[SIL OFL-1.1 license](LICENSES/Vazirmatn-OFL-1.1.txt).
