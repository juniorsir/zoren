# 🚀 Zoren Language Launch & Growth Playbook

Making a programming language popular happens through **three levers**:
1. **Zero-friction onboarding** (runs in 10 seconds, clean README, live GitHub Pages site, clear benchmarks).
2. **Real distribution channels** (GitHub Releases, PyPI `pyzoren`, VS Code Marketplace, Homebrew).
3. **High-signal community launches** (Hacker News `Show HN`, Reddit `r/ProgrammingLanguages`, X/Twitter video demo, Dev.to deep dive).

---

## Step 1: Publish Everything cleanly on GitHub

1. **Commit & push `juniorsir/zoren`:**
   ```bash
   cd /root/zoren_dist
   git add -A
   git commit -m "v1.0.0: Simple script mode, REPL, 101+ plugins, Neovim/Zed/VS Code support"
   git push origin master
   ```
2. **Add GitHub Repository Topics** (in Repo Settings → Topics):
   `programming-language`, `compiler`, `aarch64`, `webassembly`, `systems-programming`, `ai`, `self-hosted`, `rust`, `developer-tools`
3. **Enable GitHub Pages:**
   - Go to **Settings → Pages → Build and deployment**
   - Source: **Deploy from a branch** → Branch: `master`, Folder: `/docs`
   - Your interactive landing page (`docs/index.html`) will go live automatically!
4. **Create GitHub Release `v1.0.0`:**
   - Upload the cross-platform archives & `.vsix` from `dist/` and `/root/release_assets/` so the 1-line installer (`curl -sSL https://raw.githubusercontent.com/juniorsir/zoren/master/install.sh | bash`) works for anyone immediately.

---

## Step 2: Publish Package Ecosystem Channels

- **VS Code Marketplace:**
  ```bash
  npx @vscode/vsce publish -p <AZURE_PAT>
  ```
- **PyPI (`pyzoren`):**
  ```bash
  python3 -m twine upload dist/pyzoren-1.0.0-py3-none-any.whl
  ```
- **Homebrew Tap (`homebrew-zoren`):** Create `Formula/zoren.rb` pointing to the GitHub Release `.tar.gz` so macOS/Linux users can run `brew install juniorsir/zoren/zoren`.

---

## Step 3: Copy-Paste Launch Posts

### 1. Hacker News (`Show HN`)
- **Title:** `Show HN: Zoren – A Python-simple systems language compiling to AArch64 and Wasm with 101+ plugins`
- **Body:**
  > Hey HN! I built **Zoren**, a statically typed language designed to feel as simple as Python for daily scripts & REPL work while compiling directly to hardened AArch64 binaries (or WebAssembly).
  >
  > Why I built it:
  > - **Low ceremony:** Top-level script mode (`bind x = 21; println("total={x}")`), `|>` pipelines, `enum`s, bitwise ops, and an interactive REPL (`zoren` / `zoren -e "..."`).
  > - **Performance:** SSA + constant folding + function inlining + LTO (`385 ms` on `fib(38)` vs `406 ms` Rust and `16,046 ms` Python on AArch64 Linux).
  > - **Self-hosted core & 101+ built-in plugins:** Includes lexer/parser/typechecker/AArch64 codegen in `.zor`, plus built-in Raft/Paxos, HNSW vector search, HTTP router, SQL query builder, and HMAC webhook verification.
  > - **Security & Editor Support:** Stack Canaries, PIE, Full RELRO, ARM64 PAC/BTI, capability-checked `chamber` sandboxes, plus `zoren lsp` for VS Code, Neovim, Zed, Helix, and Vim.
  >
  > Repo: https://github.com/juniorsir/zoren  
  > 300/300 automated tests pass — feedback, compiler critiques, and PRs very welcome!

---

### 2. Reddit (`r/ProgrammingLanguages` & `r/opensource`)
- **Title:** `Zoren v1.0: Pythonic syntax + bare-metal AArch64 & Wasm compilation (300 tests, 101 plugins, self-hosted core)`
- **Key Points to Highlight:**
  - Include a **15-second terminal GIF** (record using `asciinema` or phone screen recording) showing:
    1. `zoren -e "21 |> double()"`
    2. `zoren run hello.zor`
    3. `zoren plugin list`
  - Link directly to `docs/TUTORIAL.md` and `benchmarks/speed_showdown/`.

---

### 3. X / Twitter Launch Thread (4 short posts)
1. **Tweet 1 (Hook + GIF):**  
   "I built a programming language that reads like Python, compiles to bare-metal ARM64 + WebAssembly, and beats Python by 41x–69x. Meet ⚡ Zoren v1.0 (300/300 tests, 101+ built-in plugins, MIT open source) 🧵👇"
2. **Tweet 2 (Simplicity):**  
   "Zero boilerplate. Run one-liners, interactive REPL experiments, or scripts without `main()` wrappers: `zoren -e '0xFF & 0x0F'`, `|>` pipelines, `enum`, string `{interpolation}`."
3. **Tweet 3 (Batteries Included):**  
   "Zoren ships with 101+ native plugins + real CLI (`zoren plugin list`, `info`, `verify`), LSP IntelliSense for VS Code, Neovim, Zed, and Helix, plus a Python SDK (`pyzoren`)."
4. **Tweet 4 (CTA):**  
   "Try it in 10 seconds: `curl -sSL https://raw.githubusercontent.com/juniorsir/zoren/master/install.sh | bash` — Stars, issues, and contributors welcome! ⭐ https://github.com/juniorsir/zoren"
