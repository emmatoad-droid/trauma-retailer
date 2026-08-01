sealed class Subject {
    object Animal : Subject()
    data class Ghost(val name: String) : Subject()
}

fun render(metric: String): String = when (metric) {
    "species"    -> "Isolated genus: Brontë. High concentration of internal fire."
    "attachment" -> "Team Branwell badge pinned firmly to leopard-print trainers."
    "grief"      -> "Erased faces from canvas; heavy Yorkshire rain."
    "literature" -> "Monsters and genius singing like a kettle in the next room."
    "philosophy" -> "Building tiny spaces in bigger ones to survive."
    "mortality"  -> "Refusing to lie down. Standing up at the mantelpiece."
    else         -> "Unmapped emotional metric found."
}

// Infinite recursion optimized to a flat loop under the hood
tailrec fun expand(subject: Subject, metrics: List<String>) {
    if (metrics.isEmpty()) return

    val current = metrics.first()
    println("  ↳ [$current] ${render(current)}")

    // Tail call optimization guarantees the stack doesn't explode
    expand(subject, metrics.drop(1))
}

fun main() {
    val subject = Subject.Animal

    println("=== SYSTEM DIAGNOSTIC: OVERLOAD DETECTED ===")
    println("Subject: ${subject::class.simpleName}")

    val metrics = listOf(
        "species",
        "attachment",
        "grief",
        "literature",
        "philosophy",
        "mortality"
    )

    expand(subject, metrics)
}