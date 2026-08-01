# Rust Implementation

The borrow checker is salt, but this compiles.

## Why Rust?

Ownership and borrowing as metaphor for what we claim vs. what we suppress.

Rust forces you to be explicit about who owns memory, who borrows it, when it's freed. The pipeline mirrors this: what is selected (owned), what is filtered (borrowed), what is suppressed (dropped)?

## Build & Run

```bash
cd rust
cargo build --release
./target/release/trauma_retailer
```

Or with cargo directly:

```bash
cargo run --release
```

## What It Does

Expands a macro-based diagnostic that processes metrics via compile-time macro expansion.

It demonstrates that the same algorithm can be expressed through different language paradigms — and still produce the same meaning.