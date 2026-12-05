# The Warden of Orun

An interactive story in two voices, written in Inform 7.

Play it in the browser: https://knownasilya.github.io/warden-of-orun/

## What is here

- `The Warden of Orun.inform/Source/story.ni` is the source text.
- `The Warden of Orun.materials/Release/` is the Inform release: the landing page and the story file.
- `player/` is the web player. It runs the story with Glulxe (WebAssembly). It can also run a small language model in the browser, which turns plain English into commands the parser knows. Nothing you type leaves your device.
- `scripts/build-site.sh` builds the site into `_site/`. It takes the release folder, removes the Quixe interpreter, and adds the player as `play.html`.

## How to build

Use one of these two ways.

- In Inform 7 (build 6M62), open `The Warden of Orun.inform` and click **Release**.
- From the command line, run `scripts/release.sh`. It gives the same story file as the Release button.

Then commit the changed `Release` folder and push. GitHub Actions builds and deploys the site on each push to `main`.

Inform writes `play.html` and `interpreter/` again on each release. The site build ignores them, so you do not need to edit them.

## How to test on your computer

```bash
node scripts/walkthrough.mjs
```

This plays the whole story to "The End" without a browser. It also tries alternative words for things in each scene. A word fails the test if the parser rejects it or asks "Which do you mean". When you add a thing or a word to the story, add a probe for it here.

```bash
node scripts/smoke.mjs
```

This is a short check of the player's engine and of the assistant path.

```bash
scripts/build-site.sh && python3 -m http.server 8080 --directory _site
```

Then open http://localhost:8080.

## The assistant

Open **Assistant** in the player and pick a model. The browser downloads it once from Hugging Face and keeps it. To ship a model with the site, put a GGUF file at `player/models/model.gguf` before you build. GitHub does not accept files over 100 MB, so the repo does not include one.

## Licences

Emglken, Glulxe and wllama are MIT licensed. See `player/vendor/*/LICEN*`.
