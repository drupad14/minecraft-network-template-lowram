# Adding a new server to the network

Use this for bedwars, skywars, events, creative, skyblock, practice, or anything else.

## The fast way

```bash
bash new-server.sh <name> <port> [memory]
bash new-server.sh bedwars 25569 2G
bash new-server.sh events 25570 3G
```

Rules: the name is lowercase letters, numbers and dashes only. Each server needs a **unique port**
(keep going up: 25571, 25572, ...). The script:

1. creates the `<name>/` folder with `server.properties` (port and MOTD set), `start.sh` and `config/paper-global.yml`
2. puts the proxy's forwarding secret into that server's config
3. adds `<name> = "127.0.0.1:<port>"` to `proxy/velocity.toml`

Run it from the repo folder, after `setup.sh` has been run once.

## Then

1. Put `paper.jar` in the new folder, run `bash start.sh` once, set `eula=true` in `eula.txt` (if you agree), run again.
2. Install the minigame plugin and its map or arena files in `<name>/plugins/`. Add the plugin to `plugins.md`.
3. Restart the proxy (or run `velocity reload` in its console).
4. Test with `/server <name>` as staff.
5. From the lobby, add an NPC, portal or menu plugin that sends players to it.

Do **not** add the new server to `try = [...]` in `velocity.toml`. That list is where new players first land
and must stay as `login`.

## Special servers

- **Login page:** already included (`login`). Only AuthMe belongs there.
- **Events:** a normal backend. Set `white-list=true` in its `server.properties` when no event is running.
- **Extra hubs:** `bash new-server.sh lobby2 25571 2G`, then list both lobbies in your menu plugin.

## Doing it by hand

If you can't run bash: copy `template-server.properties` to `<name>/server.properties`, change `server-port` and `motd`;
copy `paper-global.example.yml` to `<name>/config/paper-global.yml` and paste the text of `proxy/forwarding.secret`
into `secret:`; copy `start-backend.sh` to `<name>/start.sh`; add the server line under `[servers]` in `proxy/velocity.toml`.

## Common mistakes

- Reusing a port. The second server will fail to start.
- Forgetting the forwarding secret or using a different one.
- Binding to `0.0.0.0` or opening the port in the firewall (players could skip the login).
- Committing `paper-global.yml` (it is git-ignored on purpose).
