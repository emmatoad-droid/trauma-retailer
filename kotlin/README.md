# Kotlin Implementation

Tail recursion optimised to a flat loop. The stack doesn't explode.

## Why Kotlin?

Sealed classes as categorical boundaries. The JVM holding contradiction.

Kotlin's `tailrec` keyword ensures infinite recursion gets optimized to iteration — the stack doesn't grow. Memory is preserved even as the pipeline expands.

## Build & Run

```bash
cd kotlin
kotlinc TraumaRetailer.kt -include-runtime -d TraumaRetailer.jar
java -jar TraumaRetailer.jar
```

Or with just kotlinc:

```bash
kotlinc TraumaRetailer.kt && kotlin TraumaRetailerKt
```

## What It Does

Uses sealed classes to express subject types and tail-recursive expansion to process metrics without stack overflow.

Demonstrates that recursion is safe when the language guarantees tail-call optimization.