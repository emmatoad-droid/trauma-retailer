// The Borrow Checker is salt, but this compiles.
macro_rules! expand {
    ($subject:expr, $($metric:ident),+ $(,)?) => {
        println!("=== SYSTEM DIAGNOSTIC: OVERLOAD DETECTED ===");
        println!("Subject: {:?}", $subject);
        $(
            match stringify!($metric) {
                "species" => println!("  ↳ [{}] Isolated genus: Brontë. High concentration of internal fire.", stringify!($metric)),
                "attachment" => println!("  ↳ [{}] Team Branwell badge pinned firmly to leopard-print trainers.", stringify!($metric)),
                "grief" => println!("  ↳ [{}] Erased faces from canvas; heavy Yorkshire rain.", stringify!($metric)),
                "literature" => println!("  ↳ [{}] Monsters and genius singing like a kettle in the next room.", stringify!($metric)),
                "philosophy" => println!("  ↳ [{}] Building tiny spaces in bigger ones to survive.", stringify!($metric)),
                "mortality" => println!("  ↳ [{}] Refusing to lie down. Standing up at the mantelpiece.", stringify!($metric)),
                _ => println!("  ↳ [{}] Unmapped emotional metric found.", stringify!($metric)),
            }
        )+
    };
}

#[derive(Debug)]
enum Subject {
    Animal,
    Ghost(String),
}

fn main() {
    let subject = Subject::Animal;

    expand!(
        subject,
        species,
        attachment,
        grief,
        literature,
        philosophy,
        mortality,
    );
}