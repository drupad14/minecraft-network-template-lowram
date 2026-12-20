# Minecraft Network Template (cracked + Eaglercraft + 1.8.9 to 26.3)

A ready-to-use **config template** for a multi-server Minecraft network. It works for **any server name**.
Everything is in one flat folder: run one script and it builds the server folders for you.

**What players can join with**

| Client | Supported |
|--------|-----------|
| Java 1.8.9 up to 26.3 | Yes (ViaVersion, ViaBackwards, ViaRewind) |
| Cracked / offline-mode Java accounts | Yes (login protected by AuthMe) |
| Eaglercraft (EaglercraftX 1.8, Eaglercraft 1.12.2) | Yes (EaglerXServer) |
| Eaglercraft 1.5.2 | Yes, with the optional EaglerXRewind add-on |

This repo contains **configs and scripts only**. No jars, worlds, passwords or secrets are committed
(the `.gitignore` blocks them). Plugin download sources are in `plugins.md`.

---

## 1. How the network works

```
                  Players (Java 1.8.9-26.3, cracked, Eaglercraft)
                                    |
                              port 25565 (public)
                                    v
                      +---------------------------+
                      |  VELOCITY PROXY           |  <- the ONLY public server
                      |  EaglerXServer, Via*      |
                      +---------------------------+
                        |        |        |       \
              127.0.0.1 |        |        |        \  (add as many as you like)
                        v        v        v         v
                     login    lobby   survival   bedwars / events / ...
                    (AuthMe)  (hub)
```

- **proxy**: Velocity. Everyone connects here and it forwards players to the backends.
- **login**: Paper server where players `/register` and `/login` (AuthMe). New players always land here first.
- **lobby**: Paper hub. After logging in, players are sent here.
- **survival**: Paper survival server (example game server).
- **template**: a blank backend used by `new-server.sh` to make bedwars, events, skyblock and so on.

Each backend is its own Paper server with its own RAM, so a busy minigame can't lag the lobby.
Backends only listen on `127.0.0.1`, so nobody can skip the login by connecting to them directly.

### Default ports

| Server   | Port  | Public? |
|----------|-------|---------|
| Velocity | 25565 | **Yes** (the only one) |
| login    | 25566 | No |
| lobby    | 25567 | No |
| survival | 25568 | No |
| bedwars (example, add later) | 25569 | No |
| events (example, add later)  | 25570 | No |

---

## 2. What is in this repo (flat, no folders)

| File | What it is |
|------|-----------|
| `setup.sh` | Builds the folders, copies configs and creates the forwarding secret for you |
| `new-server.sh` | Creates a new backend (bedwars, events, ...) and registers it in Velocity |
| `velocity.toml` | Proxy config |
| `start-proxy.sh` / `start-backend.sh` | Start scripts (copied into each folder by the setup script) |
| `login-server.properties`, `lobby-server.properties`, `survival-server.properties` | Backend configs |
| `template-server.properties` | Blank backend config used for new servers |
| `paper-global.example.yml` | Velocity forwarding settings for backends (secret filled in by the script) |
| `plugins.md` | Every plugin, where it goes, where to download it |
| `ADDING-SERVERS.md` | Guide for adding more servers |
| `.gitignore` | Keeps jars, worlds and secrets out of git |

The folders (`proxy/`, `login/`, `lobby/`, `survival/`) are created on your server machine by `setup.sh`.
They are git-ignored, so they never get committed.

---

## 3. Requirements

- **Java 25** for the Paper backends (Minecraft 26.3 needs it). Velocity runs fine on Java 21 or 25.
  EaglerXServer needs Java 17 or higher.
- A machine with enough RAM: roughly 1 GB for the proxy, 1 to 2 GB for login/lobby, 2 GB+ for each game server.
- A **Paper** jar for 26.3, the **Velocity** jar, and the plugins in `plugins.md`.
- A Linux machine, or Windows with Git Bash or WSL (the scripts are bash).
- Open **only** port 25565 (TCP) to the internet.

---

## 4. Quick start

1. **Clone or download this repo** onto the machine that will run the server.
2. **Rename it:** replace `YourServer` with your server name. On Linux:
   `sed -i 's/YourServer/MyServerName/g' *.md *.toml *.properties`
   (or use find and replace in any text editor).
3. **Run the setup:** `bash setup.sh`
   This creates `proxy/`, `login/`, `lobby/` and `survival/`, copies in the configs and start scripts,
   and generates a random forwarding secret that is already filled into every backend.
4. **Add jars** (not in the repo):
   - `proxy/velocity.jar`
   - `login/paper.jar`, `lobby/paper.jar`, `survival/paper.jar` (the same Paper jar, copied)
5. **Accept the EULA:** run each backend once with `bash start.sh`, open `eula.txt`, set `eula=true`
   (only if you agree to the Minecraft EULA), run again.
6. **Install plugins** from `plugins.md` into each `plugins/` folder.
7. **Start order:** login, lobby, survival (and any extras), then the proxy last (`cd proxy && bash start.sh`).
8. Test by joining `your-ip:25565` from a 1.8.9 client, a 26.3 client and an Eaglercraft client.

