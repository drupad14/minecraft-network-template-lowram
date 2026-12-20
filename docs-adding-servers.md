# Adding a new server to the network

Use this for bedwars, skywars, events, creative, skyblock, practice, or anything else.
Example below adds **bedwars**. Swap in your own name and port.

## 1. Pick a name and port

| Name | Port |
|------|------|
| bedwars | 25569 |
| events | 25570 |

Each server needs a **unique port**. Keep going up (25571, 25572, ...). Backends must stay on `127.0.0.1`.

## 2. Copy the template

```bash
cp -r template bedwars
cd bedwars
cp config/paper-global.yml.example config/paper-global.yml
```

## 3. Edit `bedwars/server.properties`

- `server-port=25569`
- `motd=YourServer Bedwars`
- `max-players=` as needed
- Keep `server-ip=127.0.0.1`, `online-mode=false`, `enforce-secure-profile=false`

## 4. Add the secret

Open `bedwars/config/paper-global.yml` and paste the contents of `proxy/forwarding.secret` into `secret:`.
It must be identical on every backend.

## 5. Register it in Velocity

In `proxy/velocity.toml`, under `[servers]`, add:

```toml
bedwars = "127.0.0.1:25569"
```

(Several examples are already there, commented out. Remove the `#` to enable one.)
Do **not** add it to `try = [...]`. That list is only for where new players first land (keep it as `login`).

## 6. Install plugins and a map

Put the minigame plugin (and its map or arena files) in `bedwars/plugins/`. Keep configs in git, but not
worlds or jars. Add extra plugin sources to `plugins.md`.

## 7. Start it

1. `cd bedwars && bash start.sh` (accept the EULA on first run if you agree to it)
2. Restart the proxy, or run `velocity reload` in the proxy console.
3. In game, test with `/server bedwars` as staff.

## 8. Let players reach it

From the lobby, add an NPC, portal, or menu plugin that runs a command to send players to `bedwars`.
Never let unauthenticated players use `/server`. Keep it blocked for the default group (see README section 4).

## Special servers

- **Login page:** already included (`login/`). Only AuthMe belongs there.
- **Events:** a normal backend. Whitelist it with `white-list=true` in `server.properties` when it is not running an event.
- **Extra hubs:** copy `lobby/` as `lobby2/`, give it a new port, add to `[servers]`, and list both in your lobby menu.

## Common mistakes

- Reusing a port. The second server will fail to start.
- Forgetting the forwarding secret or using a different one.
- Binding to `0.0.0.0` or opening the port in the firewall (players could skip the login).
- Committing `paper-global.yml` (it is git-ignored on purpose).
