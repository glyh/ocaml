(* TEST
 setup-ocamlopt.byte-build-env;
 ocamlopt_flags = "-w +51+71 -warn-error +51+71 -dclambda -dno-unique-ids";
 no-flambda; (* the dump comes from the Flambda middle end instead *)
 ocamlopt.byte;
 check-ocamlopt.byte-output;
*)

(* The shapes the splitting of default-argument wrappers produces: a wrapper
   marked [stub] and the inner function in one let rec group, wrapper first, so
   that the wrapper is compiled before the inner's inlining decision is known.
   A function whose inlining is forced is not split, unless it belongs to a
   recursive group, which cannot be inlined as a whole (#12526). *)

let letrec_def ?(a = 1) x = a + x

let let_bound n =
  let f ?(b = 2) y = b + y + n in
  (f, f 1)

let value_position n = (fun ?(c = 3) z -> c + z + n)

let[@inline always] rec singleton ?(d = 4) n =
  if n = 0 then d else singleton ~d (n - 1)

let[@inline always] rec pair ?(e = 5) n =
  if n = 0 then e else other ~f:(n - 1) (n - 1)
and[@inline always] other ?(f = 6) n =
  if n = 1 then f else pair ~e:(n - 1) (n - 1)

let[@inline never] never ?(g = 7) x = g + x
