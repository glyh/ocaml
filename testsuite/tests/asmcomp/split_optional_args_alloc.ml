(* TEST
 flags = "-w +51+71";
 native;
 no-flambda; (* the closure shapes differ under Flambda *)
*)

(* The wrapper and the inner function of a split function with optional
   arguments belong to one closure block: allocating the closure must not cost
   a second block.  Measured in words so that the bound does not depend on the
   word size. *)

let mk n =
  let f ?(a = 1) x = a + x + n in
  (f, f 1)

let () =
  let n = 1000 in
  let x0 = Gc.allocated_bytes () in
  for i = 1 to n do ignore (mk i) done;
  let x1 = Gc.allocated_bytes () in
  let word = float (Sys.word_size / 8) in
  let words_per_iter = (x1 -. x0) /. float n /. word in
  (* one block: 12 words per iteration; a second block makes it 13 *)
  assert (words_per_iter < 13.)
