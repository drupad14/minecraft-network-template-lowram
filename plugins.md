# Plugins

Jars are **not** stored in this repo. Download builds from their official pages and put them in the folder shown.
The low-memory setup uses one Paper 26.3 backend and one Velocity proxy. Check compatibility before updating.

## Server jars

| Server | Download | Save as |
|---|---|---|
| Paper 26.3 build 277 | [Official PaperMC jar](https://fill-data.papermc.io/v1/objects/7b1ede07ecd07adea3b6fa1f6438a4e05c9ad7884306f9f91529e702be66c425/paper-26.3-277.jar) | `survival/paper.jar` |
| Velocity 4.4.1 | [Official PaperMC downloads](https://papermc.io/downloads/velocity) | `proxy/velocity.jar` |

## Proxy (`proxy/plugins/`)

| Plugin | Purpose | Required? |
|--------|---------|-----------|
| [ViaVersion 5.13.2](https://github.com/ViaVersion/ViaVersion/releases/tag/5.13.2) | Lets older clients join newer servers | Yes |
| [ViaBackwards 5.13.2](https://github.com/ViaVersion/ViaBackwards/releases/tag/5.13.2) | Adds further backward protocol support | Yes |
| [ViaRewind 4.2.1](https://github.com/ViaVersion/ViaRewind/releases/tag/4.2.1) | Adds legacy protocol support | Yes, for the supported older clients |
| [EaglerXServer 1.1.1](https://github.com/lax1dude/eaglerxserver/releases/tag/v1.1.1) | Lets Eaglercraft (browser) clients join | Yes, for Eaglercraft |
| EaglerXRewind | Eaglercraft 1.5.2 support | Optional |
| EaglerMOTD | Animated MOTD for Eaglercraft | Optional |
| EaglerWeb | Host files/website from the server address | Optional |
| LuckPerms (Velocity) | Block `/server`, staff permissions on the proxy | Strongly recommended |
| SkinsRestorer | Skins for cracked players | Recommended |

## Survival (`survival/plugins/`)

| Plugin | Purpose |
|--------|---------|
| [AuthMe Reloaded 6.0.1](https://github.com/AuthMe/AuthMeReloaded/releases/tag/6.0.1) | `/register` and `/login`; required because offline mode is enabled |
| LuckPerms | Permissions and ranks |
| EssentialsX | `/home`, `/tpa`, `/kit`, `/msg` |
| CoreProtect | Block logging and rollbacks (anti-grief) |
| WorldGuard + WorldEdit | Protection and building tools |
| Vault | Economy and permissions bridge |

## Extra servers (examples)

Add a section here each time you create a server (bedwars, events, ...), listing its plugins.

## Notes

- Do **not** install EaglerXServer on the Paper backend. Put it on the proxy.
- Install AuthMe before opening the proxy to players; configure its `Hooks.bungeecord` setting for Velocity.
- Check plugin configs for database passwords and API keys before committing them.
- Never commit jars. Their licenses usually don't allow redistribution and they bloat the repo.
