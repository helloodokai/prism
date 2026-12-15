# Prism

One thought in, many ways of seeing it out. Prism is a mind map that a model grows as you touch it. Type a
thought and related ideas settle around it. Drag one idea onto another and the model combines them. Drag the
lens over any idea and the model sees it through other eyes (a child, the year 2100, its opposite, a poet, a
skeptic, deep time, or your own). Press R for a research report on the whole map, with sources from the web.
Nothing to chat with: you move things and the model answers in place.

Mac, Windows and Linux. Written in [Vow](https://helloodokai.github.io/vow). Made by [Odokai](https://odok.ai).

**https://helloodokai.github.io/prism**

![A Prism map grown from the word Tides](site/img/map.jpg)

## Install

Mac (Apple silicon), in Terminal:

```
curl -fsSL https://helloodokai.github.io/prism/install.sh | sh
```

Windows 10 or 11, in PowerShell:

```
irm https://helloodokai.github.io/prism/install.ps1 | iex
```

Linux (x86_64 or arm64; needs WebKitGTK 4.1), in a terminal:

```
curl -fsSL https://helloodokai.github.io/prism/install.sh | sh
```

The scripts download the latest [release](https://github.com/helloodokai/prism/releases/latest), install it
in your own folders (no sudo or admin) and open it.

## Pick a model

At the first start Prism asks who should think with you, then lists the models that provider has:

- On this computer, through [Ollama](https://ollama.com). Free, and your ideas stay put. Install Ollama, then
  `ollama pull gemma4` (or any model). Reports can search the web with a free Ollama key
  (ollama.com/settings/keys); then only the search queries leave your computer.
- Anthropic, with your API key. Reports use Claude's web search.
- OpenAI, or any server that speaks its API (set the endpoint). Reports use the Responses API's web search.

Change it any time from the gear in the dock. Keys are kept in the system's own secret store: the Keychain on a
Mac, DPAPI on Windows, the Secret Service (`secret-tool`) on Linux, or a file only you can read if that's
missing. The page never gets a key back, and a saved key is only sent to the address it was saved with.

## Using it

- Type a thought, or pick a starter. N types another one beside the rest.
- Click an idea to see why it's there. Return or double-click grows it, Backspace removes it, L puts the lens on it.
- Drag an idea onto another to combine them.
- Drag the lens over an idea. 1 to 6 (or the menu in the dock) change what it sees through; click it or press Space to keep the result.
- Drag the background to pan, pinch or ⌘-scroll to zoom. ⌘1 fits everything, ⌘0 is 100%.
- Maps save themselves to Documents/Prism. ⌘N starts a new one, ⌘O lists the saved ones.
- ⌘E exports to Downloads/Prism: an image (PNG), a vector drawing (SVG), a film of the map growing (MP4), or an outline (Markdown).
- R writes a research report. Save as Markdown puts it in Downloads/Prism too.

## Build it

You need [Vow](https://helloodokai.github.io/vow).

```
vowc run main.vow --app        # run it
vowc test main.vow             # every example, no model or network needed
vowc build main.vow --app --release
```

`scripts/package-mac.sh` builds and signs the Mac app. Windows and Linux builds come from
`.github/workflows/release.yml` when a release is published; `site/` is published by `pages.yml`.

## How it's built

The page in `ui/` draws the map, the physics, the lens and the card. Everything that touches the network, the
disk or your keys is Vow:

- `main.vow`: the page's API, the prompts, the shapes the model answers in, and the clean-up of its replies.
- `models.vow`: one small client for Ollama, Anthropic and OpenAI-style servers, and model discovery.
- `vault.vow`: settings in the system's secret store, per OS.
- `research.vow`: the three ways to write a report, and the readers for what each service sends back.
- `maps.vow`: saved maps in Documents/Prism.
- `vow.policy`: everything Prism may ever do. Only `models.vow` and `research.vow` may use the network, and
  only `vault.vow` may run another program.

The page's whole API, as `vowc review` prints it:

```
seed(thought) -> List[Idea] | reads files; network access (any host); runs other programs | 1 requires
grow(name, root, taken) -> List[Idea] | reads files; network access (any host); runs other programs | 1 requires
fuse(a, b) -> Idea | reads files; network access (any host); runs other programs | 1 requires
reframe(name, lens) -> Idea | reads files; network access (any host); runs other programs | 1 requires
setup() -> Setup | reads files; runs other programs
models(kind, endpoint, key) -> Found | reads files; network access (any host); runs other programs | 1 requires
choose(kind, endpoint, key, model) -> str | reads files; writes, creates or deletes files; runs other programs | 2 requires
forget_key(kind) -> str | reads files; writes, creates or deletes files; runs other programs | 1 requires
save_search_key(key) -> str | reads files; writes, creates or deletes files; runs other programs | 1 requires
model_name() -> str | reads files; runs other programs
save_map(id, doc) -> bool | reads environment variables; writes, creates or deletes files | 2 requires
maps() -> List[MapInfo] | reads environment variables; reads files
open_map(id) -> str | reads environment variables; reads files | 1 requires
remove_map(id) -> bool | reads environment variables; writes, creates or deletes files | 1 requires
research(map) -> Report | reads files; network access (any host); runs other programs | 1 requires
outline(nodes) -> str | allocates; otherwise pure
save_export(name, ext, base64) -> str | reads environment variables; reads files; writes, creates or deletes files | 1 requires
```

## Support Prism

Prism is free. If it's useful to you, you can [sponsor it on GitHub](https://github.com/sponsors/helloodokai) or [tip on Ko-fi](https://ko-fi.com/helloodokai).

## Licence

MIT
