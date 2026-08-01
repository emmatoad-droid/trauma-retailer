# Haskell Implementation

The type checker is salt. Monadic purity at the I/O boundary.

## Why Haskell?

Pure functions processing memory. Side effects only at the end.

Haskell's type system and monadic structure enforce a clear separation: the pipeline logic is pure (no side effects), and only at the I/O boundary do we print results.

This mirrors the philosophical core: the trauma processing is mechanical and deterministic. The output (human experience) is where unpredictability enters.

## Build & Run

```bash
cd haskell
ghc TraumaRetailer.hs -o trauma_retailer
./trauma_retailer
```

Or interpreted:

```bash
runhaskell TraumaRetailer.hs
```

## What It Does

Uses `mapM_` to apply the render function to each metric, staying pure until the final `IO` action.

Demonstrates functional composition and the type system as a guarantee of correctness.