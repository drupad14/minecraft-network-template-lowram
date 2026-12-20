# Minecraft Network Template (cracked + Eaglercraft + 1.8.9 to 26.3)

A ready-to-use **config template** for a multi-server Minecraft network. It works for **any server name**:
download it, replace `YourServer` with your name, drop in the jars, and start.

**What players can join with**

| Client | Supported |
|--------|-----------|
| Java 1.8.9 up to 26.3 | Yes (via ViaVersion, ViaBackwards, ViaRewind) |
| Cracked / offline-mode Java accounts | Yes (login protected by AuthMe) |
| Eaglercraft (EaglercraftX 1.8, Eaglercraft 1.12.2) | Yes (via EaglerXServer) |
| Eaglercraft 1.5.2 | Yes, with the optional EaglerXRewind add-on |

This repo contains **configs only**. No jars, worlds, passwords or secrets are ever committed
(the `.gitignore` blocks them). Plugin download sources are listed in `plugins.md`.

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
                            |        |        |      \
                  127.0.0.1 |        |        |       \  (add as many as you like)
                            v        v        v        v
                         login    lobby   survival   bedwars / events / ...
                        (AuthMe)  (hub)
```

- **proxy/** : Velocity. Everyone connects here. It forwards players to the backend servers.
- **login/** : Paper server where players `/register` and `/login` (AuthMe). New players always land here first.
- **lobby/** : Paper server that acts as the hub. After logging in, players are sent here.
- **survival/** : Paper survival server (example game server).
- **template/** : a blank backend you copy to make any new server (bedwars, events, skyblock, ...).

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

## 2. Requirements

- **Java 25** for the Paper backends (Minecraft 26.3 needs it). Velocity runs fine on Java 21 or 25.
  EaglerXServer needs Java 17 or higher.
- A machine with enough RAM: roughly 1 GB for the proxy, 1 to 2 GB for login/lobby, 2 GB+ for each game server.
- A **Paper** server jar for 26.3, the **Velocity** jar, and the plugins in `plugins.md`.
- If you host on a panel or VPS, open **only** port 25565 (TCP) to the internet.

---

## 3. Quick start

1. **Rename it.** Search and replace `YourServer` with your server name (README, `proxy/velocity.toml`, every `server.properties`).
2. **Add jars** (they are not in the repo):
   - `proxy/velocity.jar`
   - `login/paper.jar`, `lobby/paper.jar`, `survival/paper.jar` (same Paper jar, copied)
3. **First run of the proxy:** `cd proxy && bash start.sh`. Velocity creates `forwarding.secret`. Stop it (`end`).
4. **Backends:** in each backend folder
   1. `cp config/paper-global.yml.example config/paper-global.yml`
   2. Paste the text from `proxy/forwarding.secret` into the `secret:` line. All backends use the same secret.
   3. Run `bash start.sh` once, open `eula.txt` and set `eula=true` (only if you agree to the Minecraft EULA), then run it again.
5. **Install plugins** from `plugins.md` into each `plugins/` folder, restart.
6. **Start order:** login, lobby, survival (any extras), then the proxy last.
7. Join `your-ip:25565` from a 1.8.9 client, a 26.3 client and an Eaglercraft client to test.

On Linux run `chmod +x start.sh` once per script. On Windows copy the `java ...` line into a `.bat` file.

---

## 4. Setting up login (cracked players)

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
   Use a strong AuthMe password, and consider `/op` only through the console.
6. Optional: **SkinsRestorer** so cracked players still have skins.

---

## 5. Eaglercraft (browser players)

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

## 6. Adding more servers (bedwars, events, skyblock, ...)

Short version, full guide in `docs/ADDING-SERVERS.md`:

1. Copy the `template/` folder to a new name, for example `bedwars/`.
2. In `bedwars/server.properties` set a **new port** and `motd`.
3. Copy `proxy/forwarding.secret` into `bedwars/config/paper-global.yml` (copy the example first).
4. Add `bedwars = "127.0.0.1:25569"` under `[servers]` in `proxy/velocity.toml`.
5. Install the minigame plugins, start the server, then restart the proxy (or run `velocity reload`).
6. Add a way to reach it from the lobby (NPC, portal, GUI menu, or `/server bedwars` if you allow it).

The owner can add as many as the machine can handle: bedwars, skywars, events, creative, practice, anything.

---

## 7. Security checklist

- [ ] `online-mode=false` everywhere AND AuthMe running on `login`
- [ ] `player-info-forwarding-mode = "modern"` in Velocity and `velocity.enabled: true` + the same secret in every backend
- [ ] Backends bound to `127.0.0.1` (`server-ip=127.0.0.1`) and firewalled from the internet
- [ ] `/server` command blocked for normal players (LuckPerms on Velocity)
- [ ] `forwarding.secret`, `paper-global.yml` and AuthMe's database are **not** committed (check `git status` before every push)
- [ ] No OP given by username only
- [ ] Anti-grief (CoreProtect) and chat moderation installed before opening

If a secret was ever pushed to GitHub, **change it** (generate a new `forwarding.secret`) and treat it as leaked.

---

## 8. Updating

- Update Paper, Velocity, ViaVersion, ViaBackwards, ViaRewind and EaglerXServer regularly, **one at a time**, testing joins after each.
- Paper plans to merge its config files in 26.4, so file paths like `config/paper-global.yml` may change. Check Paper's release notes before upgrading.
- Back up worlds and plugin data **outside** this repo.

---

## 9. Troubleshooting

| Problem | Likely cause / fix |
|---------|-------------------|
| "Unable to connect to world server" or kicked on join | Wrong or missing forwarding secret. Make every backend's secret match `proxy/forwarding.secret` exactly. |
| Players join without logging in | Backend reachable directly, or `/server` allowed. Firewall the backend ports and block `/server`. |
| Skins missing | Cracked players have no skins by default. Install SkinsRestorer. |
| Eaglercraft can't connect | EaglerXServer on the proxy, `inject_address` matches the Velocity listener, and the Eaglercraft client uses the right address. |
| 1.8.9 client can't join | ViaVersion, ViaBackwards and ViaRewind all installed on the proxy, and up to date. |
| Chat error / "invalid signature" | Keep `enforce-secure-profile=false` in every backend and `force-key-authentication = false` in Velocity. |
| Lag | One backend out of RAM or CPU. Give busy servers more RAM or move them to another machine. |
| Server won't start on 26.3 | Wrong Java. Check `java -version` shows 25. |

---

## 10. Repo layout

```
README.md             this file
plugins.md            every plugin, where it goes, where to download
.gitignore            keeps jars, worlds and secrets out of git
docs/ADDING-SERVERS.md   step-by-step guide for new game servers
proxy/                Velocity config + start script
login/                AuthMe login server
lobby/                hub server
survival/             survival server
template/             blank backend to copy for new servers
```

Every plugin has its own license and terms. Download them from the official pages in `plugins.md`; do not re-upload jars to this repo.
