# Minecraft Network Template (low-RAM, Eaglercraft + Java)

A small Velocity network with one Paper game server. It is designed for a low-memory host and
supports Eaglercraft clients through EaglerXServer. It is a server template, not a game client or
a single-player world converter.

| Player client | Support |
|---|---|
| Java 1.8.9 through 26.3 | ViaVersion, ViaBackwards, ViaRewind |
| EaglercraftX 1.8 and Eaglercraft 1.12.2 | EaglerXServer |
| Eaglercraft 1.5.2 | Optional EaglerXRewind |
| Offline-mode/cracked Java clients | AuthMe login required |

This repository contains configs and scripts only. Server/plugin jars, worlds and secrets are
git-ignored. See `plugins.md` for official plugin sources.

## How it works

```text
Java and Eaglercraft players
            |
       TCP 25565
            v
   Velocity proxy (EaglerXServer, Via*)
            |
     127.0.0.1:25568
            v
     Paper survival (AuthMe)
```

Velocity is the only internet-facing server. Paper listens on localhost. The low-memory profile
limits Velocity to 384 MB and Paper to 1 GB, with a short view distance and up to 4 players. This
is a small-server profile, not a performance guarantee; close other memory-heavy apps and expect
to lower player count or view distance if it lags.

| Service | Port | Internet-facing |
|---|---:|---|
| Velocity | 25565 | Yes |
| Paper survival | 25568 | No |

## Requirements

- Java 25 for Paper 26.3; Java 21 or newer for Velocity. EaglerXServer needs Java 17 or newer.
- About 3 GB of host RAM for this low-memory profile; more is recommended.
- A Paper jar for 26.3, a Velocity jar, and the plugins listed in `plugins.md`.
- Linux or macOS with Bash, or Windows with Git Bash/WSL.
- For remote friends, forward **TCP 25565 only** to the host. Never expose port 25568.

## Setup

1. Clone this repo onto the computer that will host the server.
2. Replace `YourServer` in the config files with your server name.
3. Double-click `start-lowram.command`. On first run it creates `proxy/` and `survival/` and
   generates a private forwarding secret. It may stop with a missing-jar message until you add
   the files below.
4. Add `velocity.jar` to `proxy/` and `paper.jar` to `survival/`.
5. Install the required plugins from `plugins.md`: EaglerXServer and the Via* plugins in
   `proxy/plugins/`; AuthMe in `survival/plugins/`.
6. Double-click `initialize-paper.command`. If Paper creates `survival/eula.txt` and exits, open
   that file in a text editor and set `eula=true` only if you agree to the
   [Minecraft EULA](https://aka.ms/MinecraftEULA). Double-click the command again; once Paper
   starts, stop it with Ctrl+C so AuthMe can generate its config. Set `Hooks.bungeecord: true` in
   `survival/plugins/AuthMe/config.yml`.
7. Double-click `initialize-proxy.command` once so EaglerXServer creates its listener config.
   Set `inject_address` to match the Velocity listener (`0.0.0.0:25565`), then stop Velocity
   with Ctrl+C.
8. Double-click the launcher:

```bash
bash start-lowram.sh
```

On macOS, double-click `start-lowram.command`; on Windows with Git Bash, double-click
`start-lowram.bat`. The launcher checks the jars, EULA, and AuthMe proxy setting, starts Paper
first, then Velocity. Terminal shows the logs; press Ctrl+C to stop both. If macOS blocks a
downloaded `.command` file, Control-click it and choose **Open** the first time.
9. After configuring authentication, open TCP 25565 on your router/firewall. Players connect to
   your public IP on port 25565; Eaglercraft players need a compatible browser client.

## Offline-mode authentication

Velocity uses offline mode so Eaglercraft clients can connect. In offline mode, anyone can claim
any username, so **do not expose the server until AuthMe is installed and tested** on the
`survival` backend. After AuthMe creates its config, set its `Hooks.bungeecord` option to `true`
for Velocity forwarding; leave `sendPlayerTo` empty because there is no separate lobby.

Use strong passwords, never grant OP based on username alone, and keep `proxy/forwarding.secret`
private. The backend must keep `server-ip=127.0.0.1` and its `config/paper-global.yml` secret must
match the proxy secret.

## Adding servers

`new-server.sh` can add optional backends, but every additional server consumes more RAM. On a
host with about 3 GB total, keep only the default `survival` backend. See `ADDING-SERVERS.md` for
the advanced procedure.

## Troubleshooting

| Problem | Check |
|---|---|
| Eaglercraft cannot connect | EaglerXServer is on Velocity and `inject_address` matches its listener. |
| Eaglercraft gets “End of stream” | Keep backend view distance low (4 in this profile). |
| Player joins without authenticating | Do not expose the proxy until AuthMe is configured on the backend. |
| “Unable to connect to server” | Paper is running, the forwarding secret matches, and the backend is on `127.0.0.1:25568`. |
| Server fails to start | Paper 26.3 requires Java 25; check `java -version`. |
| Lag or out-of-memory errors | Reduce player count/view distance or use a host with more RAM. |

Download plugins only from their official sources and follow each plugin's license. Back up
worlds and plugin data outside this repository.
