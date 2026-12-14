(* TEST
 flags = "-w +51+71 -warn-error +51+71";
 native;
*)

(* Splitting a default-argument wrapper must not happen before tail-mod-cons,
   or a function with an optional argument is compiled as a non-tail-recursive
   loop (warnings 51 and 71 are errors here). *)

let[@tail_mod_cons] rec mk ?(delta = 1) n =
  if n = 0 then [] else (n + delta) :: (mk[@tailcall]) ~delta (n - 1)

let () = assert (List.length (mk 1000) = 1000)
