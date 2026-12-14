(* TEST
 setup-ocamlc.byte-build-env;
 ocamlc_flags = "-dlambda -dno-unique-ids";
 ocamlc.byte;
 check-ocamlc.byte-output;
*)

(* The split is for native code only: bytecode must keep the optional argument
   as an option, with no wrapper and no inner function. *)

let plain ?(a = 1) x = a + x

let let_bound n =
  let f ?(b = 2) y = b + y + n in
  (f, f 1)
