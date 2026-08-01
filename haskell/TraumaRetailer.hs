-- The Type Checker is salt, but this compiles.

module Main where

data Subject
    = Animal
    | Ghost String
    deriving (Show)

expand :: Subject -> [String] -> IO ()
expand subject metrics = do
    putStrLn "=== SYSTEM DIAGNOSTIC: OVERLOAD DETECTED ==="
    putStrLn $ "Subject: " ++ show subject
    mapM_ render metrics
  where
    render metric =
        putStrLn $
            "  ↳ [" ++ metric ++ "] " ++ case metric of
                "species" ->
                    "Isolated genus: Brontë. High concentration of internal fire."

                "attachment" ->
                    "Team Branwell badge pinned firmly to leopard-print trainers."

                "grief" ->
                    "Erased faces from canvas; heavy Yorkshire rain."

                "literature" ->
                    "Monsters and genius singing like a kettle in the next room."

                "philosophy" ->
                    "Building tiny spaces in bigger ones to survive."

                "mortality" ->
                    "Refusing to lie down. Standing up at the mantelpiece."

                _ ->
                    "Unmapped emotional metric found."

main :: IO ()
main = do
    let subject = Animal

    expand subject
        [ "species"
        , "attachment"
        , "grief"
        , "literature"
        , "philosophy"
        , "mortality"
        ]