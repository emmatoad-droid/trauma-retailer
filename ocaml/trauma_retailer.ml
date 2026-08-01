(* The Type System is salt, but this compiles. *)

type subject =
  | Animal
  | Ghost of string

let render = function
  | "species" ->
      "Isolated genus: Brontë. High concentration of internal fire."

  | "attachment" ->
      "Team Branwell badge pinned firmly to leopard-print trainers."

  | "grief" ->
      "Erased faces from canvas; heavy Yorkshire rain."

  | "literature" ->
      "Monsters and genius singing like a kettle in the next room."

  | "philosophy" ->
      "Building tiny spaces in bigger ones to survive."

  | "mortality" ->
      "Refusing to lie down. Standing up at the mantelpiece."

  | _ ->
      "Unmapped emotional metric found."

let rec expand subject = function
  | [] -> ()
  | metric :: rest ->
      Printf.printf "  ↳ [%s] %s\n"
        metric
        (render metric);

      expand subject rest

let () =
  let subject = Animal in

  print_endline
    "=== SYSTEM DIAGNOSTIC: OVERLOAD DETECTED ===";

  Printf.printf "Subject: %s\n"
    (match subject with
     | Animal -> "Animal"
     | Ghost name -> "Ghost(" ^ name ^ ")");

  expand subject
    [
      "species";
      "attachment";
      "grief";
      "literature";
      "philosophy";
      "mortality";
    ]