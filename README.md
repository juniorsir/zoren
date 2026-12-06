<div align="center">

# ⚡ Zoren Programming Language

### *Pythonic Simplicity. Bare-Metal AArch64 Speed. Zero-GC Chamber Safety. 108 Built-In Modules.*

[![CI](https://github.com/juniorsir/zoren/actions/workflows/ci.yml/badge.svg)](https://github.com/juniorsir/zoren/actions/workflows/ci.yml)
[![Version](https://img.shields.io/badge/version-4.7.5-00e5c3.svg)](https://github.com/juniorsir/zoren/releases)
[![Arch](https://img.shields.io/badge/targets-x86__64%20%7C%20ARM64%20%7C%20RISC--V%20%7C%20ARMv7%20%7C%20Wasm32-green.svg)](https://github.com/juniorsir/zoren)
[![OS](https://img.shields.io/badge/os-Linux%20%7C%20macOS%20%7C%20Windows%20%7C%20Android%20%7C%20FreeBSD-blue.svg)](https://github.com/juniorsir/zoren)
[![Tests](https://img.shields.io/badge/tests-300%2F300%20passed-brightgreen.svg)](https://github.com/juniorsir/zoren)
[![Plugins](https://img.shields.io/badge/plugins-108%20native-purple.svg)](plugins)
[![Python SDK](https://img.shields.io/badge/python%20sdk-pyzoren%20v1.0-3776AB.svg?logo=python&logoColor=white)](pyzoren)
[![VS Code](https://img.shields.io/badge/vscode-v1.3.0-007ACC.svg?logo=visualstudiocode&logoColor=white)](dist/zoren-lang-1.3.0.vsix)
[![License](https://img.shields.io/badge/license-MIT-orange.svg)](LICENSE.md)

[**Quickstart**](#-zoren-in-30-seconds) •
[**Benchmarks**](#-bare-metal-benchmarks-aarch64-linux) •
[**Plugins (101+)**](#-101-built-in-plugins--stdlib) •
[**Editors**](#-editor--lsp-support) •
[**Python SDK**](#-use-from-python-pyzoren) •
[**Launch Kit**](docs/LAUNCH_PLAYBOOK.md)

</div>

---

## 💡 Why Developers Try Zoren

Normally you pick one: **Python** for readability or **Rust/C++** for native speed.  
**Zoren gives you both in one single-binary toolchain:**

1. **Zero Boilerplate:** Write 2-line scripts (`bind name = "Zoren"` + `post("Hi {name}!")`), functional pipelines (`|>`), `enum`s, and bitwise ops without ceremony.
2. **Faster Than You Expect:** Compiles directly to **AArch64 machine code** (with SSA, inlining, PGO, LTO) and **WebAssembly (`wasm32`)** — up to **41–69x faster than Python** with **zero GC pauses**.
3. **101+ Batteries-Included Plugins:** Raft/Paxos consensus, HNSW vector search, HTTP router, SQL query builder, HMAC webhook verifier, RBAC policy, Zstandard/LZ4/Snappy framing, JWT, TOTP — ready via `bring <plugin>`.
4. **Hardened by Default:** Stack Canaries (SSP), ASLR/PIE, Full RELRO, NX stack, ARM64 PAC/BTI, and `chamber` zero-trust capability sandboxes.
5. **Instant Tooling:** Interactive REPL, `-e` one-liner eval, `zoren plugin`, real AST linter (`zoren check`), doc generator (`zoren doc`), and LSP for **VS Code, Neovim, Zed, Helix, Vim, Sublime**.

---

## ⚡ Zoren in 30 Seconds

No `main()` boilerplate required for scripts:

```zoren
// hello.zor
enum Role { Guest = 1, Admin = 7 }

flow double(x: Int) -> Int {
    deliver x * 2
}

bind user = "Alex"
bind score = 21 |> double()
post("Hello {user}! score={score}, role={Role::Admin}")
```

Run it immediately:
```bash
zoren run hello.zor          # Hello Alex! score=42, role=7
zoren -e "0xFF & 0x0F"       # => [Int]: 15
zoren build hello.zor        # Builds standalone ./hello binary
zoren                        # Launches interactive REPL
```

Full systems & plugin example:
```zoren
bring http_router
bring sql_query_builder
bring webhook_verifier

flow main() -> Int {
    bind query = sql_select("users", "id, name")
        |> sql_where_eq("status", "active")
        |> sql_limit(25)

    post(query)
    deliver 0
}
```

---

## 🛠️ Quick Install (All OS & Architectures)

Linux (`x86_64`, `aarch64`, `riscv64`, `armv7`), macOS (`arm64` Apple Silicon & `x86_64`), Android Termux, & FreeBSD:
```bash
curl -sSL https://raw.githubusercontent.com/juniorsir/zoren/master/install.sh | bash
```

Windows (`x64` & `ARM64` PowerShell):
```powershell
irm https://raw.githubusercontent.com/juniorsir/zoren/master/install.ps1 | iex
```

Check supported cross-compilation targets & local toolchains:
```bash
zoren targets                            # List all Arch/OS triples & detected linkers
zoren build app.zor --target linux-x64   # Cross-target x86_64 Linux
zoren build app.zor --target windows-x64 # Windows PE (.exe) target
zoren build app.zor --target macos-arm64 # Apple Silicon macOS target
zoren build app.zor --target riscv64     # RISC-V 64GC target
zoren build app.zor --target wasm32      # WebAssembly + browser runner
zoren build app.zor --emit-c -o app.c    # Portable standalone C11 output
```

Or check everything locally:
```bash
zoren --help                 # Everyday commands
zoren plugin list            # Browse all 101 plugins
zoren plugin info http_router
```

<details>
<summary><b> everyday CLI commands</b></summary>

| Command | Shortcut | What it does |
| :--- | :--- | :--- |
| `zoren` | — | Open interactive REPL |
| `zoren -e "<code>"` | `eval` | Evaluate expression or snippet |
| `zoren run <file.zor>` | `r` | Compile cleanly and execute |
| `zoren build <file.zor>` | `b` | Compile standalone executable |
| `zoren new <name>` | `init` | Create new Zoren workspace |
| `zoren check [path]` | `c` | Run static linter & typechecker |
| `zoren fmt <file.zor>` | — | Format source file |
| `zoren plugin <cmd>` | `p` | `list`, `info`, `search`, `new`, `verify` |
| `zoren web <file.zor>` | — | Compile to WebAssembly (`.wasm`) + HTML runner |
| `zoren doc [path]` | — | Generate Markdown + HTML API docs |
| `zoren doctor [path]` | — | Security, range & memory analyzer |

</details>

---

## 💻 Interactive REPL

Just type `zoren` — no `bind`/`flex` ceremony required for quick experiments:

```text
▲ Zoren REPL — Interactive Studio
  Type expressions (2 + 2), bindings (x = 42), or :help (:q to exit)

zoren> x = 21
✓ x: Int = 21
zoren> x * 2
=> [Int]: 42
zoren> enum Tier { Free = 1, Pro = 5 }
✓ enum Tier
zoren> Tier::Pro
=> [Int]: 5
zoren> flow triple(n: Int) { deliver n * 3 }
✓ flow triple
zoren> 4 |> triple()
=> [Int]: 12
zoren> post("Hi {x}")
Hi 21
```

---

## 📊 Bare-Metal Benchmarks (AArch64 Linux, `-O3`)

| Benchmark | **Zoren (Native)** | **Rust (`-O3`)** | **C++ (`-O3`)** | **Node.js (V8)** | **Python 3.14** | Speedup vs Python |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Recursive Fibonacci (`fib 38`)** | **385.61 ms** | 406.82 ms | 507.86 ms | 2,288.48 ms | 16,046.95 ms | 🥇 **41.6x faster** |
| **Collatz Conjecture (1,000,000)** | **426.99 ms** | 445.81 ms | 501.43 ms | 3,677.20 ms | 29,804.18 ms | 🥇 **69.8x faster** |
| **Monte Carlo Pi (10,000,000)** | **415.55 ms** | 418.46 ms | 466.41 ms | 2,193.38 ms | 12,209.88 ms | 🥇 **29.4x faster** |
| **Neural Vector Math (1,000,000)** | **143.67 ms** | 136.42 ms | 161.17 ms | 783.63 ms | 5,184.46 ms | 🥈 **36.1x faster** |
| **Prime Sieve (250,000)** | **165.08 ms** | 135.23 ms | 93.57 ms | 911.71 ms | 879.22 ms | 🥉 **5.5x faster** |

---

## 🧩 101+ Built-In Plugins & Stdlib

Import any standard library or enterprise plugin in one line with `bring <name>`:

- **Web, Auth & Security:** [`http_router`](plugins/http_router.zor), [`sql_query_builder`](plugins/sql_query_builder.zor), [`webhook_verifier`](plugins/webhook_verifier.zor), [`rbac_policy`](plugins/rbac_policy.zor), [`plugin_registry`](plugins/plugin_registry.zor), [`jwt_auth`](plugins/jwt_auth.zor), [`oauth2_client`](plugins/oauth2_client.zor), [`totp_authenticator`](plugins/totp_authenticator.zor), [`secret_vault`](plugins/secret_vault.zor)
- **Distributed Systems:** [`raft_consensus`](plugins/raft_consensus.zor), [`paxos_multidecree`](plugins/paxos_multidecree.zor), [`gossip_cluster`](plugins/gossip_cluster.zor), [`distributed_lock`](plugins/distributed_lock.zor), [`saga_orchestrator`](plugins/saga_orchestrator.zor), [`actor_system`](plugins/actor_system.zor)
- **AI & Search:** [`vector_hnsw`](plugins/vector_hnsw.zor), [`vector_db`](plugins/vector_db.zor), [`vector_quantize_kmeans`](plugins/vector_quantize_kmeans.zor), [`llm_inference`](plugins/llm_inference.zor), [`std/nn`](std/nn.zor), [`std/lora`](std/lora.zor)
- **Data Structures & Formats:** [`std/toml_parser`](std/toml_parser.zor), [`plugins/yaml_config`](plugins/yaml_config.zor), [`std/json`](std/json.zor), [`std/rope`](std/rope.zor), [`std/b_plus_tree`](std/b_plus_tree.zor), [`plugins/zstandard_frame`](plugins/zstandard_frame.zor), [`plugins/lz4_framed`](plugins/lz4_framed.zor)
- **Self-Hosted Compiler Core:** [`std/compiler/lexer.zor`](std/compiler/lexer.zor), [`std/compiler/parser.zor`](std/compiler/parser.zor), [`std/compiler/typechecker.zor`](std/compiler/typechecker.zor), [`std/compiler/codegen_aarch64.zor`](std/compiler/codegen_aarch64.zor)

---

## 🎨 Editor & LSP Support

First-class syntax highlighting, autocompletion, go-to-definition, document symbols, and inline diagnostics via `zoren lsp`:

- **VS Code:** [`dist/zoren-lang-1.3.0.vsix`](dist/zoren-lang-1.3.0.vsix) (`code --install-extension dist/zoren-lang-1.3.0.vsix`)
- **Neovim:** [`tools/editors/neovim/zoren.lua`](tools/editors/neovim/zoren.lua)
- **Zed Editor:** [`tools/editors/zed-zoren/`](tools/editors/zed-zoren/extension.toml)
- **Helix / Vim / Sublime:** [`helix_languages.toml`](tools/editors/helix_languages.toml), [`vim-zoren`](tools/vim-zoren/syntax/zoren.vim), [`zoren.sublime-syntax`](tools/editors/zoren.sublime-syntax)

---

## 🐍 Use from Python (`pyzoren`)

```bash
pip install -e .
```
```python
import pyzoren

assert pyzoren.eval_expr("100 / 4") == 25
res = pyzoren.run("kernel.zor")
```

---

## 🤝 Docs & Community

- [**Tutorial**](docs/TUTORIAL.md) • [**Cookbook**](docs/COOKBOOK.md) • [**Quick Reference**](docs/QUICK_REFERENCE.md) • [**Python to Zoren**](docs/PYTHON_TO_ZOREN_GUIDE.md)
- [**Contributing**](CONTRIBUTING.md) • [**Roadmap**](ROADMAP.md) • [**Security Policy**](SECURITY.md) • [**Launch Playbook**](docs/LAUNCH_PLAYBOOK.md)

**License:** MIT — see [LICENSE.md](LICENSE.md).
