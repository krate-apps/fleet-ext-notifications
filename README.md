<h1 align="center">Notifications</h1>

<p align="center">
  <strong>Torrent notifications via ntfy, Gotify, Slack, Pushover, or email.</strong>
</p>

<p align="center">
  <a href="https://github.com/krate-apps/fleet"><img src="https://img.shields.io/badge/Fleet-official%20extension-0B1220?logo=go&logoColor=white" alt="Fleet official extension" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT" /></a>
  <img src="https://img.shields.io/badge/version-1.0.0-informational" alt="Version 1.0.0" />
  <img src="https://img.shields.io/badge/engine-rTorrent-brightgreen" alt="rTorrent" />
</p>

<p align="center">
  <a href="#configuration">Configuration</a> ·
  <a href="#install">Install</a> ·
  <a href="https://github.com/krate-apps/fleet">Fleet</a> ·
  <a href="https://github.com/krate-apps/fleet-official-bucket">Official bucket</a> ·
  <a href="https://github.com/krate-apps/fleet-official-bucket/blob/main/extensions.md">All extensions</a> ·
  <a href="https://github.com/krate-apps/fleet/blob/main/docs/developer/create-extension.md">Create an extension</a>

</p>

---

<p align="center"><code>org.fleet.notifications</code> · official Fleet extension · SDK worker package</p>


<!-- fleet-config:start -->
## Configuration

Turn this extension **on/off** with **Extensions → Activate / Deactivate**. There is no separate Enabled checkbox in settings; Apply only saves options. After a Fleet host upgrade, use **Reload workers** if RPC returns `extension worker not active`.

### Parameters

#### Notifications settings

Turn on events, add channels with the visual builder (or Expert JSON).

| Parameter | Type | Required | Notes |
| --- | --- | --- | --- |
| Poll interval (seconds) (`intervalSec`) | number | yes | How often the worker wakes up. Placeholder: `60` Advanced (under More options). |
| Notifications on add (`notifyAdded`) | boolean | no | — |
| Notifications on finish (`notifyFinished`) | boolean | no | — |
| Notifications on remove (`notifyRemoved`) | boolean | no | — |
| Notifications on error state (`notifyError`) | boolean | no | — |
| Only label (empty = all) (`filterLabel`) | text | no | Placeholder: `tv` Advanced (under More options). |
| Name regex filter (empty = all) (`filterNameRegex`) | text | no | Placeholder: `(?i)sample` Advanced (under More options). |
| Min size MiB (0 = off) (`minSizeMB`) | number | no | Advanced (under More options). |
| Max messages per window (`rateLimitMax`) | number | no | Advanced (under More options). |
| Rate-limit window (seconds) (`rateLimitWindowSec`) | number | no | Advanced (under More options). |
| added (`templateAdded`) | text | no | {name} {hash} {size} {label} {ratio} Placeholder: `{name} added ({size})` Advanced (under More options). |
| finished (`templateFinished`) | text | no | {name} {hash} {size} {label} {ratio} Placeholder: `{name} finished` Advanced (under More options). |
| removed (`templateRemoved`) | text | no | {name} {hash} {size} {label} {ratio} Placeholder: `{name} removed` Advanced (under More options). |
| error (`templateError`) | text | no | {name} {hash} {size} {label} {ratio} Placeholder: `{name} error` Advanced (under More options). |
| Channels (JSON lines — Expert) (`channelsText`) | textarea | yes | Also editable with the visual builder above. One JSON object per line: kind=ntfy\|gotify\|slack\|pushover\|email plus enabled, url/token/… Placeholder: `# one JSON object per line` Advanced (under More options). |

### Actions

| Action | Notes |
| --- | --- |
| Send test notification | Primary; Target: `global` |
| Scan events now | Target: `global` |

<!-- fleet-config:end -->

## Install

Requires a running [Fleet](https://github.com/krate-apps/fleet) host (rTorrent via SCGI).

### From the Official bucket

1. Enable the **Fleet Official** bucket (`org.fleet.official`) if it is not already on.
2. Open **Extensions** → find **`org.fleet.notifications`** → Install.
3. Configure from the extension’s page / Configure UI.

Listings live in [`fleet-official-bucket`](https://github.com/krate-apps/fleet-official-bucket) (`bucket/org.fleet.notifications.json`).  
`package.url` / `sha256` are filled when a GitHub Release asset is published.

### Local development

```bash
make build
```

Place the built worker under Fleet’s `extensions-src/` (or install from the Official bucket).

## Package layout

```text
fleet-ext-notifications/
  fleet.ext.yaml          # manifest (id, capabilities, frontend/backend)
  ui/extension.json       # declarative UI
  bin/*-worker            # JSON-RPC worker (stdin/stdout), when present
  cmd/                    # Go worker sources, when present
  LICENSE
```

## Related

| | |
| --- | --- |
| Host | [krate-apps/fleet](https://github.com/krate-apps/fleet) |
| Docs | [Create an extension](https://github.com/krate-apps/fleet/blob/main/docs/developer/create-extension.md) |
| All extensions | [Catalogue](https://github.com/krate-apps/fleet-official-bucket/blob/main/extensions.md) |
| Bucket listing | [fleet-official-bucket/bucket/org.fleet.notifications.json](https://github.com/krate-apps/fleet-official-bucket/blob/main/bucket/org.fleet.notifications.json) |
| Manifest API | `>=1.0.0 <2.0.0` |

---

<p align="center">
  Developed by the <a href="https://runkrate.com">Krate</a> team.<br />
  Released under the MIT License.
</p>

## Pack / release

```bash
make pack   # dist/<id>-linux-amd64.tar.gz + dist/SHA256SUMS
```

Tag `v*` to run `.github/workflows/release.yml` (uploads archive + `SHA256SUMS`).
