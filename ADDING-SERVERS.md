# Adding an optional backend

The default setup is deliberately small: one `survival` Paper backend behind Velocity. Adding
another backend uses more RAM and is not recommended on a machine with about 3 GB total.

## The fast way

```bash
bash new-server.sh <name> <port> [memory]
bash new-server.sh bedwars 25569 512M
```

Names must use lowercase letters, numbers and dashes. Each server needs a **unique port**
(keep going up from 25569). The script:

1. creates the `<name>/` folder with `server.properties` (port and MOTD set), `start.sh` and `config/paper-global.yml`
2. puts the proxy's forwarding secret into that server's config
3. adds `<name> = "127.0.0.1:<port>"` to `proxy/velocity.toml`

Run it from the repo folder after `setup.sh`. New players still land on `survival` in
`proxy/velocity.toml`; do not change `try` unless you understand the authentication flow.

## Then

1. Put `paper.jar` in the new folder, run `bash start.sh` once, set `eula=true` in `eula.txt` (if you agree), run again.
2. Install the minigame plugin and its map or arena files in `<name>/plugins/`. Add the plugin to `plugins.md`.
   If offline mode is enabled, install and configure AuthMe on every backend players can reach.
3. Restart the proxy (or run `velocity reload` in its console).
4. Test with `/server <name>` as staff. Block that command for unauthenticated players.

## Doing it by hand

If you can't run bash: copy `template-server.properties` to `<name>/server.properties`, change `server-port` and `motd`;
copy `paper-global.example.yml` to `<name>/config/paper-global.yml` and paste the text of `proxy/forwarding.secret`
into `secret:`; copy `start-backend.sh` to `<name>/start.sh`; add the server line under `[servers]` in `proxy/velocity.toml`.

## Common mistakes

- Reusing a port. The second server will fail to start.
- Forgetting the forwarding secret or using a different one.
- Binding to `0.0.0.0` or opening the port in the firewall (players could skip the login).
- Committing `paper-global.yml` (it is git-ignored on purpose).
- Starting more backends than the machine has memory for.
