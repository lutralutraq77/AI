# AI

Plugins for the dashboard in [Dashboard-2](https://github.com/lutralutraq77/Dashboard-2).

| Plugin | What it does |
| --- | --- |
| [Files](plugins/files) | Looks after the files on a server, copies to a linked one, gives copies to AI Box, and lets you choose what each agent may see and do |

## Add a plugin to your dashboard

On the server, with Rust installed:

```bash
bash build.sh
sudo mainlib plugin add dist/files
```

It shows what the plugin asks for, and then asks you. The dashboard has to be a version that knows the permission
`commands`, which came together with Files. Its guide has a part about using [Files](https://github.com/lutralutraq77/Dashboard-2/blob/main/docs/GUIDE.md#files).

## Where things are

| Folder | What is in it |
| --- | --- |
| `plugins/files` | The plugin. Its `AGENTS.md` says how it works |
| `crates/plugin-kit` | What the program of a plugin needs to answer the dashboard |

Both are the same as in Dashboard-2, except for `Cargo.toml` and `tests/program.rs` of the plugin: the test that the dashboard
accepts `plugin.yaml` needs the dashboard, so it is only there. A change in one place has to be made in the other too.

## Check a change

`bash scripts/check.sh`
