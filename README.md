# ProPrompt Studio — Public 3D, Video & Texture Asset Vault

Dedicated public CDN repository hosting verified 3D models (`.glb`), motion-capture animation clips (`.glb`), All-Intra scrubbing videos (`.mp4`), HDR/PBR textures, and editorial imagery for **ProPrompt Studio** master prompts.

Keeping assets in `projects/<project-slug>/` allows all main project source-code repositories to remain **100% Private** while serving zero-CORS, globally cached asset links via **jsDelivr CDN** (`Access-Control-Allow-Origin: *`).

## How to Add Assets for an Upcoming Project

Run `./add-project.sh <project-slug> <path-to-assets-folder>`:

```bash
bash ./add-project.sh "cyber-watch-3d" "../my-new-project/public"
```

Every file `< 20 MB` pushed to `main` is immediately available at:
```text
https://cdn.jsdelivr.net/gh/Aniket9970/proprompt-assets@main/projects/<project-slug>/<relative-path>
```
Files `>= 20 MB` (such as large `.splat` or `.zip` archives) are published automatically to **GitHub Releases**:
```text
https://github.com/Aniket9970/proprompt-assets/releases/download/<project-slug>-v1.0.0/<project-slug>-assets.zip
```

## Hosted Projects

- **`projects/solaire-atlas/`** — 3 Ready Player Me 68-bone Y-up GLBs (`traveler.glb`, `anim_idle.glb`, `anim_walk.glb`) + 13 high-resolution 16:10 editorial destination JPEGs.
