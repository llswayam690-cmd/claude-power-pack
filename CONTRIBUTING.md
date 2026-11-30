# Contributing

Thanks for helping keep the pack useful. The most valuable contributions are new plugin suggestions, pin bumps, and reports of a plugin that broke or misbehaves.

## Suggest a plugin

Open a [plugin request](../../issues/new?template=plugin-request.yml). A plugin is a good fit when it:

- solves a real, recurring problem for Claude Code users;
- is actively maintained, with a license file;
- doesn't duplicate something already in the pack without being clearly better;
- doesn't need hosted infrastructure to be useful, or says so plainly.

## Add or bump a plugin

1. In `.claude-plugin/marketplace.json`, add or edit the entry:
   - `url`: the upstream `https://github.com/<owner>/<repo>.git`
   - `source`: `url` if the plugin is at the repo root, `git-subdir` plus `path` if it lives in a sub-folder
   - `sha`: the full 40-character commit you reviewed
   - `category`: one of `workflow`, `design`, `security`, `research`, `writing`, `backend`
2. Mirror the name and category in `plugins.txt`, in the same order.
3. Add a row to the matching table in `README.md` and to `CREDITS.md`.
4. Run the checks:

   ```bash
   python -m unittest discover -s tests
   python tests/validate.py --online
   bash install.sh --dry-run
   ```

5. In the PR, link the upstream diff you reviewed (`https://github.com/<owner>/<repo>/compare/<old>...<new>`) and say what changed. For new plugins, check `hooks/` and any `.mcp.json` and note what they run.

## Regenerating the images

The README images are rendered from `assets/src/*.html`. Open a file in Chrome at the size noted in its CSS (banner 1600×800, cards 800×520 with `?c=<category>`) at 2× scale and screenshot it into `assets/`.

## Code of conduct

Be kind and assume good faith. See [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