On Windows without bash, copy the `java ...` line from the start scripts into a `.bat` file.

---

## 5. Setting up login (cracked players)

With `online-mode=false`, **anyone can join with any username, including your owner's.** AuthMe fixes this
by forcing a password.

1. Install **AuthMe Reloaded** on the **login** server only.
2. In `login/plugins/AuthMe/config.yml` set (key names can differ slightly between versions, check yours):
   ```yaml
   Hooks:
     bungeecord: true
     sendPlayerTo: 'lobby'
   ```
   This sends players to the lobby right after they log in.
3. Keep the login world tiny and safe (a void or small platform world, adventure mode, no mobs).
4. **Block the shortcut:** Velocity's built-in `/server` command can move a player to any server before they log in.
   Install **LuckPerms (Velocity version)** on the proxy and deny `velocity.command.server` for the default group,
   and only give it to staff after they have authenticated.
5. **Never** give OP or admin rank based on username alone. Anyone can type your username on a cracked server.
   Use a strong AuthMe password, and only use `/op` from the console.
6. Optional: **SkinsRestorer** so cracked players still have skins.

---

## 6. Eaglercraft (browser players)

1. Put **EaglerXServer** in `proxy/plugins/` (the Velocity proxy, not the backends).
2. Optional add-ons in the same folder: **EaglerXRewind** (Eaglercraft 1.5.2), **EaglerMOTD**, **EaglerWeb**.
3. Eaglercraft players use the **same IP and port** as Java players.
4. After the first start, EaglerXServer generates a listener config. Make sure its `inject_address`
   matches the listener in `velocity.toml` (`0.0.0.0:25565`). Comments in the generated file explain each option.
5. Keep view distance low (6 to 8 in the backends' `server.properties`). Eaglercraft players are often on slow
   connections and can get "End of stream" errors otherwise.
6. Players still need an Eaglercraft client (a website or the offline HTML file). EaglerWeb can host files from your server address.
7. Do **not** install EaglerXServer on the Paper backends. It is only maintained for Bukkit up to 1.17.

---

## 7. Adding more servers (bedwars, events, skyblock, ...)

```bash
bash new-server.sh bedwars 25569 2G
```

That one command creates the `bedwars/` folder, sets its port and MOTD, fills in the forwarding secret,
and adds `bedwars = "127.0.0.1:25569"` to `proxy/velocity.toml`. Then add the minigame plugins, start it,
and restart the proxy. Full guide in `ADDING-SERVERS.md`.

The owner can add as many servers as the machine can handle: bedwars, skywars, events, creative, practice,
extra hubs, anything.

---

## 8. Security checklist

- [ ] `online-mode=false` everywhere AND AuthMe running on `login`
- [ ] `player-info-forwarding-mode = "modern"` in Velocity and the same secret in every backend (the setup script does this)
- [ ] Backends bound to `127.0.0.1` (`server-ip=127.0.0.1`) and firewalled from the internet
- [ ] `/server` command blocked for normal players (LuckPerms on Velocity)
- [ ] `forwarding.secret`, `paper-global.yml` and AuthMe's database are **not** committed (check `git status` before every push)
- [ ] No OP given by username only
- [ ] Anti-grief (CoreProtect) and chat moderation installed before opening

If a secret was ever pushed to GitHub, **change it** (generate a new `forwarding.secret`) and treat it as leaked.

---

## 9. Updating

- Update Paper, Velocity, ViaVersion, ViaBackwards, ViaRewind and EaglerXServer regularly, **one at a time**, testing joins after each.
- Paper plans to merge its config files in 26.4, so paths like `config/paper-global.yml` may change. Check Paper's release notes before upgrading.
- Back up worlds and plugin data **outside** this repo.

---

## 10. Troubleshooting

| Problem | Likely cause / fix |
|---------|-------------------|
| Kicked on join, "Unable to connect to world server" | Missing or wrong forwarding secret. Every backend's `config/paper-global.yml` must match `proxy/forwarding.secret`. |
| Players join without logging in | Backend reachable directly, or `/server` allowed. Firewall the backend ports and block `/server`. |
| Skins missing | Cracked players have no skins by default. Install SkinsRestorer. |
| Eaglercraft can't connect | EaglerXServer on the proxy, `inject_address` matches the Velocity listener, and the client uses the right address. |
| 1.8.9 client can't join | ViaVersion, ViaBackwards and ViaRewind all installed on the proxy and up to date. |
| Chat error or "invalid signature" | Keep `enforce-secure-profile=false` in every backend and `force-key-authentication = false` in Velocity. |
| Lag | One backend is out of RAM or CPU. Give busy servers more RAM or move them to another machine. |
| Server won't start on 26.3 | Wrong Java. `java -version` must show 25. |

Every plugin has its own license and terms. Download them from the official pages in `plugins.md`; do not re-upload jars to this repo.
